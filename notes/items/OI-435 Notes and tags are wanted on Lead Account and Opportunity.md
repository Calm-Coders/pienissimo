---
id: OI-435
type: open-item
status: in-progress
owner: Anita Aga
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-16
updated: 2026-12-21
depends_on: [OI-434]
severity: medium
uncertain: the client asks both for a free-text note and for a tag, and the mail treats "Note/Tag" as one need; which of the two the Notes related list answers is not stated. Whether the note transfer from Lead to the Account referente is possible at conversion was not assessed. Whether the Kanban requirement can be met at all with ContentNote, which is not a field, was not assessed
source: Gmail 1a27efc972d12c12 2026-12-16 13:13:30Z, git 940143d
---

# OI-435 - Notes and tags are wanted on Lead Account and Opportunity

**The commercial department wants notes it can keep on a Lead, carry to the Account when
that Lead converts, and read off the Opportunity Kanban. Part of it was built the same
afternoon; the part that carries the note across the conversion was not.**

## The request

Fabrizio Paganelli, **16 December 13:13:30Z**, subject `Note e Tag`, with a screenshot:

> _"Sarebbero da gestire i Campi Note/Tag su: Lead, Account, Opportunity. Abbiamo visto
> che c'e la possibilita di inserire **Etichette**? Ma **i tutor non lo possono fare**."_

Three needs, in his own numbering:

1. **Lead** — _"i tutor commerciali si scrivono note che devono ricordare"_, and
   🔑 _"se quel Lead diventa un Referente e quindi Account **le note sul Lead dovrebbero
   essere trasferite sul Referente dell'Account**"_.
2. **Opportunity** — notes or tags _"visibili anche nella visualizzazione **KANBAN**"_.
3. **Account** — notes already exist and relate to other objects; he asks ROMI to
   explain the logic: _"avremmo piacere che ci spiegaste le logiche"_.

## 🟢 What was built, 37 minutes later

Commit **`940143d`** (Anita Aga, 16/12 14:50:30+01:00, in PR #137) adds a
`force:relatedListSingleContainer` for **`AttachedContentNotes`** to the left sidebar of
both `Lead_Record_Page_Three_Column` and `Opportunity_Record_Page_Three_Column`, ten rows,
action bar on. [The 16 December request tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md) records it `Deployed`.

## 🔴 What that does and does not answer

| Need | State |
| --- | --- |
| Notes visible and creatable on Lead and Opportunity | 🟢 **Built** — the related list is on both record pages |
| Notes carried from Lead to the Account referente at conversion | 🔴 **Not built, not designed.** This is the actual requirement and it is a conversion-time behaviour, not a layout |
| Notes or tags on the Opportunity **Kanban** | 🔴 **Not addressed.** The Kanban shows fields; `ContentNote` is a related record, so this may not be satisfiable as asked |
| Tags / `Etichette` for tutors | 🔴 **Not addressed.** The permission that withholds Topics from the Agente users was not identified |
| An explanation of the Account note logic | 🔴 **Owed to the client** |

⚠ **The build landed before the deferral.** `940143d` is 13:50:30Z and Elena Spini's
_"prendiamo tempo"_ is 14:32Z, so this item is the one of the twelve that was partly
answered before the rest were held for
[the 21 December call](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).
🔴 **Nobody has told the client any of it.**

## 🟢 2026-12-17 - half of it shipped, and the half that shipped is the easy half

Elena Spini's production-release mail, **17 December 15:35:32Z**:

> _"**Lead, Account e Opportunity: aggiunta la related list Note nel layout.**"_

🟢 **The Notes related list is in production on all three objects** — broader than
[the tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md) row 5, which named
only _"Lead / Opportunity"_, and the client asked for all three. ⏱ **One day and two
hours**. Owner `Ana`, `Deployed`.

🔴 **The tags are untouched.** The client's request was _"Campi Note/Tag"_, and the tag
half — the part he explained at length, that the tutors cannot create Etichette — has its
own unstarted tracker row (**17, `Note e Tag`, owner Aurel, no status**) and is held for
the 21 December call. **Standard Salesforce Topics require a user permission the Agente
population does not have**, which is the same class of finding as
[OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)
and [OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md) —
⚠ inferred from the pattern, not verified.

⚠ **Notes are not tags.** A related list of Notes gives the tutors somewhere to write;
it does not give them the searchable classification the mail asked for.

## 🟢 2026-12-21 - confirmed in production

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md), 00:23:39.
Elena Spini, going down the sheet: _"le note su Lead account opportunita sono gia in PROD
in produzione"_, and Fabrizio Paganelli answered _"si"_ — the client confirming receipt,
not just ROMI asserting delivery.

**Resolved** for the Notes half. Sheet **row 5** carries `Deployed`; it is one of the four
deployed rows of twenty.

⚠ **The Tags half of this item was never mentioned**, in the call or in the sheet. Sheet
**row 17** still reads only `Note e Tag` with no status and no priority, and nobody raised
it. Whether tags were delivered, dropped or forgotten is **not established**.
