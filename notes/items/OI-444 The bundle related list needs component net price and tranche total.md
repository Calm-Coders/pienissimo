---
id: OI-444
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-23
depends_on: [OI-434]
severity: medium
uncertain: which related list is meant by "il Correlato dei Bundle" was not established and the screenshot was not opened - the bundle has both a Bundle Components surface and the quote-line relationship. Whether the net component price exists as a field or would have to be calculated is not known. "Da palco" is read as the stage-sale channel on the strength of the stage sale analysis, not stated in the mail
source: Gmail 1a27f7a5fd5245db 2026-12-16 15:30:53Z
---

# OI-444 - The bundle related list needs component net price and tranche total

**Found while the client was testing stage sales of bundles: the bundle related list shows
neither what each component is worth net nor what the tranche totals.**

## The request

Fabrizio Paganelli, **16 December 15:30:53Z**, subject `Configurazione Bundle`, with a
screenshot:

> _"stiamo facendo un **test per la vendita dei bundle (da palco)**. nel **Correlato dei
> Bundle** e possibile aggiungere:? **Prezzo netto dei componenti**; **Importo totale
> della tranche**"_

## 🔑 Why the context matters more than the request

🔑 **_"vendita dei bundle (da palco)"_ is the stage sale** — the channel described in
[the stage sale contract functional analysis](../The%20stage%20sale%20contract%20functional%20analysis.md) —
and this is **the first evidence in this record that the client is testing it in
production**. The bundle model itself is long-settled; see
[How bundleProductAssignment works](../How%20bundleProductAssignment%20works.md) and
[the Prodotti e Bundle workbook](../The%20Prodotti%20e%20Bundle%20workbook.md).

🔴 **Both figures asked for are money on a screen the tutor uses while selling.** Neither
is a new calculation in principle — the components carry prices and the tranches carry
amounts — but whether either exists as a field on the related object, or would have to be
rolled up, was not established. 🔒 **No price value appears in this record.**

## What is owed

- **Which related list**, from the screenshot.
- **Whether `prezzo netto` exists per component** or needs deriving from the bundle price
  allocation.
- **Whether the tranche total is already rolled up** anywhere.

## 🟢 2026-12-21 - split into a High half and a Low half, with the reason

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
00:26:52-00:34:44. The sheet now carries the two halves as **separate rows**, 7.1 and 7.2.

**Row 7.1 - component net total price - High.** Fabrizio Paganelli, 00:30:32:

> _"Io quando creo il bundle inserisco una riga articolo, gli metto quantita, prezzo di
> listino unitario, prezzo netto totale. Io qui vorrei vedere il prezzo netto totale di
> ogni singolo componente del bundle."_

Aurel Mrruku: _"Corretto, e fattibile"_ — **at line level the information already exists**,
it is price × quantity and needs no aggregation (00:29:22: _"perche ce l'hai gia
l'informazione e non e un'informazione aggregata su diverse righe"_).

**Row 7.2 - tranche net total - Low.** Fabrizio Paganelli wanted the total of each tranche
on the same screen, _"cosi una volta che io ho creato tutta l'infrastruttura … vedo in modo
diretto che cosa ho creato"_. Aurel Mrruku costed it, 00:31:49:

> _"si deve creare un campo a livello di tranche che verra forse chiamato prezzo netto
> della tranche … e ogni volta che si fa una modifica della tranche … deve fare aggiornare
> questo valore su questo campo. Con quello che abbiamo adesso non si puo fare perche ci
> serve un campo per aggregare il valore delle righe della tranche."_

Fabrizio Paganelli deferred it on that basis: _"per il momento se mi mettete gia il prezzo
netto dei componenti del bundle e gia sufficiente. Poi dopo con una priorita piu leggera"_.
Elena Spini wrote it with `list view` in the row text at Aurel Mrruku's request, so the
surface is recorded: the **tranche list view**, via a new aggregate field.

- **Who it is for:** Fabrizio Paganelli creates the bundles today — _"i bundle li creo solo
  io"_ — and wants the screen readable for whoever creates them next (_"domani lo crea
  l'Elisa, dopodomani magari assumiamo una nuova persona in amministrazione"_).
- ⚠ **Both are still unstarted.** No commit touches either as of this sweep.
- ⚠ The field name _"prezzo netto della tranche o prezzo tranche"_ is Aurel Mrruku
  thinking aloud, not a decision.

## 🟢 2026-12-23 - both halves were built and merged to DevMain

Anita Aga, commit **`0cd5015`**, 23/12 **17:06:00+01:00**: _"Bundle Component and Bundle
Tranche related list on Product"_, merged inside **PR #140** at **16:57:14Z**. The diff
answers both asks and names the fields this note could not:

| Ask | What landed |
| --- | --- |
| Component net price (p×q) on the bundle component list | `BundleComponent__c/fields/**Spread_Price__c**` modified (+1/-1) and `BundleComponentTriggerHandler.cls` **+75/-0** |
| Tranche row net total on the tranche list view | `Bundle_Tranch__c/fields/**Totale_Netto__c**` **added** (+12) |

with `Product_Record_Page1.flexipage`, the `Bundle Tranch Layout` and the
`Product2-Bundle Product Layout` changed so both appear on the product, and read access on
`Agente` and `Full_Permission`. Sheet rows **7.1** (High) and **7.2** (Low) both moved to
**`In UAT`**.

- 🟢 **The Low row shipped with the High one**, which is not what the 21/12 priorities
  implied would happen.
- 🔑 **The net component price is a computed value, not a stored one** — 75 lines of
  trigger handler, not a formula field. ⚠ **The calculation was not read** by this sweep,
  so whether p×q is net of discount, and of which discount, is still unestablished — the
  open question of this note from the start.
- ⚠ **Built, not verified.** No org inspection; `In UAT` is the sheet's claim.
- ⚠ **No review.** PR #140: **0 reviews, 0 comments, 86 seconds open.**

