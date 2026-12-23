---
id: OI-463
type: open-item
status: open
owner: Anita Aga
with: Elena Spini, Elisa Migliano
org: both
raised: 2026-12-22
updated: 2026-12-23
depends_on: [OI-75, OI-388]
blocks: []
severity: high
uncertain: whether the tickets were released by the ticket availability automation at all, or were migrated already Disponibile, is not established - no org inspection was made and the order is still not named in the thread, although the invoice now is. Which tranche the unpaid instalment belongs to, and whether its order line carries the tickets in question, is not stated by any source. Elena Spini's attribution of the remedy to the scadenziario deploy is her own reading; nothing in the repository ties a scadenziario work item to this symptom
source: Gmail 1a29ec36b3de8b6d 2026-12-22 17:18:44Z
also_source_2: Gmail 1a2a35e06b884819 2026-12-23 14:46:16Z (the administration reply that closes the thread)
also_source: the same thread quotes Barbara Giordani 2026-12-22 14:29 CET and the Pienissimo administration reply 2026-12-22 16:20Z
---

# OI-463 - Tickets are available on a partially paid invoice in production

**A Pienissimo tutor found that a customer's Mastery tickets are usable although the
invoice carrying them was only partially paid and one instalment came back unpaid. That
is the exact inverse of the availability rule the client themselves settled in August.
ROMI's answer is that the scadenziario deploy will correct it.**

## What was reported

The chain is three messages inside one thread, `Re: I: verifica Blu srl - biglietti
disponibili`, and it starts on the client side.

**Barbara Giordani**, a Pienissimo tutor, to the administration mailbox, **22 December
14:29 CET**:

> _"ricordati di verificare come mai i biglietti mastery del cliente in oggetto sono
> disponibili anche se la rata non e stata saldata totalmente ma solo parzialmente
> pagata."_

**Pienissimo administration (Elisa)** forwarded it to Elena Spini at **16:20Z** with the
case detail:

> _"Il cliente BLU SRL e quello che ti anticipavo in call. La fattura e la n. 3/1982,
> risulta parzialmente pagata perche ha mandato in insoluto la rata al 30.11.2026, per cui
> la fattura e aperta … ma i biglietti presenti all'interno sono disponibili"_

🔒 The outstanding amount is in the thread and is **not copied here**.

**Elena Spini** answered at **17:18:44Z**, copying Fabrizio Paganelli and Aurel Mrruku:

> _"come anticipava Fabrizio prima, questo e il comportamento che andremo a correggere con
> il deploy delle funzionalita dello **"Scadenziario"**. Per allineamento, ti confermo che
> stiamo gia lavorando in UAT su questi temi seguendo le specifiche condivise nel meeting
> del 30/11."_

## 🔑 Why it matters: it contradicts a rule the client wrote

[OI-75](OI-75%20Ticket%20availability%20rule.md) states the rule, settled with
[Elisa Migliano](../people/Elisa%20Migliano%20-%20Pienissimo%20administration.md) in the
06/08 closing session and never superseded:

> **A ticket becomes available when the tranche invoice carrying its order line is paid in
> full. Partial payment releases nothing.**

🔴 **Production does the opposite on a real customer**, and the person who found it is a
tutor doing ordinary work, not a tester. 🔑 **It is the same person's rule failing on the
same person's data** — administration settled the rule in August and administration is
reporting the breach in December.

## What is and is not established

1. 🔑 **The symptom is confirmed by the client's own administration**, with an invoice
   number and a dishonoured instalment date. It is not a suspicion.
2. 🔴 **The cause is not established.** No org inspection was made by this sweep, the
   order is not named, and nothing says whether these tickets were released by the
   availability automation or arrived already `Disponibile` from the migration — which
   [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)
   records as having happened to a different population.
