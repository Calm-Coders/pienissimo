---
id: OI-436
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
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
