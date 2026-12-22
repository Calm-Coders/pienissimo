---
id: OI-466
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku
org: both
raised: 2026-12-22
updated: 2026-12-22
depends_on: []
blocks: []
severity: low
uncertain: which object and which list view the kanban belongs to is not stated in the mail - the screenshot would say and was not opened. "Chiusa/Persa" is the Opportunity closed-lost wording, so Opportunity is the obvious reading and is not confirmed. Whether this is standard kanban behaviour or a configuration gap was not checked in the org
source: Gmail 1a29e33cb720bb92 2026-12-22 14:42:02Z
---

# OI-466 - The kanban view does not show the Chiusa and Persa stages

**The client cannot see closed-lost records in the kanban view and asked whether that is
intended. It is a one-line question from the product owner and it was not answered the
same day.**

## The request

Fabrizio Paganelli to Elena Spini and Aurel Mrruku, copying the administration mailbox,
**22 December 14:42:02Z**, subject `Visibilita Stato in visualizzazione kanban`:

> _"in questa visualizzazione non si vede lo stato Chiusa/Persa. E' corretto o dobbiamo
> fare qualcosa per vedere anche le chiuse/perse?"_

One `image001.png` is attached. 🔒 **Not opened**; its existence is recorded and nothing
from it is.

## What this is, and is not

- ⚠ **The object is not named.** `Chiusa/Persa` is the Italian Opportunity closed-lost
  wording, so the Opportunity kanban is the obvious reading — **not confirmed**, and the
  attached screenshot would settle it.
- 🟢 **It may be nothing.** Salesforce kanban columns follow the list view's filter and the
  picklist values exposed to it; closed stages are routinely filtered out of a working
  pipeline board by design. The question is a genuine question, not yet a defect.
- 🔴 **It was not answered on the day.** Elena Spini wrote to the client twice that
  afternoon — [OI-463](OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)
  at 17:18:44Z — and this thread has no reply in it.
- 🔑 **It is the second request this week that arrives outside the triage sheet.** The
  21 December call priced twenty rows; this one, like
  [OI-458](OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md),
  is not on it. Elena Spini's own red flag in the 21/12 weekly status was _"Richieste che
  continuano ad arrivare"_, and this is one of them, the next day.

## What is owed

- **An answer**, which is probably one sentence.
- ⚠ **A decision on where requests like this are recorded** now that the sheet has been
  priced and closed — otherwise the triage exercise of 21 December is already behind.

## Related

- [OI-434 The twelve tutor requests were deferred to a 21 December call](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)
- [The New Requests tracker of 16 December](../The%20New%20Requests%20tracker%20of%2016%20December.md)
