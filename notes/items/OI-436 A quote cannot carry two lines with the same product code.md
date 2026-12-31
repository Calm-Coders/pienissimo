---
id: OI-436
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-31
depends_on: [OI-434]
severity: high
uncertain: where the one-line-per-code rule lives was not established by this sweep - it may be a Quote line Apex guard, a flow, or standard QuoteLineItem behaviour under a price book entry constraint. Whether removing it breaks the bundle component logic or the tranche rollups was not assessed. No product is named beyond the example "mastery"
source: Gmail 1a27f08f3343a2fb 2026-12-16 13:27:00Z
---

# OI-436 - A quote cannot carry two lines with the same product code

**The client wants to split a high-value product across payment tranches by repeating its
line on the quote, and the system refuses a second line with the same code. This is the
one request of the twelve that changes a rule rather than a layout.**

## The request

Fabrizio Paganelli, **16 December 13:27:00Z**, subject `Gestione Preventivi`:

> _"attualmente nello stesso preventivo **non e possibile inserire piu righe prodotto con
> lo stesso codice**. Avremmo necessita di modificare questa regola abilitando la
> possibilita di inserire piu righe con lo stesso codice prodotto. Questo ci darebbe la
> possibilita di **gestire al meglio le tranche di pagamento**, soprattutto per quei
> prodotti (es. mastery) ad alto importo"_

## 🔴 Why this one is different from the rest

1. **It asks for a constraint to be removed, not a field added.** Every other request of
   the day is a layout, a permission or a piece of text.
2. **The stated purpose is the tranche model**, which is the core of the order and
   payment design — the tranches drive the scadenziario, the invoice links and the ticket
   releases. A second line with the same code is a second tranche row for the same
   product.
3. 🔴 **Nobody established where the rule is.** This sweep did not open the org, and the
   repository was not searched for the guard. Until that is known, nobody can say whether
   this is a validation rule to delete or a design assumption the bundle and tranche code
   depends on.

## What is owed

- **Where the rule lives** and whether it is ROMI's or standard.
- **Whether the tranche requirement has another answer** — the tranche objects already
  exist, so repeating the product line may be the client's workaround rather than the
  need.
- **A classification**: this is the most likely of the twelve to be a change request
  rather than maintenance, and nothing has classified it.

## 🟢 2026-12-21 - approved, half a day, and it opens a hole in the bundle guard

