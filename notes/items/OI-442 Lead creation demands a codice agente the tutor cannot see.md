---
id: OI-442
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Anita Aga
org: both
raised: 2026-12-16
updated: 2026-12-18
depends_on: [OI-434, OI-427]
severity: high
uncertain: the field is named only as "codice agente" and its API name was not established, and what the client changed on 18 December to make the error stop is not stated anywhere, nor whether the demand comes from a validation rule, a required field on the layout or Apex. No screenshot was attached to this mail. Whether this is the same cause as the LeadConversionTrigger failures of the same day is not established
source: Gmail 1a27f486f9b90a9b 2026-12-16 14:36:20Z, Gmail 1a288f626fc78db5 2026-12-18 11:42:42Z
---

# OI-442 - Lead creation demands a codice agente the tutor cannot see

**A tutor creating a Lead is stopped at save and told to supply the agent code, and the
agent code is not on their layout. The platform asks for something it does not show —
a blocking defect on the primary tutor workflow.**

## The report

Fabrizio Paganelli, **16 December 14:36:20Z**, subject `Creazione Lead`:

> _"abbiamo un caso in cui **il tutor crea un nuovo Lead**. In fase di salvataggio
> **chiede di inserire il codice agente, ma il campo non e visibile al tutor**."_

## 🔴 Why it is high severity and not a layout nit

1. **It blocks the save.** The tutor cannot complete the action at all. Creating Leads is
   the tutors' first-line work and the whole form-to-Lead design
   ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md))
   rests on Leads being creatable.
2. **It is the third permission-shaped defect of the go-live week**, after the Calendar
   event create ([OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md))
   and the list filters ([OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)) —
   both of which were diagnosed to the **Agente** profile and remedied in source the same
   day this was reported. ⚠ **Whether this is a fourth Agente finding or a validation rule
   is not established**; a hidden-but-required field reads as field-level security against
   a required field, which is a different fault from a missing user permission.
3. 🔴 **It arrived at 14:36Z, four minutes after ROMI decided to defer the batch**, so it
   is held for the 21 December call with the rest — and it is the one of the twelve that
   stops work today.

## What is owed

- **The field's API name** and what demands it — rule, layout or Apex.
- **Whether the tutor should supply it at all.** The agent on a Lead has until now been
  derived from the Account or the owner, not typed; if it is derived, the demand is the
  bug.

## 2026-12-17 - the first ROMI reply, and it asks rather than answers

Elena Spini to Fabrizio Paganelli, **17 December 14:55:50Z**:

> _"per questo problema **qual e il nome del tutor** che ha avuto l'errore e **che
> tipologia di Lead** stavate creando?"_

🟢 **It is the first contact on this item** and it asks the two right questions — the user
(for the profile and permission sets) and the record type (for the layout and the
validation rule). ⏱ **One day and twenty minutes** from the report.

🔴 **It is still open and still blocking.** No answer from the client is in this window,
nothing was diagnosed, and this remains the one of the twelve that stops a tutor working
today.

🔑 **`Codice Agente` turns out to be on the Order too.** Both failing Mexal orders carry a
populated `Codice Agente` field on the Order layout
([OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md)),
and a validation rule reading _"Agente e obbligatorio"_ on `Account.Agente__c` broke a
Contact delete the same day
([OI-452](OI-452%20Deleting%20a%20Contact%20fails%20because%20Agente%20is%20mandatory%20on%20the%20Account.md)).
⚠ **Three production faults now touch the agent concept.** Whether they share one cause is
not established.

## 2026-12-18 - the client closed it themselves, and nobody knows how

`amministrazione@pienissimo.com` to Elena Spini and Fabrizio Paganelli, **18 December
11:42:42Z**, in reply to her two questions, in full:

> _"**Dovremmo aver risolto**"_

🟢 **The blocking defect appears to have stopped**, two days after it was reported, so no
tutor is stopped today.

🔴 **But neither question was answered.** Elena Spini asked which tutor and which Lead
record type; the reply names neither, gives no cause and no remedy, and _"dovremmo"_ is
conditional — it is a belief, not a confirmation. **Nothing in this record says what
changed.**

⚠ **ROMI did not fix it.** No commit, no deployment and no permission change is recorded
between the report and this reply, so whatever happened happened on the client's side or
by a workaround — and the client cannot alter a validation rule, a layout or field-level
security in that org without a ROMI deploy. 🔴 **Either the demand was configuration a
client admin could reach, or a tutor was simply given the agent code and the defect is
still there for the next one.** Unestablished.

🔑 **So the item is not closed, it is unexplained**, and it stays `open`: the cause that
would tell the three agent-shaped faults of this week
([OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md),
[OI-452](OI-452%20Deleting%20a%20Contact%20fails%20because%20Agente%20is%20mandatory%20on%20the%20Account.md))
apart is still unknown, and it is now less likely than before that anyone will go looking.

⏱ **One day twenty-three hours** from report to the client's own resolution claim.
