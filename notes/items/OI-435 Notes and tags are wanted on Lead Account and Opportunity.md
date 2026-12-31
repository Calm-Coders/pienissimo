---
id: OI-435
type: open-item
status: in-progress
owner: Anita Aga
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-16
updated: 2026-12-31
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

## 🔴 2026-12-24 - a Notes related list was added to a fourth object, and the commit names a fifth

Commit **`54833ea`** (Anita Aga, 24/12 17:09:58+01:00), the last of the day, in **PR #141**
— opened 16:59:32Z against `DevMain`, **still open**, 0 reviews, 0 comments.

**The commit subject is _"added note related list on account"_. The only file it changes is
`Contact_Record_Page_Three_Column.flexipage-meta.xml`**, and the component it adds carries
`parentFieldApiName` = **`Contact.Id`**, `relatedListApiName` = `AttachedContentNotes`, ten
rows, action bar on — the same `force:relatedListSingleContainer` shape as `940143d` put on
Lead and Opportunity on 16 December, in the right sidebar.

🔴 **So the subject says Account and the diff says Contact, and the two cannot both be
right.** ⚠ Which was intended is **not established** — no message, mail or sheet row states
it, and no org was opened. Either an Account page was meant and the wrong file was edited,
or Contact was meant and the subject is wrong.

🔑 **Nobody asked for Notes on Contact.** Fabrizio Paganelli's request of 16/12 names
**Lead, Account and Opportunity**, and Elena Spini's 17/12 release mail told the client all
three were done — _"Lead, Account e Opportunity: aggiunta la related list Note nel
layout"_ — which the client confirmed in the 21/12 call. If that statement was true, this
commit is redundant on Account and unrequested on Contact; if it was not true, the client
was told in writing about work that had not landed. **Nothing in this record settles
which.**

- ⚠ **Sheet row 17, `Note e Tag`, is still blank** — no Stato, no Priorita — a fourth
  consecutive read. This commit was not recorded against it.
- 🔴 **The three unanswered halves are untouched**: the note carried from Lead to the
  Account referente at conversion, tags/`Etichette` for the tutor population, and the
  explanation of the Account note logic owed to the client.
- ⚠ **`DevMain` does not carry it** and no org was opened.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so the Contact change of `54833ea` is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
