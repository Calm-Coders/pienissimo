public without sharing class CreditNoteConfirmationController {
  public class LineSummary {
    @AuraEnabled
    public Id orderItemId;
    @AuraEnabled
    public String productName;
    @AuraEnabled
    public Decimal quantity;
    @AuraEnabled
    public Decimal amount;
    @AuraEnabled
    public Integer ticketCount = 0;
    @AuraEnabled
    public Integer blockedCount = 0;
  }
  public class ConfirmationSummary {
    @AuraEnabled
    public String noteNumber;
    @AuraEnabled
    public String orderNumber;
    @AuraEnabled
    public Decimal total;
    @AuraEnabled
    public Integer ticketCount = 0;
    @AuraEnabled
    public Boolean canConfirm = false;
    @AuraEnabled
    public List<String> problems = new List<String>();
    @AuraEnabled
    public List<LineSummary> lines = new List<LineSummary>();
  }
  private class ConfirmationState {
    public Nota_Credito__c note;
    public List<Riga_Nota_Credito__c> lines;
    public Map<Id, OrderItem> items;
    public List<Asset> tickets;
  }

  @AuraEnabled
  public static ConfirmationSummary getSummary(Id noteId) {
    return summarize(loadState(noteId, false));
  }

  @AuraEnabled
  public static void confirmNote(Id noteId) {
    ConfirmationState state = loadState(noteId, true);
    ConfirmationSummary summary = summarize(state);
    if (!summary.canConfirm) {
      throw new AuraHandledException(String.join(summary.problems, ' '));
    }
    List<Asset> updates = new List<Asset>();
    for (Asset ticket : state.tickets) {
      updates.add(new Asset(Id = ticket.Id, Status = 'Annullato'));
    }
    Savepoint confirmationSavepoint = Database.setSavepoint();
    CreditNoteLifecycleHandler.confirmingNoteIds.add(noteId);
    try {
      if (!updates.isEmpty()) {
        update updates;
      }
      update new Nota_Credito__c(Id = noteId, Stato__c = 'Confermata');
      // Preserve the original sale amounts on the locked credit-note lines.
      // Zero the source lines so Salesforce also recalculates Order.TotalAmount.
      List<OrderItem> creditedItems = new List<OrderItem>();
      for (OrderItem item : state.items.values()) {
        creditedItems.add(
          new OrderItem(Id = item.Id, UnitPrice = 0, Nota_Credito__c = noteId)
        );
      }
      update creditedItems;
      // Re-read the order total after the source-line DML has completed.
      PerformancePlusContractService.refreshAmounts(
        new Set<Id>{ state.note.Ordine__c }
      );
      cancelOrderIfFullyCredited(state.note.Ordine__c);
    } catch (Exception error) {
      Database.rollback(confirmationSavepoint);
      throw new AuraHandledException(
        'Conferma non riuscita. Nessuna modifica salvata. ' + error.getMessage()
      );
    } finally {
      CreditNoteLifecycleHandler.confirmingNoteIds.remove(noteId);
    }
  }

  private static void cancelOrderIfFullyCredited(Id orderId) {
    // The parent Order is already locked by loadState. Every line must be
    // credited, including products without tickets and earlier confirmations.
    List<OrderItem> orderItems = [
      SELECT Id
      FROM OrderItem
      WHERE OrderId = :orderId
      LIMIT 1
    ];
    if (orderItems.isEmpty()) {
      return;
    }
    List<OrderItem> itemsNotCredited = [
      SELECT Id
      FROM OrderItem
      WHERE
        OrderId = :orderId
        AND (Nota_Credito__c = NULL
        OR Nota_Credito__r.Stato__c != 'Confermata'
        OR Nota_Credito__r.Ordine__c != :orderId)
      LIMIT 1
    ];
    if (!itemsNotCredited.isEmpty()) {
      return;
    }
    // Existing tickets must also remain cancelled before closing the order.
    List<Asset> assetsNotCredited = [
      SELECT Id
      FROM Asset
      WHERE
        Order_Product__r.OrderId = :orderId
        AND (Status = NULL
        OR Status != 'Annullato'
        OR Order_Product__r.Nota_Credito__c = NULL
        OR Order_Product__r.Nota_Credito__r.Stato__c != 'Confermata'
        OR Order_Product__r.Nota_Credito__r.Ordine__c != :orderId)
      LIMIT 1
    ];
    if (assetsNotCredited.isEmpty()) {
      update new Order(Id = orderId, Status = 'Annullato');
    }
  }

  private static ConfirmationState loadState(Id noteId, Boolean lockRecords) {
    if (
      noteId == null ||
      noteId.getSObjectType() != Nota_Credito__c.SObjectType
    ) {
      throw new AuraHandledException(
        'Apri questa azione da una nota di credito valida.'
      );
    }
    List<Nota_Credito__c> initialNotes = [
      SELECT Id, Ordine__c
      FROM Nota_Credito__c
      WHERE Id = :noteId
    ];
    if (initialNotes.isEmpty()) {
      throw new AuraHandledException('Nota di credito non trovata.');
    }
    Id orderId = initialNotes[0].Ordine__c;
    // Follow the same lock order as draft creation: Order, note, lines, items, Assets.
    if (lockRecords) {
      List<Order> lockedOrders = [
        SELECT Id
        FROM Order
        WHERE Id = :orderId
        FOR UPDATE
      ];
    }
    String lockClause = lockRecords ? ' FOR UPDATE' : '';
    ConfirmationState state = new ConfirmationState();
    List<Nota_Credito__c> notes = Database.query(
      'SELECT Id, Name, Stato__c, Ordine__c, Ordine__r.OrderNumber, Totale__c ' +
        'FROM Nota_Credito__c WHERE Id = :noteId' +
        lockClause
    );
    if (notes.isEmpty() || notes[0].Ordine__c != orderId) {
      throw new AuraHandledException('La nota e cambiata. Riapri l azione.');
    }
    state.note = notes[0];
    state.lines = Database.query(
      'SELECT Id, Asset__c, Riga_Ordine__c, Prodotto__c, Quantita__c, Prezzo_Unitario__c, Importo__c ' +
        'FROM Riga_Nota_Credito__c WHERE Nota_Credito__c = :noteId' +
        lockClause
    );
    Set<Id> itemIds = new Set<Id>();
    for (Riga_Nota_Credito__c line : state.lines) {
      itemIds.add(line.Riga_Ordine__c);
    }
    List<OrderItem> items = Database.query(
      'SELECT Id, OrderId, Product2Id, Product2.Name, Quantity, UnitPrice, TotalPrice, Nota_Credito__c ' +
        'FROM OrderItem WHERE Id IN :itemIds' +
        lockClause
    );
    state.items = new Map<Id, OrderItem>(items);
    state.tickets = Database.query(
      'SELECT Id, Status, Order_Product__c FROM Asset WHERE Order_Product__c IN :itemIds LIMIT 5001' +
      lockClause
    );
    return state;
  }

  private static ConfirmationSummary summarize(ConfirmationState state) {
    ConfirmationSummary result = new ConfirmationSummary();
    result.noteNumber = state.note.Name;
    result.orderNumber = state.note.Ordine__r.OrderNumber;
    result.total = state.note.Totale__c;
    if (state.note.Stato__c != 'Bozza') {
      result.problems.add('Solo una nota in Bozza puo essere confermata.');
    }
    if (state.lines.isEmpty() || state.lines.size() > 200) {
      result.problems.add('La nota deve contenere da 1 a 200 righe ordine.');
    }
    if (state.tickets.size() > 5000) {
      result.problems.add(
        'Sono presenti piu di 5000 biglietti. Suddividi lo storno in note separate.'
      );
    }
    Map<Id, LineSummary> summaryByItemId = new Map<Id, LineSummary>();
    Set<Id> itemIds = new Set<Id>();
    for (Riga_Nota_Credito__c line : state.lines) {
      OrderItem item = state.items.get(line.Riga_Ordine__c);
      if (
        item == null ||
        item.OrderId != state.note.Ordine__c ||
        itemIds.contains(item.Id)
      ) {
        result.problems.add(
          'Le righe devono appartenere all ordine originale e non essere duplicate.'
        );
        continue;
      }
      itemIds.add(item.Id);
      if (state.note.Stato__c == 'Bozza' && item.Nota_Credito__c != null) {
        result.problems.add('Una riga ordine e gia stata stornata.');
      }
      if (
        state.note.Stato__c == 'Bozza' &&
        (line.Asset__c != null ||
        line.Quantita__c != item.Quantity ||
        line.Prodotto__c != item.Product2Id ||
        line.Prezzo_Unitario__c != item.UnitPrice ||
        line.Importo__c != item.TotalPrice)
      ) {
        result.problems.add(
          'Una riga non corrisponde allo storno completo del prodotto ordine. Ricrea la bozza dalla selezione delle righe ordine.'
        );
      }
      LineSummary row = new LineSummary();
      row.orderItemId = item.Id;
      row.productName = item.Product2.Name;
      row.quantity = line.Quantita__c;
      row.amount = line.Importo__c;
      result.lines.add(row);
      summaryByItemId.put(item.Id, row);
    }
    for (Asset ticket : state.tickets) {
      LineSummary row = summaryByItemId.get(ticket.Order_Product__c);
      if (row == null) {
        continue;
      }
      row.ticketCount++;
      result.ticketCount++;
      if (ticket.Status != 'Ordinato' && ticket.Status != 'Disponibile') {
        row.blockedCount++;
      }
    }
    for (LineSummary row : result.lines) {
      if (row.blockedCount > 0) {
        result.problems.add(
          row.productName +
            ': ' +
            row.blockedCount +
            ' biglietti non in stato Ordinato o Disponibile. Conferma bloccata.'
        );
      }
    }
    Id noteId = state.note.Id;
    List<Riga_Nota_Credito__c> otherCredits = [
      SELECT Id
      FROM Riga_Nota_Credito__c
      WHERE
        Riga_Ordine__c IN :itemIds
        AND Nota_Credito__c != :noteId
        AND Nota_Credito__r.Stato__c = 'Confermata'
      LIMIT 1
    ];
    if (!otherCredits.isEmpty()) {
      result.problems.add(
        'Una riga ordine e gia stata stornata da una nota confermata.'
      );
    }
    result.canConfirm = result.problems.isEmpty();
    return result;
  }
}
