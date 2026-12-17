---
id: OI-451
type: open-item
status: open
owner: Elena Spini
with: Elisa Migliano, Fabrizio Paganelli
org: both
raised: 2026-12-17
updated: 2026-12-17
depends_on: [OI-432, OI-186]
severity: medium
uncertain: the screen the tutor refers to is in an attachment that was not opened, so "e vuoto" is her description and not a verified state. Whether the list view filters on owner, on an Agente field or on something else is not established and the org was not inspected. Whether the second point was simply missed or judged answered by the first is not stated
source: Gmail 1a2831d15b37b8f2 2026-12-17 08:27:29Z and 15:40:06Z
---

# OI-451 - The Account Personali list view returns nothing for the tutors

**A named tutor reported two things on the same morning. ROMI answered the first and did
not answer the second, which is that the list view built to show a tutor their own
customers shows them nothing.**

## The report

`amministrazione@pienissimo.com` (Elisa Migliano) forwarded it to Elena Spini at
**17 December 08:27:29Z**, subject `I: segnalazioni salesforce`, relaying
**Barbara Giordani, Tutor**:

> _"come anticipato telefonicamente, vi segnalo due cose che ho riscontrato_
> - _**la possibilita di mettere filtri e bloccata**_
> - _**se seleziono ACCOUNT PERSONALI non c'e nulla di filtrato - vedi screen - e
>   vuoto**"_

🔑 **It had already been raised by telephone** — _"come anticipato telefonicamente"_ — so
the written report is the second contact, not the first.

## The answer, and what it leaves out

Elena Spini replied at **15:40:06Z**, seven hours later, copying Fabrizio Paganelli:

> _"questa e la list view di **'Account Personali' pubblica e disponibile per tutti gli
> utenti, quindi sara sempre bloccata**. Con il deploy delle nuove funzionalita i tutor
> ora potranno creare e personalizzare le proprie list view (in modo che non saranno poi
> visibili a tutti)."_

🟢 **That answers the first point correctly** — it is the `CreateCustomizeFilters` grant
of [OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md),
and the public list view is deliberately not editable.

🔴 **It does not answer the second.** _"Non c'e nulla di filtrato … e vuoto"_ is not a
complaint about editing a list view; it is a report that a list view named **Account
Personali** returns no rows for the person it exists to serve. The reply does not mention
it, and the remedy offered — build your own list view — presumes the data is reachable,
which is the thing in question.

## Why it matters

1. 🔑 **It is the only evidence in this record about what the tutor-scoped view actually
   returns.** The sharing model was never agreed
   ([OI-186](OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)),
   and on 15 December the client accepted wide visibility in writing — so a *personal*
   list that is empty is either a filter on a field nobody populates, or ownership that
   was never assigned by the migration.
2. ⚠ **It may be the same root as
   [OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)** —
   per-user scoping that does not exist. Not established.
3. 🔴 **The tutor has had no answer on her own point**, having raised it twice.

## What is owed

- **What `Account Personali` filters on**, and whether any Account satisfies it.
- **A reply to the second point.**
