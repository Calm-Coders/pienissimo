---
id: OI-443
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-31
depends_on: [OI-434]
severity: medium
uncertain: which component is meant was not established - the two screenshots were not opened, and "schermata di gestione prodotti" could be the quote line editor, a custom LWC modal or the standard add-products flow. Whether the size is set in a quick action, a modal class or the component's own markup is unknown
source: Gmail 1a27f4ed784913a4 2026-12-16 14:43:20Z
---

# OI-443 - The product management window is too small for more than two product lines

**Observed with a named person sitting beside the tutors: the product screen is fixed at a
size that hides everything past the second product line.**

## The report

Fabrizio Paganelli, **16 December 14:43:20Z**, subject `Finestre Gestione Prodotti`, with
two screenshots:

> _"E' possibile in qualche modo sistemare la schermata di gestione prodotti? **Stando di
> fianco ai tutor**, vedo che in qualche caso e disagevole in quanto non e sempre tutto ben
> visibile, come nel caso di **modifica di prodotti gia inseriti**. **La schermata e
> limitata a questa dimensione, e se ci sono piu di 1 o 2 codici prodotto sembra che sia
> tutto nascosto**. Anche in questa schermata, **una riga articolo occupa molto spazio** a
> discapito della visualizzazione del contenuto completo delle righe prodotto"_

## 🔑 Two distinct complaints

1. **The window does not grow** — beyond one or two product codes the rest is hidden.
2. **Each article row is too tall**, so even within the window less fits than should.

🔑 **This is the first usability report in this record taken from direct observation**
rather than relayed from a ticket — _"stando di fianco ai tutor"_. It is also the request
most likely to be cheap: a modal size and a row density, if the component is ROMI's.

⚠ **Whether it is ROMI's component is the open question.** If it is the standard quote
line editor there may be nothing to change; if it is one of the project's own LWCs, it is
markup.

## What is owed

- **Which screen**, from the screenshots.
- **Whether the component is ours**, which decides whether this is a fix or a refusal.

## 2026-12-21 - priority Low, called cosmetic by the client who raised it

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
00:49:45-01:00:08, **row 10**. The longest argument in the call over the smallest change,
and the client closed it himself.

**What is wanted:** the add-products window at full width with the lines laid out
_"come se fosse un foglio di Excel … codice articolo, quantita, prezzo di listino, sconto
netto, tutto su una riga"_, the search box moved underneath, the window made taller, and
the description field — which eats the middle of the screen — shrunk. Raised from direct
observation: _"sono andato di la, mi sono messo di fianco ai tutor e vedevo che avevano
difficolta in alcuni casi"_ (⚠ labelled Elisa Migliano; Aurel Mrruku answers _"Pardon
**Fabrizio**"_ in the same exchange, so this is Fabrizio Paganelli).

**Aurel Mrruku's two objections, neither disputed:**

1. _"Il problema e anche se tu lo dividi in due, al massimo vedrai quattro o cinque
   righe … anche se tu metti sulla stessa riga, al massimo guadagni una riga, non
   quattro."_ A single-line layout buys almost nothing.
2. 🔑 **The current layout is one the client already approved.** _"Ma era gia cosi? …
   Prima era cosi. Ne abbiamo parlato."_ Elena Spini put it to them directly:
   _"Aurel vi sta dicendo era gia cosi, gliel'avete fatto modificare."_ The answer was
   _"a sto punto rimettiamolo cosi"_ — revert to the layout they asked to have changed.

**Decision:** priority **Low**, and the client said why (01:00:08):

> _"anche questa e una cosa estetica, quindi assegniamogli la priorita bassa"_
>
> _"non ho voglia di dibattere su questa cosa … mi sembra che stiamo soltanto perdendo
> tempo … i tutor adesso comunque ci stanno lavorando. se vediamo che hanno dei problemi
> particolari vi chiederemo il vostro intervento."_

What ROMI will actually do, agreed at **Low**: make the window taller (about 20% is
available below; the X button blocks the top) and shrink the buttons. Elena Spini recorded
it as _"in generale migliorare lo UI"_.

- ⚠ **A second, related complaint was raised and not resolved**: the **edit** screen of an
  existing quote or order hides the lines when there are more than one or two codes —
  _"ho fatto un preventivo, devo fare la modifica, la schermata e limitata a questa
  dimensione. Se ci sono piu di un o due codici sembra tutto che sia tutto nascosto"_, with
  the reason it matters (_"spesso i tutor … inseriscono gli ordini, si rendono conto che
  hanno sbagliato, vanno in modifica"_). Elena Spini answered only _"capiamo anche su
  questo cosa riusciamo a fare"_. It carries **no row, no priority and no owner**.

## 🟢 2026-12-24 - the modal was rebuilt, at Low priority, on Christmas Eve

Commit **`5cca29a`** (Anita Aga, 24/12 17:05:52+01:00), in **PR #141** — opened 16:59:32Z
against `DevMain`, **still open**, 0 reviews, 0 comments. The sheet's **row 10** moved to
`In UAT` the same afternoon. It shares its commit with
[OI-436](OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md),
which is why a `Low` travelled with a `High`.

🔑 **The `uncertain:` above is answered: the component is ROMI's.** It is the
`quoteManageProducts` LWC, so this was markup and CSS, not a refusal.

What changed: `quoteManageProducts.css` **+137/-27**, `.html` +47/-13, `.js` +39/-14 and
`staticresources/QuoteManageProductsModal.css` +9 — the modal's own sizing, the layout of
the product rows and the surrounding chrome. 🟢 That matches what was actually agreed at
Low on 21/12: make the window taller and shrink the buttons, _"in generale migliorare lo
UI"_.

- ⚠ **The second complaint still has no row.** The **edit** screen of an existing quote or
  order — _"ho fatto un preventivo, devo fare la modifica … se ci sono piu di un o due
  codici sembra tutto che sia tutto nascosto"_ — remains without a row, a priority or an
  owner, a fourth read of the sheet with nothing against it. Whether this commit happens to
  improve it is not stated anywhere.
- ⚠ **Nobody has measured the result against Aurel Mrruku's objection** that a single-line
  layout _"al massimo guadagni una riga, non quattro"_. No screenshot, no before-and-after,
  no client confirmation.
- ⚠ **`In UAT` is the sheet's word.** The component is on an unmerged branch and no org was
  opened.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so sheet row 10 is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