3. ⚠ **The remedy is asserted, not demonstrated.** Elena Spini attributes the fix to the
   scadenziario deploy
   ([OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)),
   and the scadenziario work is real and in flight — but **no source states that the
   scadenziario work addresses availability-on-partial-payment**, and no commit, PR or
   note ties the two. ⚠ An insoluto (a returned direct debit) is specifically a reversal
   case, and the reversal path *was* touched the same morning (below), which makes the
   claim plausible and still unverified.
4. ⚠ **A date was not given to the client.** The reply says the deploy will correct it and
   names no deploy date.
5. 🔑 **The client was told ROMI is working to the 30/11 specifications.** That is the
   first time this record shows the 30/11 scadenziario/nota-di-credito minute being cited
   back to the client as the governing spec.

## ⚠ Adjacent, same day, different path

Anita Aga's commit `33875f1` on `DevMain21/12`, **22/12 10:17:56+01:00**, narrows
`PaymentReversalService` so that **only tickets in the available state roll back** on a
payment reversal, dropping the arm that also pulled back tickets that were `Ordered` with
`Fattura_Pagata__c = TRUE`:

```apex
-        AND (Status = :TICKET_STATUS_AVAILABLE
-        OR (Status = :TICKET_STATUS_ORDERED
-        AND Fattura_Pagata__c = TRUE))
+        AND Status = :TICKET_STATUS_AVAILABLE
```

⚠ **Recorded as adjacent, not as the remedy.** That change governs what happens *when a
payment is reversed*; this item is about tickets being available *before* the invoice is
settled. Both touch `Fattura_Pagata__c`, and nobody has said whether they are the same
piece of work.

## What is owed

- 🔴 **An org inspection**: the ticket records on that invoice's order lines, their status,
  their `Fattura_Pagata__c`, and whether an automation or the migration set them.
- 🔴 **A date for the scadenziario deploy**, which is now a client-facing commitment.
- ⚠ **Confirmation that the scadenziario scope actually contains this rule**, rather than
  the client being told it does.

## 2026-12-23 - the client closed the thread, and still has no date

The administration mailbox replied at **14:46:16Z**, in two lines:

> _"Sisi avevo capito, era solo per farvi vedere **concretamente a cosa portava questa
> situazione**"_ … _"Rimaniamo a disposizione per ulteriori informazioni"_

- 🟢 **The client is not pressing.** They accepted that the fix rides on the scadenziario
  deploy and said so plainly; the report was made to show the consequence, not to demand a
  date.
- 🔴 **Which is why the date matters more, not less.** A commitment the client has stopped
  chasing is the kind that slips. **No date exists**, and ROMI goes on leave on 24, 30 and
  31 December with the Academy edition on 19 January.
- 🟢 **One thing was added on the ROMI side.** Elena Spini's 22/12 reply, now visible in
  full inside the quote, states that ROMI is _"gia lavorando **in UAT** su questi temi
  seguendo le specifiche condivise nel meeting del 30/11"_ and points the client at the
  minute `[ROMI-PIENISSIMO] - Recap call 30/11: scenari Scadenziario e Note di credito`.
  🔑 **That is the first statement in this record that the scadenziario work is in UAT.**
  ⚠ It is still not evidence that the availability rule of
  [OI-75](OI-75%20Ticket%20availability%20rule.md) is inside that scope — the gap this item
  has carried since it was raised.
- 🔒 **The thread names the customer, the invoice number, the open amount and the date of
  the unpaid instalment.** Recorded as present and **not copied**. The record needs only
  the shape of the case: one instalment returned unpaid, the invoice stayed open, the
  tickets stayed available.
- ⚠ **Nothing in the build changed.** No commit, deploy or configuration between the report
  and this entry touches ticket availability; Anita Aga's work on 23/12 is the requests
  sheet, not this.

## Related

- [OI-75 Ticket availability rule](OI-75%20Ticket%20availability%20rule.md)
- [OI-212 A Ri.Ba. rate reads as paid before its due date](OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
- [OI-388 The scadenziario reverse flow is agreed and unbuilt](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)
- [OI-390 Migrated assets for past editions are left Disponibile in production](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)
- [The ticket lifecycle](../flows/The%20ticket%20lifecycle.md)
