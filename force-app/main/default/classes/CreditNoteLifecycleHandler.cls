public without sharing class CreditNoteLifecycleHandler {
  public static Set<Id> confirmingNoteIds = new Set<Id>();

  public static void checkNotes(
    List<Nota_Credito__c> notes,
    Map<Id, Nota_Credito__c> oldMap
  ) {
    for (Nota_Credito__c note : notes) {
      Nota_Credito__c oldNote = oldMap == null ? null : oldMap.get(note.Id);
      if (oldNote != null && oldNote.Stato__c == 'Confermata') {
        note.addError(
          'Una nota di credito confermata non puo essere modificata o eliminata.'
        );
      } else if (
        note.Stato__c == 'Confermata' && !confirmingNoteIds.contains(note.Id)
      ) {
        note.addError(
          'Usa l azione Conferma Nota di Credito per completare lo storno.'
        );
      }
    }
  }

  public static void checkLines(
    List<Riga_Nota_Credito__c> lines,
    Map<Id, Riga_Nota_Credito__c> oldMap
  ) {
    Set<Id> parentIds = new Set<Id>();
    for (Riga_Nota_Credito__c line : lines) {
      parentIds.add(line.Nota_Credito__c);
      if (oldMap != null && oldMap.containsKey(line.Id)) {
        parentIds.add(oldMap.get(line.Id).Nota_Credito__c);
      }
    }
    Set<Id> lockedIds = new Set<Id>();
    for (Nota_Credito__c note : [
      SELECT Id, Stato__c
      FROM Nota_Credito__c
      WHERE Id IN :parentIds
      FOR UPDATE
    ]) {
      if (note.Stato__c == 'Confermata') {
        lockedIds.add(note.Id);
      }
    }
    for (Riga_Nota_Credito__c line : lines) {
      Riga_Nota_Credito__c oldLine = oldMap == null
        ? null
        : oldMap.get(line.Id);
      if (
        lockedIds.contains(line.Nota_Credito__c) ||
        (oldLine != null && lockedIds.contains(oldLine.Nota_Credito__c))
      ) {
        line.addError(
          'Le righe di una nota di credito confermata non possono essere modificate o eliminate.'
        );
      }
    }
  }
}
