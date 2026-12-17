---
id: OI-453
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini, Angelo Pastorelli
org: ROMI
raised: 2026-12-17
updated: 2026-12-17
depends_on: [OI-291]
severity: medium
uncertain: this is one sentence on an internal DM with no specification behind it. What "si e pianta anche quel flusso" means - a stuck DocuSign envelope, a Flow error, or a user who could not complete it - is not stated. Whether Angelo is Angelo Pastorelli, ROMI's legal representative, is inferred from being the only Angelo in this record and is not confirmed. Whether the client has asked for this, or whether it is ROMI's own workaround, is not stated
source: Slack D0B5QHS2T7H 2026-12-17 13:06:30 CET
---

# OI-453 - An edition change flow without DocuSign is wanted

**Moving a ticket between editions currently goes through DocuSign, somebody at the
client got stuck in it, and ROMI now wants a version of the flow that does not use
DocuSign at all.**

## The ask

Elena Spini to Aurel Mrruku, internal DM, **17 December 13:06:30 CET**, in the same
message that set the week's build priorities:

> _"per ora andiamo avanti con Scadenziario e Nota di credito se vuoi fare qualcosa di
> Pienissimo + **mi serve dare ad Angelo un idea di flusso per il cambio edizione senza
> Docusign** (perche **Daniela si e pianta anche quel flusso**)"_

## What it touches

🔑 **Edition changes are priced as Fase 2.** _"Spostamento tra edizioni (es. FMF 2026 →
2027), oggi a mano"_ is release **R2**, go-live 14 January 2027, in the current offer
deck, and the mapping fault behind it is
[OI-291](OI-291%20Changing%20an%20edizione%20date%20does%20not%20update%20its%20product%20mappings.md).
**A ROMI-side request for a DocuSign-free variant of it, this week, is Fase 2 work being
pulled forward informally** — the same pattern as the scadenziario and the credit notes.

⚠ **"Daniela" reads as Daniela Morgese**, Pienissimo direction, who was in the 1h30
meeting Elena Spini reported the same morning. 🔑 **If so, the person who got stuck is the
client's direction, not a tutor** — which is why it has an owner at ROMI within the hour
while twelve tutor requests wait for Monday.

## Why it is an item

1. **It is a design request with no specification**, raised internally and recorded
   nowhere the client can see.
2. 🔴 **It implies a defect nobody has written down** — something in the existing edition-
   change path does not complete. That defect has no item of its own because nothing
   describes it.
3. ⚠ **It would create a second path through a signed process**, which is a scope and a
   compliance question, not only a flow.

## What is owed

- **What actually happened** when the flow got stuck, from the person it happened to.
- **Whether DocuSign is required on an edition change** at all, which is a client
  decision and not ROMI's.
