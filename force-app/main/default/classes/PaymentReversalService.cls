public without sharing class PaymentReversalService {
  private static final String PAYMENT_STATUS_PAID = 'Paid';
  private static final String TICKET_RECORD_TYPE = 'Ticket';
  private static final String TICKET_STATUS_AVAILABLE = 'Disponibile';
  private static final String TICKET_STATUS_ORDERED = 'Ordinato';

  // Before update: save the flag with the payment change, without extra DML.
  public static void updateLineReversalFlags(
    List<OrderItem> newLines,
    Map<Id, OrderItem> oldLineMap
  ) {
    if (newLines == null || oldLineMap == null) {
      return;
    }
    for (OrderItem line : newLines) {
      if (line == null) {
        continue;
      }
      OrderItem oldLine = oldLineMap.get(line.Id);
      if (oldLine == null) {
        continue;
      }
      if (
        line.Nota_Credito__c != null ||
        line.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID
      ) {
        line.Pagamento_Stornato__c = false;
      } else {
        // Ordinary unpaid instalments never become reversals. An existing
        // reversal stays unresolved across further non-Paid status changes.
        line.Pagamento_Stornato__c =
          oldLine.Pagamento_Stornato__c == true ||
          oldLine.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID;
      }
    }
  }

  // After update: suspension reflects ALL unresolved lines on each Order.
  public static void refreshOrderSuspension(
    List<OrderItem> newLines,
    Map<Id, OrderItem> oldLineMap
  ) {
    if (newLines == null || oldLineMap == null) {
      return;
    }
    Set<Id> orderIds = new Set<Id>();
    for (OrderItem line : newLines) {
      if (line == null) {
        continue;
      }
      OrderItem oldLine = oldLineMap.get(line.Id);
      if (oldLine == null) {
        continue;
      }
      if (
        line.Pagamento_Stornato__c != oldLine.Pagamento_Stornato__c ||
        (line.OrderId != oldLine.OrderId &&
        (line.Pagamento_Stornato__c == true ||
        oldLine.Pagamento_Stornato__c == true))
      ) {
        if (line.OrderId != null) {
          orderIds.add(line.OrderId);
        }
        if (oldLine.OrderId != null) {
          orderIds.add(oldLine.OrderId);
        }
      }
    }
    if (orderIds.isEmpty()) {
      return;
    }

    // Lock before reading sibling lines so concurrent payment updates cannot
    // overwrite the parent flag with a stale aggregate.
    List<Order> orders = [
      SELECT Id, Pagamento_In_Sospeso__c
      FROM Order
      WHERE Id IN :orderIds
      FOR UPDATE
    ];
    Set<Id> suspendedOrderIds = new Set<Id>();
    for (AggregateResult result : [
      SELECT OrderId
      FROM OrderItem
      WHERE
        OrderId IN :orderIds
        AND Pagamento_Stornato__c = TRUE
        AND Nota_Credito__c = NULL
      GROUP BY OrderId
    ]) {
      suspendedOrderIds.add((Id) result.get('OrderId'));
    }

    List<Order> orderUpdates = new List<Order>();
    for (Order record : orders) {
      Boolean suspended = suspendedOrderIds.contains(record.Id);
      if (record.Pagamento_In_Sospeso__c != suspended) {
        orderUpdates.add(
          new Order(Id = record.Id, Pagamento_In_Sospeso__c = suspended)
        );
      }
    }
    if (!orderUpdates.isEmpty()) {
      update orderUpdates;
    }
  }

  // Called with Trigger.new and Trigger.oldMap after invoice payment aggregation.
  // An unchanged unpaid line is not a new reversal; blank is a reversal from Paid.
  // Detection only: the caller decides when to apply the reversal's effects.
  public static List<OrderItem> getReversedLines(
    List<OrderItem> newLines,
    Map<Id, OrderItem> oldLineMap
  ) {
    List<OrderItem> reversedLines = new List<OrderItem>();
    if (newLines == null || oldLineMap == null) {
      return reversedLines;
    }

    for (OrderItem line : newLines) {
      if (line == null) {
        continue;
      }
      OrderItem oldLine = oldLineMap.get(line.Id);
      if (
        oldLine != null &&
        line.Nota_Credito__c == null &&
        oldLine.Mexal_Payment_Status__c == PAYMENT_STATUS_PAID &&
        line.Mexal_Payment_Status__c != PAYMENT_STATUS_PAID
      ) {
        reversedLines.add(line);
      }
    }
    return reversedLines;
  }

  // A tranche releases its tickets together, so losing payment affects every
  // line in that tranche. Without a tranche, only the reversed line is affected.
  public static void reverseTicketAvailability(List<OrderItem> reversedLines) {
    if (reversedLines == null || reversedLines.isEmpty()) {
      return;
    }

    Set<Id> reversedLineIds = new Set<Id>();
    Set<Id> trancheIds = new Set<Id>();
    for (OrderItem line : reversedLines) {
      if (line == null || line.Id == null) {
        continue;
      }
      reversedLineIds.add(line.Id);
      if (line.Tranche__c != null) {
        trancheIds.add(line.Tranche__c);
      }
    }
    if (reversedLineIds.isEmpty()) {
      return;
    }

    List<Asset> ticketUpdates = new List<Asset>();
    for (Asset ticket : [
      SELECT Id
      FROM Asset
      WHERE
        (Order_Product__c IN :reversedLineIds
        OR Order_Product__r.Tranche__c IN :trancheIds)
        AND RecordType.DeveloperName = :TICKET_RECORD_TYPE
        AND (Status = :TICKET_STATUS_AVAILABLE
        OR (Status = :TICKET_STATUS_ORDERED
        AND Fattura_Pagata__c = TRUE))
    ]) {
      // Preserve all other lifecycle states, including used/cancelled tickets.
      ticketUpdates.add(
        new Asset(
          Id = ticket.Id,
          Status = TICKET_STATUS_ORDERED,
          Fattura_Pagata__c = false
        )
      );
    }
    if (!ticketUpdates.isEmpty()) {
      update ticketUpdates;
    }
  }
}
