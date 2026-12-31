---
id: OI-440
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-31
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

## 🟡🔑 2026-12-24 - built as a formula, where the call said lookup

Commit **`4311e40`** (Anita Aga, 24/12 10:17:33+01:00, _"Show the contact Name in quote"_),
the first work of the day, in **PR #141** — opened 16:59:32Z against `DevMain`, **still
open**, 0 reviews, 0 comments. The sheet's **row 12** moved to `In UAT` the same afternoon.

**What was built**, in six files:

| Change | File |
| --- | --- |
| New `Account.Nome_Contatto_Principale__c`, Text(255) | `objects/Account/fields/` |
| New `Quote.Nome_Contatto_Principale__c`, **formula** `Opportunity.Account.Nome_Contatto_Principale__c` | `objects/Quote/fields/` |
| `syncAccountPrincipalNames` on after-insert, after-update, after-delete and after-undelete | `ContactTriggerHandler.cls` (+72) |
| Field read access | `Agente` and `Full_Permission` permission sets |
| **`Record.ContactId` replaced by the new field** on the quote record page | `Quote_Record_Page.flexipage` |

The Apex mirrors the existing `Email_Contatto_Principale__c` pattern exactly: it reads the
`Contatto_Principale__c = TRUE` Contact of each affected Account, ordered
`LastModifiedDate DESC, CreatedDate DESC`, and writes its `Name` onto the Account. Both
field descriptions say so in as many words.

🟢 **It answers the client's sentence.** The quote now shows the primary contact's name.

### 🔴 Four things it does not answer

1. 🔑 **Elena Spini said _"mancava la lookup"_ and this is a formula.** A formula is not
   overridable on an individual quote, and it resolves to blank wherever the Quote has no
   Opportunity or the Opportunity's Account has no primary Contact. Whether a read-only
   derived value is what she meant is **unasked**.
2. 🔴 **The quote PDF was not touched.** The `uncertain:` clause above — record, PDF or
   mail — is still open, and [the PDF field mapping](../Quote%20PDF%20field%20mappings.md)
   carries no new field. If the client meant the document, this does not reach it.
3. 🔴 **`Record.ContactId` was removed from the quote record page**, not supplemented. A
   field the page carried since it was built is gone, and nobody asked for its removal.
4. 🔴 **A backfill is required and nothing says it has been run.** The method is
   deliberately `public` — the comment reads _"Public so existing Accounts can be
   initialized explicitly after deployment"_ — so every Account that existed before the
   deploy shows blank until someone invokes it. **No source names an owner or a date for
   that run.**

⚠ **`In UAT` is the sheet's word.** The code is on `ModificationsRequiredByClient2`;
`DevMain` does not carry it and no org was opened. ⚠ No Apex test accompanies the 72 new
lines — recorded for [OI-64](OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md)'s
brief, not acted on.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so sheet row 12 is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
