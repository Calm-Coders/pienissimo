---
id: OI-444
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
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
