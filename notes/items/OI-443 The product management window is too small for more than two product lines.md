---
id: OI-443
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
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
