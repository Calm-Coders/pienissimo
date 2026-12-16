---
id: OI-442
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Anita Aga
org: both
raised: 2026-12-16
updated: 2026-12-16
depends_on: [OI-434, OI-427]
severity: high
uncertain: the field is named only as "codice agente" and its API name was not established, nor whether the demand comes from a validation rule, a required field on the layout or Apex. No screenshot was attached to this mail. Whether this is the same cause as the LeadConversionTrigger failures of the same day is not established
source: Gmail 1a27f486f9b90a9b 2026-12-16 14:36:20Z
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
