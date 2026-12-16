---
id: OI-441
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
depends_on: [OI-434]
severity: medium
uncertain: the client states the need only as "le stesse logiche di Vendita Standard" and explicitly has not yet explained the underlying requirement - "cerchiamo di spiegare l'esigenza". Why a record type rather than a field or a picklist value is not argued. The screenshot was not opened
source: Gmail 1a27f27050c4aefa 2026-12-16 13:59:51Z
---

# OI-441 - A Vendita Standard Da Cliente Opportunity record type was requested

**The client asks for one more Opportunity record type, a duplicate of Vendita Standard
under a different name, and says outright that the reason will be explained on the call.**

## The request

Fabrizio Paganelli, **16 December 13:59:51Z**, subject `Tipo Record - Opportunita`, with a
screenshot:

> _"Nei Tipo Record Opportunita e possibile inserire una nuova voce aggiuntiva chiamata
> **"Vendita Standard - Da Cliente"** con **le stesse logiche di Vendita Standard**. Anche
> in questo caso, **ci aggiorniamo in call**. Cerchiamo di spiegare l'esigenza e magari
> **avete gia una soluzione alternativa, senza fare modifiche particolari**."_

## 🟢 The client asked the right question

🟢 _"magari avete gia una soluzione alternativa, senza fare modifiche particolari"_ — the
client is explicitly inviting ROMI to propose something cheaper than a record type. A new
Opportunity record type pulls layouts, picklist value sets, profile and permission-set
grants and anything keyed on `RecordType.DeveloperName` behind it, so the cheaper answer
probably exists.

🔴 **The requirement itself is not stated.** _"Da Cliente"_ suggests an origin — a sale
initiated by the customer rather than by a tutor — which a field or a `Origine` picklist
value would carry. **Nothing should be built until the call.**

## What is owed

- **The underlying need**, which the client has offered to explain on
  [the 21 December call](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).
- **A counter-proposal** — the cheaper mechanism, if one fits.
