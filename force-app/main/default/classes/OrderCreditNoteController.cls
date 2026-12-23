public without sharing class OrderCreditNoteController {
  public class OrderItemRow {
    @AuraEnabled
    public Id id;
    @AuraEnabled
    public String name;
    @AuraEnabled
    public String description;
    @AuraEnabled
    public String trancheName;
    @AuraEnabled
    public Decimal quantity;
    @AuraEnabled
    public Decimal unitPrice;
    @AuraEnabled
    public Decimal totalPrice;
    @AuraEnabled
    public Integer ticketCount;
    @AuraEnabled
    public String disabledReason;
  }

  public class DraftLineInput {
    public Id orderItemId;
    public Decimal quantity;
    public Decimal unitPrice;
    public Decimal totalPrice;
  }

  @AuraEnabled(cacheable=true)
  public static List<OrderItemRow> getOrderItems(Id orderId) {
    validateOrderId(orderId);
    Order sourceOrder = [
      SELECT Id
      FROM Order
      WHERE Id = :orderId
    ];
    List<OrderItem> items = loadOrderItems(sourceOrder.Id);
    Set<Id> reservedIds = new Set<Id>();
    for (Riga_Nota_Credito__c line : [
      SELECT Riga_Ordine__c
      FROM Riga_Nota_Credito__c
      WHERE Riga_Ordine__r.OrderId = :orderId
    ]) {
      // Includes earlier ticket-based drafts: do not credit their line a second time.
      reservedIds.add(line.Riga_Ordine__c);
    }
    Map<Id, Integer> ticketCounts = new Map<Id, Integer>();
    for (AggregateResult result : [
      SELECT Order_Product__c itemId, COUNT(Id) ticketCount
      FROM Asset
      WHERE Order_Product__r.OrderId = :orderId
      GROUP BY Order_Product__c
    ]) {
      ticketCounts.put(
        (Id) result.get('itemId'),
        (Integer) result.get('ticketCount')
      );
    }
    Map<Id, String> ticketProblems = ticketStatusErrors(
      new Map<Id, OrderItem>(items).keySet()
    );
    List<OrderItemRow> rows = new List<OrderItemRow>();
    for (OrderItem item : items) {
      OrderItemRow row = new OrderItemRow();
      row.id = item.Id;
      row.name = item.Product2 == null
        ? 'Prodotto non disponibile'
        : item.Product2.Name;
      row.description = item.Description;
      row.trancheName = item.Tranche__r == null ? null : item.Tranche__r.Name;
      row.quantity = item.Quantity;
      row.unitPrice = item.UnitPrice;
      row.totalPrice = item.TotalPrice;
      row.ticketCount = ticketCounts.containsKey(item.Id)
        ? ticketCounts.get(item.Id)
        : 0;
      row.disabledReason = reservedIds.contains(item.Id)
        ? 'Riga ordine gia presente in una nota di credito'
        : priceError(item);
      if (row.disabledReason == null) {
        row.disabledReason = ticketProblems.get(item.Id);
      }
      rows.add(row);
    }
    return rows;
  }

  @AuraEnabled
  public static Id saveDraft(Id orderId, String linesJson) {
    validateOrderId(orderId);
    if (String.isBlank(linesJson) || linesJson.length() > 100000) {
      throw new AuraHandledException('Seleziona almeno una riga ordine.');
    }
    List<DraftLineInput> inputs;
    try {
      inputs = (List<DraftLineInput>) JSON.deserializeStrict(
        linesJson,
        List<DraftLineInput>.class
      );
    } catch (Exception error) {
      throw new AuraHandledException(
        'Dati delle righe non validi. Riapri l azione.'
      );
    }
    if (inputs == null || inputs.isEmpty() || inputs.size() > 200) {
      throw new AuraHandledException('Seleziona da 1 a 200 righe ordine.');
    }
    // Serialize creation and duplicate checks for the same order.
    Order lockedOrder = [
      SELECT Id
      FROM Order
      WHERE Id = :orderId
      FOR UPDATE
    ];
    Set<Id> selectedIds = new Set<Id>();
    Map<Id, DraftLineInput> inputById = new Map<Id, DraftLineInput>();
    for (DraftLineInput input : inputs) {
      if (
        input == null ||
        input.orderItemId == null ||
        input.orderItemId.getSObjectType() != OrderItem.SObjectType ||
        selectedIds.contains(input.orderItemId)
      ) {
        throw new AuraHandledException(
          'Selezione delle righe ordine non valida o duplicata.'
        );
      }
      selectedIds.add(input.orderItemId);
      inputById.put(input.orderItemId, input);
    }
    // Re-read selected lines under lock; the browser cannot override quantities or prices.
    List<OrderItem> selectedItems = [
      SELECT Id, OrderId, Product2Id, Quantity, UnitPrice, TotalPrice
      FROM OrderItem
      WHERE OrderId = :lockedOrder.Id AND Id IN :selectedIds
      FOR UPDATE
    ];
    if (selectedItems.size() != selectedIds.size()) {
      throw new AuraHandledException(
        'Una riga non appartiene all ordine o non e accessibile.'
      );
    }
    List<Riga_Nota_Credito__c> existingLines = [
      SELECT Id
      FROM Riga_Nota_Credito__c
      WHERE Riga_Ordine__c IN :selectedIds
      LIMIT 1
    ];
    if (!existingLines.isEmpty()) {
      throw new AuraHandledException(
        'Una riga ordine e gia presente in una nota di credito. Aggiorna la selezione.'
      );
    }
    // Ticket assignments can change after the creation dialog was opened.
    Map<Id, String> ticketProblems = ticketStatusErrors(selectedIds);
    if (!ticketProblems.isEmpty()) {
      throw new AuraHandledException(
        String.join(ticketProblems.values(), ' ') +
        ' Riapri l azione per aggiornare la selezione.'
      );
    }
    List<Riga_Nota_Credito__c> draftLines = new List<Riga_Nota_Credito__c>();
    for (OrderItem item : selectedItems) {
      String problem = priceError(item);
      if (problem != null) {
        throw new AuraHandledException(problem);
      }
      DraftLineInput input = inputById.get(item.Id);
      if (
        input.quantity != item.Quantity ||
        input.unitPrice != item.UnitPrice ||
        input.totalPrice != item.TotalPrice
      ) {
        throw new AuraHandledException(
          'Quantita o importi della riga ordine sono cambiati. Riapri l azione per aggiornare il riepilogo.'
        );
      }
      draftLines.add(
        new Riga_Nota_Credito__c(
          Riga_Ordine__c = item.Id,
          Prodotto__c = item.Product2Id,
          Quantita__c = item.Quantity,
          Prezzo_Unitario__c = item.UnitPrice
        )
      );
    }
    Savepoint draftSavepoint = Database.setSavepoint();
    try {
      Nota_Credito__c draft = new Nota_Credito__c(
        Ordine__c = orderId,
        Stato__c = 'Bozza'
      );
      insert draft;
      for (Riga_Nota_Credito__c line : draftLines) {
        line.Nota_Credito__c = draft.Id;
      }
      insert draftLines;
      return draft.Id;
    } catch (Exception error) {
      Database.rollback(draftSavepoint);
      throw new AuraHandledException(
        'Impossibile salvare la bozza. Verifica i permessi e i dati delle righe.'
      );
    }
  }

  private static Map<Id, String> ticketStatusErrors(Set<Id> itemIds) {
    Map<Id, String> problems = new Map<Id, String>();
    if (itemIds.isEmpty()) {
      return problems;
    }
    Map<Id, List<String>> statesByItemId = new Map<Id, List<String>>();
    for (AggregateResult result : [
      SELECT Order_Product__c itemId, Status ticketStatus, COUNT(Id) ticketCount
      FROM Asset
      WHERE
        Order_Product__c IN :itemIds
        AND (Status = NULL
        OR Status NOT IN ('Ordinato', 'Disponibile'))
      GROUP BY Order_Product__c, Status
      ORDER BY Order_Product__c, Status
    ]) {
      Id itemId = (Id) result.get('itemId');
      if (!statesByItemId.containsKey(itemId)) {
        statesByItemId.put(itemId, new List<String>());
      }
      String ticketStatus = (String) result.get('ticketStatus');
      statesByItemId.get(itemId)
        .add(
          String.valueOf(result.get('ticketCount')) +
            ' ' +
            (String.isBlank(ticketStatus) ? 'stato non definito' : ticketStatus)
        );
    }
    for (Id itemId : statesByItemId.keySet()) {
      problems.put(
        itemId,
        'Biglietti non idonei: ' +
          String.join(statesByItemId.get(itemId), ', ') +
          '. Sono ammessi solo biglietti in stato Ordinato o Disponibile.'
      );
    }
    return problems;
  }

  private static String priceError(OrderItem item) {
    if (
      item.Product2Id == null ||
      item.Quantity == null ||
      item.Quantity <= 0 ||
      item.UnitPrice == null ||
      item.UnitPrice < 0 ||
      item.TotalPrice == null ||
      item.TotalPrice < 0
    ) {
      return 'Quantita o importi della riga ordine non validi';
    }
    // The credit-line amount formula must reproduce the full original line amount.
    if (
      item.Quantity != item.Quantity.setScale(2) ||
      item.UnitPrice != item.UnitPrice.setScale(2) ||
      (item.Quantity * item.UnitPrice).setScale(2, RoundingMode.HALF_UP) !=
      item.TotalPrice.setScale(2)
    ) {
      return 'Gli importi della riga ordine richiedono una verifica prima dello storno';
    }
    return null;
  }

  private static List<OrderItem> loadOrderItems(Id orderId) {
    return [
      SELECT
        Id,
        Product2Id,
        Product2.Name,
        Description,
        Quantity,
        UnitPrice,
        TotalPrice,
        Tranche__r.Name
      FROM OrderItem
      WHERE OrderId = :orderId
      ORDER BY CreatedDate, Id
    ];
  }

  private static void validateOrderId(Id orderId) {
    if (orderId == null || orderId.getSObjectType() != Order.SObjectType) {
      throw new AuraHandledException('Apri questa azione da un ordine valido.');
    }
  }
}
