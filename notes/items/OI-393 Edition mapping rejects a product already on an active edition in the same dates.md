---
id: OI-393
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini, Fabrizio Mastracci
org: ROMI
raised: 2026-12-02
updated: 2026-12-02
depends_on: []
blocks: [OI-378, OI-387]
severity: high
uncertain: the rule is attested by its behaviour in production and by Aurel Mrruku's own statement of it, twice - it has not been read off the validation rule, the Apex or the flow that enforces it, so the exact predicate (which date fields, which objects, whether it is per product or per category) is inferred from three failed saves and his explanation of them. Whether the restriction is deliberate design or a side effect is not stated anywhere
source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md
also_source: Slack D0C2EN890P7 2026-12-02 17:23:27 CET
---

# OI-393 - Edition mapping rejects a product already on an active edition in the same dates

**A product cannot be mapped to two editions whose date ranges overlap. The
platform enforces it, and on 2 December it stopped ROMI's own project manager
from building the test edition that the next day's client session depends on —
three times, in production, with the technical lead on the call.**

## How it surfaced

Elena Spini was preparing the 3 December marketing demo
([the 2/12 internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md)).
She created a test edition with an order-date range of the whole of 2026, then
tried to map an active product to it. The save failed, with two different
messages across the attempts:

- _"nessun prodotto attivo della categoria da mappare"_
- _"Esiste già una mappatura edizione attiva questo prodotto"_

Aurel Mrruku diagnosed it live:

> **"non puoi avere due edizioni, quindi non puoi avere dei prodotti che cadono
> su due edizioni sulle stesse date"**
>
> _"Quei prodotti sono associati a un'edizione che è già attiva in quelle date"_
>
> _"quello che è successo è che c'erano **due edizioni nel 2026**. Quello che
> finiva il **24 novembre** e quello che finiva il **27**"_

🔑 **Why the rule exists**, in his words: _"non devono avere un prodotto che sta su
due edizioni nello stesso momento, quando si crea l'ordine si collega
all'edizione"_ — the order resolves its edition from the product and the date, so
an overlap would make that resolution ambiguous. Elena Spini supplied the business
reason: _"hanno una cavolo di logica che in base all'ordine che fanno vogliono…"_.

## 🔑 He restated it in writing the same evening

To Fabrizio Mastracci, Slack `D0C2EN890P7` **17:23:27 CET**, unprompted, as a
warning before the training:

> _"tieni in considerazione che quando farai la mappatura edizione **se il
> prodotto esiste già in una edizione attiva in quelle date ti bloccherà**"_

🟢 Also established there, and worth keeping: **an _edizione_ campaign must always
be created and linked to a parent _evento_ campaign** (_"si devi sempre creare
edizione e collegare con una campagna padre evento"_).

## What it cost, and what it forced

Resolving it took most of a 56-minute call and required **changes to production
data**:

1. One active product was **removed from the live edition's mapping** and mapped
   to the test edition instead — _"lo lo tolgo dalla mappatura edizione e poi lo
   riaggiungo"_, _"sono le mappature che rompono le palle. Li devi cancellare,
   puoi rimettere. **È un casino.**"_
2. The test edition's order-date range had to be narrowed to start **25/26
   November**, to clear the two existing 2026 editions.
3. 🔴 **The removal has to be undone** →
   [OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md).

⚠ Aurel Mrruku noted the escape was luck, not design: _"Ovviamente sta cosa siamo
stati fortunati, altrimenti dovevamo rifare un altro"_ — only one of the four
products in the category was free enough to use.

⚠ **No product code, category value or price is recorded here.** Codes and a
category value were spoken on the call and Aurel Mrruku began to ask the prices
before stopping himself (_"Meglio che non facciamo"_); none are copied.

## 🔴 Why it is an item and not a footnote

🔑 **It is a direct, demonstrated cause of the adoption problem.** Elena Spini,
mid-failure:

> **"Perché non lo potevo fare da sola? Cioè, come potevo fare sta roba da
> sola?"**

The client has asked ROMI to build the campaign, the edition and the mapping on
their behalf (_"ci hanno chiesto di fare eh noi la campagna, l'edizione, la
mappatura"_) — see
[OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md).
A project manager with full production access and the technical lead on the line
needed 40 minutes to create one test edition. **Nothing in the training material
covers this**, and the 3-4 December sessions are where the client would have to
learn it ([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

## 🔴 What is owed

- **The rule read off the metadata**, not off three failed saves: which object
  enforces it, which date fields it compares, and whether it is per product or
  per product category. Neither error message was traced to its source.
- **A decision on whether the two error messages are adequate.** _"nessun prodotto
  attivo della categoria da mappare"_ does not name the blocking edition, so the
  user cannot act on it without querying the edition list by date.
- **A place in the training material**, before the client is expected to create
  an edition unaided.
- ⚠ **Whether the same rule will block the re-migration**, which loads orders
  against editions
  ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
  Nobody raised it.
