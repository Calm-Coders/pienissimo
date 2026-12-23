public without sharing class OrderItemTriggerHandler {
  private static final String PAYMENT_STATUS_PAID = 'Paid';
  private static final String TRANCHE_STATUS_OPEN = 'Aperta';
  private static final String TRANCHE_STATUS_PARTIAL = 'Parzialmente Pagata';
  private static final String TRANCHE_STATUS_PAID = 'Pagata';
  private static final String TRANCHE_STATUS_CREDITED = 'Annullata';
  private static final String TICKET_RECORD_TYPE_DEVELOPER_NAME = 'Ticket';
  private static final String TICKET_STATUS_ORDERED = 'Ordinato';
  private static final String TICKET_STATUS_AVAILABLE = 'Disponibile';
  private static final String ORDER_STATUS_COLLECTED = 'Incassato';
  private static final String ORDER_STATUS_INVOICED = 'Fatturato';
  private static final String ORDER_STATUS_ORDERED = 'Ordinato';

  public static void afterInsert(List<OrderItem> newLines) {
    OrderTriggerHandler.createTicketsForOrderLines(newLines);
    Set<Id> orderIds = new Set<Id>();
    Set<Id> invoiceOrderIds = new Set<Id>();
    for (OrderItem line : newLines) {
      if (line.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID) {
        orderIds.add(line.OrderId);
      }
      // A new line can complete or break the "every line invoiced" rule.
      invoiceOrderIds.add(line.OrderId);
    }
    markOrdersCollected(orderIds);
    syncOrdersInvoicedStatus(invoiceOrderIds);
    OrderTriggerHandler.closeWonOpportunitiesForPaidOrders(orderIds);
  }

  public static void afterUpdate(
    List<OrderItem> newLines,
    Map<Id, OrderItem> oldLineMap
  ) {
    Set<Id> trancheIds = new Set<Id>();
    Set<Id> contractOrderIds = new Set<Id>();
    Set<Id> paymentOrderIds = new Set<Id>();
    Set<Id> invoiceOrderIds = new Set<Id>();
    Set<Id> firstPaymentOrderIds = new Set<Id>();

    // Detect actual Paid -> non-Paid transitions for the Asset reversal.
    List<OrderItem> reversedLines = PaymentReversalService.getReversedLines(
      newLines,
      oldLineMap
    );

    for (OrderItem line : newLines) {
      OrderItem oldLine = oldLineMap == null ? null : oldLineMap.get(line.Id);
      if (oldLine == null) {
        continue;
      }

      if (
        line.Nota_Credito__c == null &&
        line.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID &&
        oldLine.Mexal_Payment_Status__c != PAYMENT_STATUS_PAID
      ) {
        firstPaymentOrderIds.add(line.OrderId);
      }

      if (
        line.Mexal_Payment_Status__c != oldLine.Mexal_Payment_Status__c ||
        line.TotalPrice != oldLine.TotalPrice ||
        line.Nota_Credito__c != oldLine.Nota_Credito__c ||
        line.Data_Scadenza__c != oldLine.Data_Scadenza__c
      ) {
        contractOrderIds.add(line.OrderId);
      }

      if (
        line.Nota_Credito__c != oldLine.Nota_Credito__c ||
        line.Tranche__c != oldLine.Tranche__c ||
        line.Mexal_Payment_Status__c != oldLine.Mexal_Payment_Status__c
      ) {
        paymentOrderIds.add(line.OrderId);
      }

      if (
        line.Nota_Credito__c != oldLine.Nota_Credito__c ||
        line.Fattura__c != oldLine.Fattura__c ||
        line.Mexal_Payment_Status__c != oldLine.Mexal_Payment_Status__c
      ) {
        invoiceOrderIds.add(line.OrderId);
      }

      if (
        line.Nota_Credito__c != oldLine.Nota_Credito__c ||
        line.TotalPrice != oldLine.TotalPrice ||
        line.Tranche__c != oldLine.Tranche__c ||
        line.Mexal_Payment_Status__c != oldLine.Mexal_Payment_Status__c ||
        line.Fattura__c != oldLine.Fattura__c ||
        line.Scadenza_Fattura__c != oldLine.Scadenza_Fattura__c
      ) {
        if (line.Tranche__c != null) {
          trancheIds.add(line.Tranche__c);
        }
        if (oldLine.Tranche__c != null) {
          trancheIds.add(oldLine.Tranche__c);
        }
      }
    }

    recalculateTranches(trancheIds);
    PaymentReversalService.reverseTicketAvailability(reversedLines);
    markOrdersCollected(paymentOrderIds);
    // After the Incassato rules, so an order they just collected is skipped.
    syncOrdersInvoicedStatus(invoiceOrderIds);
    // OI-69: the first paid line wins the Opportunity; no-op once already won.
    OrderTriggerHandler.closeWonOpportunitiesForPaidOrders(
      firstPaymentOrderIds
    );
    PerformancePlusContractService.refreshAmounts(contractOrderIds);
    PaymentReversalService.refreshOrderSuspension(newLines, oldLineMap);
    PaymentReversalAlertService.notifyReversals(reversedLines);
  }

  // OI-314: an order is Fatturato when every line carries a Mexal invoice link
  // and at least one line is not yet paid. Whole order, not per tranche: a
  // partly invoiced order stays Ordinato. Moves only between Ordinato and
  // Fatturato; Incassato is never touched, so collection is never undone here.
  private static void syncOrdersInvoicedStatus(Set<Id> orderIds) {
    if (orderIds == null || orderIds.isEmpty()) {
      return;
    }

    Set<Id> ordersWithLines = new Set<Id>();
    Set<Id> ordersWithUninvoicedLine = new Set<Id>();
    Set<Id> ordersWithUnpaidLine = new Set<Id>();
    for (OrderItem line : [
      SELECT OrderId, Fattura__c, Mexal_Payment_Status__c
      FROM OrderItem
      WHERE OrderId IN :orderIds AND Nota_Credito__c = NULL
    ]) {
      ordersWithLines.add(line.OrderId);
      if (line.Fattura__c == null) {
        ordersWithUninvoicedLine.add(line.OrderId);
      }
      if (line.Mexal_Payment_Status__c != PAYMENT_STATUS_PAID) {
        ordersWithUnpaidLine.add(line.OrderId);
      }
    }

    List<Order> orderUpdates = new List<Order>();
    for (Order orderRecord : [
      SELECT Id, Status
      FROM Order
      WHERE
        Id IN :orderIds
        AND Status IN (:ORDER_STATUS_ORDERED, :ORDER_STATUS_INVOICED)
    ]) {
      if (!ordersWithLines.contains(orderRecord.Id)) {
        continue;
      }
      // Every line invoiced and every line paid is the Incassato rules'
      // case: leave the order where it is rather than step it back.
      String target = ordersWithUninvoicedLine.contains(orderRecord.Id)
        ? ORDER_STATUS_ORDERED
        : ordersWithUnpaidLine.contains(orderRecord.Id)
            ? ORDER_STATUS_INVOICED
            : orderRecord.Status;
      if (orderRecord.Status != target) {
        orderUpdates.add(new Order(Id = orderRecord.Id, Status = target));
      }
    }

    if (!orderUpdates.isEmpty()) {
      update orderUpdates;
    }
  }

  // Every remaining line must be paid, either directly or through its tranche.
  // Credited lines do not represent outstanding payment obligations.
  private static void markOrdersCollected(Set<Id> orderIds) {
    if (orderIds == null || orderIds.isEmpty()) {
      return;
    }

    Set<Id> ordersWithLines = new Set<Id>();
    Set<Id> blockedOrderIds = new Set<Id>();
    for (OrderItem line : [
      SELECT OrderId, Tranche__c, Tranche__r.Stato__c, Mexal_Payment_Status__c
      FROM OrderItem
      WHERE OrderId IN :orderIds AND Nota_Credito__c = NULL
    ]) {
      ordersWithLines.add(line.OrderId);
      if (
        line.Tranche__c == null
          ? line.Mexal_Payment_Status__c != PAYMENT_STATUS_PAID
          : line.Tranche__r.Stato__c != TRANCHE_STATUS_PAID
      ) {
        blockedOrderIds.add(line.OrderId);
      }
    }
    ordersWithLines.removeAll(blockedOrderIds);
    if (ordersWithLines.isEmpty()) {
      return;
    }

    List<Order> orderUpdates = new List<Order>();
    for (Order orderRecord : [
      SELECT Id
      FROM Order
      WHERE
        Id IN :ordersWithLines
        AND Status NOT IN (:ORDER_STATUS_COLLECTED, 'Annullato')
    ]) {
      orderUpdates.add(
        new Order(Id = orderRecord.Id, Status = ORDER_STATUS_COLLECTED)
      );
    }
    if (!orderUpdates.isEmpty()) {
      update orderUpdates;
    }
  }

  private static void recalculateTranches(Set<Id> trancheIds) {
    if (trancheIds == null || trancheIds.isEmpty()) {
      return;
    }

    Map<Id, TrancheRollup> rollupsByTrancheId = new Map<Id, TrancheRollup>();
    for (Id trancheId : trancheIds) {
      rollupsByTrancheId.put(trancheId, new TrancheRollup());
    }

    for (OrderItem line : [
      SELECT
        Id,
        Tranche__c,
        TotalPrice,
        Nota_Credito__c,
        Mexal_Payment_Status__c,
        Data_Scadenza__c,
        Fattura__c,
        Scadenza_Fattura__r.Data_Scadenza__c
      FROM OrderItem
      WHERE Tranche__c IN :trancheIds
    ]) {
      TrancheRollup rollup = rollupsByTrancheId.get(line.Tranche__c);
      if (rollup == null) {
        continue;
      }

      if (line.Nota_Credito__c != null) {
        rollup.creditedLines++;
        continue;
      }
      rollup.amount += line.TotalPrice == null ? 0 : line.TotalPrice;

      rollup.totalLines++;
      if (line.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID) {
        rollup.paidLines++;
        continue;
      }

      // An open line is either still to invoice, or invoiced with a due date:
      // the Mexal rate's date, else the line's own.
      if (line.Fattura__c == null) {
        rollup.linesToInvoice++;
        continue;
      }
      Date dueDate = line.Scadenza_Fattura__r != null &&
        line.Scadenza_Fattura__r.Data_Scadenza__c != null
        ? line.Scadenza_Fattura__r.Data_Scadenza__c
        : line.Data_Scadenza__c;
      if (
        dueDate != null &&
        (rollup.firstOpenDueDate == null ||
        dueDate < rollup.firstOpenDueDate)
      ) {
        rollup.firstOpenDueDate = dueDate;
      }
    }

    List<Tranche__c> trancheUpdates = new List<Tranche__c>();
    Set<Id> fullyPaidTrancheIds = new Set<Id>();
    for (Id trancheId : rollupsByTrancheId.keySet()) {
      TrancheRollup rollup = rollupsByTrancheId.get(trancheId);
      if (rollup.isFullyPaid()) {
        fullyPaidTrancheIds.add(trancheId);
      }
      trancheUpdates.add(
        new Tranche__c(
          Id = trancheId,
          Completamente_Pagata__c = rollup.isFullyPaid(),
          Stato__c = rollup.status(),
          Importo_Previsto__c = rollup.amount,
          Prima_Scadenza_Aperta__c = rollup.firstOpenDueDate,
          Righe_Da_Fatturare__c = rollup.linesToInvoice
        )
      );
    }

    if (!trancheUpdates.isEmpty()) {
      update trancheUpdates;
    }

    markTicketsAvailableForFullyPaidTranches(fullyPaidTrancheIds);
    // A fully credited tranche can leave all remaining tranches paid.
    markOrdersCollectedForFullyPaidTranches(trancheIds);
  }

  // An Order is Incassato once every tranche on its lines is Pagata (OI-69).
  private static void markOrdersCollectedForFullyPaidTranches(
    Set<Id> trancheIds
  ) {
    if (trancheIds == null || trancheIds.isEmpty()) {
      return;
    }

    Set<Id> orderIds = new Set<Id>();
    for (OrderItem line : [
      SELECT OrderId
      FROM OrderItem
      WHERE Tranche__c IN :trancheIds
    ]) {
      orderIds.add(line.OrderId);
    }

    if (orderIds.isEmpty()) {
      return;
    }

    markOrdersCollected(orderIds);
  }

  private static void markTicketsAvailableForFullyPaidTranches(
    Set<Id> trancheIds
  ) {
    if (trancheIds == null || trancheIds.isEmpty()) {
      return;
    }

    Set<Id> paidOrderItemIds = new Set<Id>();
    for (OrderItem line : [
      SELECT Id
      FROM OrderItem
      WHERE Tranche__c IN :trancheIds AND Nota_Credito__c = NULL
    ]) {
      paidOrderItemIds.add(line.Id);
    }

    if (paidOrderItemIds.isEmpty()) {
      return;
    }

    List<Asset> ticketUpdates = new List<Asset>();
    for (Asset ticket : [
      SELECT Id, Status, Fattura_Pagata__c
      FROM Asset
      WHERE
        Order_Product__c IN :paidOrderItemIds
        AND Status != 'Annullato'
        AND RecordType.DeveloperName = :TICKET_RECORD_TYPE_DEVELOPER_NAME
        AND (Status = :TICKET_STATUS_ORDERED
        OR Fattura_Pagata__c = FALSE)
    ]) {
      ticketUpdates.add(
        new Asset(
          Id = ticket.Id,
          Status = TICKET_STATUS_AVAILABLE,
          Fattura_Pagata__c = true
        )
      );
    }

    if (!ticketUpdates.isEmpty()) {
      update ticketUpdates;
    }
  }

  private class TrancheRollup {
    Integer totalLines = 0;
    Integer creditedLines = 0;
    Decimal amount = 0;
    Integer paidLines = 0;
    Integer linesToInvoice = 0;
    Date firstOpenDueDate;

    Boolean isFullyPaid() {
      return totalLines > 0 && paidLines == totalLines;
    }

    String status() {
      if (totalLines == 0 && creditedLines > 0) {
        return TRANCHE_STATUS_CREDITED;
      }
      if (isFullyPaid()) {
        return TRANCHE_STATUS_PAID;
      }
      if (paidLines > 0) {
        return TRANCHE_STATUS_PARTIAL;
      }
      return TRANCHE_STATUS_OPEN;
    }
  }
}