Taken in [the 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
01:00:08-01:09:17, as **row 19**, priority **High**.

**The case, stated in full at 01:01:28** (labelled Elisa Migliano; ⚠ content and the
surrounding turns point to Fabrizio Paganelli):

> _"nel caso della vendita standard noi abbiamo un corso che e molto costoso … quantita
> 2, prezzo del listino 6009, totale netto €14.000 … i clienti non ce li danno tutti su
> un'unghia. Siccome noi nelle righe articolo gestiamo anche le tranche … posso inserire
> un biglietto a 7.000 che glielo faccio pagare il 28 di febbraio e un biglietto sempre
> 7.000 che glielo faccio pagare al 31 di marzo."_

**Where the rule came from** — answering the `uncertain:` above, from the person who built
it. Aurel Mrruku, 01:00:08: _"questa e una cosa voluta. L'avevamo anche discusso,
Fabrizio … quando noi all'inizio avevamo pensato ai prodotti plus che dovevano essere un
prodotto solo e poi si espandeva in cinque tranche … quindi tu non potevi usare due volte
lo stesso prodotto plus."_ It is a deliberate guard against duplicating a **Plus** product,
not an accident. ⚠ Where it is implemented is still not established.

**The side effect, and it was known before approval.** Aurel Mrruku, 01:02:55:
_"vendita standard per la nostra sfortuna include anche i bundle. Se io lo abilito, poi in
qualche modo devo escludere i bundle. Se lo lascio sia per i bundle i tutor devono essere
attenti a non selezionare due volte lo stesso bandle."_

🔑 **Fabrizio Paganelli did not know bundles were sellable on a Vendita Standard at all**
(01:06:00): _"io ero convintissimo che nella vendita standard i tutor non potessero
selezionare i bundle"_. Elena Spini corrected him — the WooCommerce opportunity type exists
only to let tutors send a payment link, _"ma non l'abbiamo limitato sulla vendita
standard"_.

**Decision:** ship it. Fabrizio Paganelli, 01:07:52: _"questa cosa qua facciamola perche per
il tutto e importante"_, then _"poi dopo vi faccio sapere se e il caso di sempre nell'ambito
della vendita standard e bloccare la possibilita di scegliere i bundle."_ Aurel Mrruku
accepted with _"si complica un po' la logica dietro, pero ok"_ and estimated **half a day**
(_"lo posso fare anche in meta giornata"_).

- 🔴 **The scope is every Vendita Standard quote**, not just Mastery — Aurel Mrruku:
  _"quindi tutte le offerte di vendita standard possono mettere … lo stesso prodotto"_.
- 🔴 **Duplicate-bundle protection is now owed by the tutors' attention**, not by the
  system, until Fabrizio Paganelli decides. No date was set for that decision.
- ⚠ Whether removing the guard breaks the bundle component logic or the tranche rollups
  still was not assessed by anyone.
- The sheet's 17/12 rewording as _"possibilita togliere filtro se serve, ma e da capire
  meglio"_, `TBD` — which this record flagged as a misstatement of the client's request —
  is gone: row 19 now reads the request correctly, with _"(Mastery)"_ added at Fabrizio
  Paganelli's request so the reason stays attached.

## 🟢🔑 2026-12-24 - built, and the rule turns out to have been a Map key collision

Commit **`5cca29a`** (Anita Aga, 24/12 17:05:52+01:00, _"Gestici prodotti UI fix and
allowing adding one product more than in one order line"_), in **[PR #141](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
— opened 16:59:32Z against `DevMain`, **still open**, 0 reviews, 0 comments. The sheet's
**row 19** moved to `In UAT` the same afternoon.

🔑 **The `uncertain:` above is answered, and it was none of the three guesses.** The
one-line-per-code rule was not a validation rule, not a flow and not standard
`QuoteLineItem` behaviour. `QuoteManageProductsController.addProducts` collected the
submitted rows into

> `Map<Id, ProductSelection> selectionByEntryId`

keyed on `PricebookEntryId` — so a second row carrying the same product **silently
overwrote the first and was gone before any line was inserted**. Three later loops then
iterated `entriesById.values()`, the catalogue map, rather than the request.

The diff replaces the map with a `Set<Id>` used only for the catalogue query and iterates
the submitted `products` list in all three places, with the comment _"The entry map is only
a catalogue lookup; it must not collapse separate payment lines."_

🟢 **The scope is exactly row 19's.** A repeat is permitted only when
`context.isStandardOpportunity`; anywhere else it now throws
`'Puoi ripetere lo stesso prodotto solo in una Vendita Standard.'` That is Aurel Mrruku's
_"tutte le offerte di vendita standard"_ of 21/12, no wider.

### What it does not settle

- 🔴 **The duplicate-bundle hole predicted in the call is open, as predicted.** The new
  guard turns on `isStandardOpportunity` alone, and a Vendita Standard includes bundles,
  so the same bundle can now be selected twice. Aurel Mrruku named this on 21/12
  (_"se io lo abilito, poi in qualche modo devo escludere i bundle"_) and Fabrizio
  Paganelli's decision on whether to block bundles there is still owed, with no date.
- 🔴 **Whether this breaks the bundle component logic or the tranche rollups is still not
  assessed by anyone** — the `uncertain:` clause that survives. Nothing in the diff or the
  pull request says it was tested against a real multi-tranche quote.
- ⚠ **No Apex test accompanies it.** The commit adds `quoteManageProducts.test.js` (+118),
  an **LWC jest** test of the component, not of the controller. The standing
  no-unprompted-Apex-tests instruction holds; this is recorded for
  [OI-64](OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md)'s brief, not acted on.
- ⚠ **`In UAT` is the sheet's word.** The code is on an unmerged branch; `DevMain` does not
  carry it and no org was opened.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so sheet row 19 is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
