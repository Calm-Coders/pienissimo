---
id: OI-440
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-21
depends_on: [OI-434, OI-431]
severity: medium
uncertain: whether the client means the quote record, the quote PDF or the acceptance mail was not stated - the mail says only "nel preventivo", and the screenshot was not opened. Which of the several contact fields is meant by "contatto principale" was not established
source: Gmail 1a27f20cadb81f4f 2026-12-16 13:53:03Z
---

# OI-440 - The quote carries the contact email but not the referente name

**The quote shows the main contact's email address and not their name. A small omission,
and the second defect of the week in the documents that reach a customer.**

## The report

Fabrizio Paganelli, **16 December 13:53:03Z**, subject `Preventivi - Nome Referente`,
with a screenshot — and, unusually for the day, **not copying
`amministrazione@pienissimo.com`**:

> _"Abbiamo notato che nel preventivo viene riportato **la mail del contatto principale**.
> Non viene pero riportato anche il **Nome Referente**"_

## 🔑 It belongs with the contract defects

[OI-431](OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)
found three omissions in the CORSI contract PDF on 15 December; this is a fourth omission
in the quote itself, found the next day. 🔑 **Both come from the client reading documents
that go to customers, and both were found by Pienissimo rather than by a ROMI test.**

🟢 The quote PDF field mapping is documented here —
[Quote PDF field mappings](../Quote%20PDF%20field%20mappings.md) — so if the defect is in
the PDF rather than the record, where to change it is known. ⚠ **Which of the two the
client means is not established.**

## What is owed

- **Whether it is the record, the PDF or the mail.**
- **Which contact field** — the quote has more than one route to a person, and the
  Contact match rule itself is contested in
  [OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md).

## 🔴 2026-12-21 - confirmed as a bug, marked High, and then skipped for time

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
01:14:53, **row 12**, priority **High**. The row text keeps the client's own hedge:
_"Preventivi - Nome Referente >> qui forse bug"_.

Elena Spini dropped the hedge in the room:

> _"in realta se cioe non e forse bug, **mi sa che e un bug**. Abbiamo visto manca il nome
> referente"_

and, asked by Aurel Mrruku whether the name itself was missing, gave the precise shape:

> _"**mancava la lookup** sul preventivo del nome referente e una volta che si creava la
> quote poi…"_

— the sentence stops there. Aurel Mrruku answered only _"ok, ok, ok"_ and Elena Spini moved
straight to the next row.

- 🔑 **So the defect is now named: a missing lookup on the Quote**, not a missing value.
  That is narrower and more actionable than what this note carried, and it is the first
  statement of where to look.
- 🔴 **Nothing was agreed.** No reproduction, no record cited, no owner named, no date. The
  highest-priority defect in the batch got **38 seconds**, and the call then spent eleven
  minutes on the Mexal sync.
- ⚠ **What happens "una volta che si creava la quote" is unrecorded** — the sentence was
  never finished and nobody asked. Whether the consequence is a blank PDF field, a failed
  send, or something else is unknown.
- ⚠ No org inspection was made by this sweep; `requirements-check` is read-only on the org.
