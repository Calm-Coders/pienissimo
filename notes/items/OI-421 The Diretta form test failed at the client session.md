---
id: OI-421
type: open-item
status: open
owner: Fabrizio Mastracci
with: Matteo Distaso, Elena Spini
org: both
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-414, OI-176, OI-420]
blocks: [OI-417]
severity: gating
requirement: DM-04
uncertain: the cause is unknown. The submission used an invented VAT, so it should have produced a Lead rather than an Opportunity. Whether the record type Diretta, the republished landing page, a missing mandatory value or the form build is at fault was not established on the call and nobody has looked since. No org inspection was made by this sweep
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:48-00:52
also_source: Slack C0B5T3RB4FM 2026-12-11 18:15:00 CET
---

# OI-421 - The Diretta form test failed at the client session

**The one end-to-end test the client ran themselves, live, in the session booked to
demonstrate exactly this, produced nothing. Three days before the tutors go live it
is unexplained and parked on a Monday conversation.**

## What happened

Matteo Distaso rebuilt the `Richiesta info diretta 15/12/2026` form during the call
— hidden and pre-filled `nome`, `cognome`, `telefono`, `email`, `partita IVA`,
`azienda`, plus `categoria`, `sottocategoria` and `tipo opportunita`, record type
**`Diretta`** — republished it and its test landing page, and submitted it with an
**invented VAT** and an obviously fake name.

> _**Matteo Distaso:** "Ok, dovremmo vedere se e arrivato."_
>
> _**Elena Spini:** "Comunque pero non ti vedo in diretta … **No, infatti non ci sei
> come diretta.**"_
>
> _**Matteo Distaso:** "**Non ci sono proprio.**"_
>
> _**Elena Spini:** "Ha creato Sabatino uno standard, ma … io quello di prima diretta.
> **Non lo so, lo possiamo vedere con Fabrizio lunedi. Non so che dirti io qua,
> sinceramente.**"_

## 🔑 What the failure narrows down

1. 🔑 **With an invented VAT the expected result is a Lead**, not an Opportunity —
   Elena Spini said so minutes earlier: _"se la inventi esce come lead"_. So this is
   not the Account-matching path failing; **the record was not created at all**.
2. 🔑 **A `Standard` Lead from Sabatino Rinaldi did arrive** in the same window, and
   Elena Spini's own earlier `Diretta` submission also appeared. So Web-to-Lead and
   the trigger were working.
3. ⚠ **The difference is the form, not the org.** Candidates: a mandatory value the
   rebuilt form no longer sends, a picklist value that does not exist in production
   ([OI-422](OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md)),
   or the landing page serving a stale copy — Matteo Distaso himself raised that
   republishing the form means republishing the landing: _"se io ripubblicavo il form
   dovevo ripubblicare la landing, vero?"_, and Elena Spini could not confirm.
4. 🔴 **And it cannot be diagnosed from the outside**, because a refused submission
   leaves no trace →
   [OI-420](OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md).

## Where it was parked

Matteo Distaso asked for exactly the right thing and got an informal answer:

> _"questo e il form, se lui poi lo riesce gia a controllare, che magari vede che
> dice 'nel form hai scordato questo, questo e questo', mi puo mandare una mail per
> dirmelo?"_

Elena Spini took the form name — `Richiesta info diretta 15/12/2026` — and agreed to
_"un passaggio con Fabrizio"_ on **Monday 14 December**, which is go-live day. The
weekly status records it as _"La prova di Matteo D. sul form della diretta pero non e
andata"_ and assigns **Fabrizio Mastracci** to _"sistemare il form della diretta e
dare riscontro al cliente"_.

## 🔴 Why this is gating

- 🔴 **It is the only client-run test of the form path, and it failed.** What the
  session demonstrated successfully was ROMI driving its own form; the client driving
  their own form did not work →
  [OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md).
- 🔴 **The `Diretta` record type has never once produced a working Lead in this
  record.** It is the record type Web-to-Lead was assigning to everything
  ([OI-176](OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md)),
  the production form was only ever simulated, and now a real submission against it
  disappeared.
- 🔴 **The form is named for 15 December** and there is a broadcast behind it.
- 🔴 **The flow of the same name errored in production on 10 December**
  (`Richiesta Info Diretta 15/12/2026 Flow`, Gmail `1a260708c9ad8d94`), on the Apex
  guard that has since been removed. **Whether that flow is still wired to this form
  is unverified.**

## What is owed

- **The cause**, from Fabrizio Mastracci, with the form in hand.
- **A retest the client runs**, not ROMI.
- **A written reply to Matteo Distaso** listing what the form is missing, as he asked
  for.
