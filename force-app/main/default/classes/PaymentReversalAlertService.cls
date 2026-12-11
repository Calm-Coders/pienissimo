public without sharing class PaymentReversalAlertService {
  private static final String NOTIFICATION_TYPE = 'Payment_Reversal';

  // Called only for actual Paid -> non-Paid transitions, not every unpaid sync.
  // Group lines so a reversed invoice produces one alert per affected Order.
  public static void notifyReversals(List<OrderItem> reversedLines) {
    if (reversedLines == null || reversedLines.isEmpty()) {
      return;
    }
    Set<Id> orderIds = new Set<Id>();
    Set<Id> reversedLineIds = new Set<Id>();
    for (OrderItem line : reversedLines) {
      if (line != null && line.Id != null && line.OrderId != null) {
        orderIds.add(line.OrderId);
        reversedLineIds.add(line.Id);
      }
    }
    if (orderIds.isEmpty()) {
      return;
    }

    List<CustomNotificationType> notificationTypes = [
      SELECT Id
      FROM CustomNotificationType
      WHERE DeveloperName = :NOTIFICATION_TYPE
      LIMIT 1
    ];
    if (notificationTypes.isEmpty()) {
      throw new PaymentReversalAlertException(
        'Tipo di notifica Payment_Reversal non configurato.'
      );
    }

    Map<Id, List<String>> lineDetailsByOrderId = new Map<Id, List<String>>();
    for (OrderItem line : [
      SELECT Id, OrderId, OrderItemNumber, Product2.Name
      FROM OrderItem
      WHERE Id IN :reversedLineIds
      ORDER BY OrderItemNumber, Id
    ]) {
      if (!lineDetailsByOrderId.containsKey(line.OrderId)) {
        lineDetailsByOrderId.put(line.OrderId, new List<String>());
      }
      String lineNumber = String.isBlank(line.OrderItemNumber)
        ? String.valueOf(line.Id)
        : line.OrderItemNumber;
      // Keep every line identifiable in the Task's 32,000-character comments.
      String productName = line.Product2 == null ? '' : line.Product2.Name;
      if (productName == null) {
        productName = '';
      } else if (productName.length() > 100) {
        productName = productName.left(97) + '...';
      }
      lineDetailsByOrderId.get(line.OrderId)
        .add('- ' + lineNumber + ' - ' + productName);
    }

    List<Task> tasks = new List<Task>();
    for (Order orderRecord : [
      SELECT
        Id,
        OrderNumber,
        OwnerId,
        Owner.IsActive,
        Opportunity.OwnerId,
        Opportunity.Owner.IsActive
      FROM Order
      WHERE Id IN :orderIds
    ]) {
      Id recipientId = resolveRecipient(orderRecord);
      String orderNumber = orderRecord.OrderNumber;
      tasks.add(
        new Task(
          WhatId = orderRecord.Id,
          OwnerId = recipientId,
          Subject = String.format(
              Label.Payment_Reversal_Subject,
              new List<String>{ orderNumber }
            )
            .left(250),
          Description = String.format(
              Label.Payment_Reversal_Task_Body,
              new List<String>{ orderNumber }
            ) +
            '\n\n' +
            Label.Payment_Reversal_Task_Lines +
            '\n' +
            String.join(lineDetailsByOrderId.get(orderRecord.Id), '\n'),
          Status = 'Not Started',
          Priority = 'Normal',
          ActivityDate = Date.today()
        )
      );
    }

    // Keep Tasks and payment changes in the same transaction. A failure must
    // surface so the sync can retry, rather than silently losing an alert.
    insert tasks;
    for (Task taskRecord : tasks) {
      Messaging.CustomNotification notification = new Messaging.CustomNotification();
      notification.setNotificationTypeId(notificationTypes[0].Id);
      notification.setTitle(taskRecord.Subject);
      notification.setBody(
        String.format(
            Label.Payment_Reversal_Notification_Body,
            new List<String>{ taskRecord.Subject }
          )
          .left(750)
      );
      notification.setTargetId(taskRecord.WhatId);
      notification.send(new Set<String>{ String.valueOf(taskRecord.OwnerId) });
    }
  }

  private static Id resolveRecipient(Order orderRecord) {
    if (
      orderRecord.Opportunity != null && orderRecord.Opportunity.Owner.IsActive
    ) {
      return orderRecord.Opportunity.OwnerId;
    }
    if (orderRecord.Owner.IsActive) {
      return orderRecord.OwnerId;
    }
    throw new PaymentReversalAlertException(
      'Nessun responsabile attivo per lo storno dell ordine ' +
        orderRecord.OrderNumber +
        '.'
    );
  }

  public class PaymentReversalAlertException extends Exception {
  }
}
