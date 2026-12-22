---
id: person-barbara-giordani
type: person
status: active
org: Pienissimo
updated: 2026-12-22
uncertain: she signs as "Tutor" and nothing else about her role is recorded. Whether she is a Salesforce user, and whether she found the fault in Salesforce or in Mexal, is not stated - she wrote to a colleague, not to ROMI, and the mail reached this record only because it was forwarded on
source: Gmail 1a29ec36b3de8b6d 2026-12-22 (quoted message of 14:29 CET)
---

# Barbara Giordani - Pienissimo tutor

**Pienissimo tutor**, signing _"Barbara Giordani . Tutor"_ with the `@pienissimo.com`
domain. She appears in this record once, on 22 December 2026, as the person who found that
tickets were available on a partially paid invoice.

## Why she is here

She wrote to the Pienissimo administration mailbox at **22 December 14:29 CET**, copying
Fabrizio Paganelli, asking a colleague to check a customer's Mastery tickets:

> _"ricordati di verificare come mai i biglietti mastery del cliente in oggetto sono
> disponibili anche se la rata non e stata saldata totalmente ma solo parzialmente pagata."_

That is [OI-463](../items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md),
and it is a breach of the availability rule the client's own administration settled in
August ([OI-75](../items/OI-75%20Ticket%20availability%20rule.md)).

## What this tells us

- 🔑 **She is a tutor doing ordinary work who caught a production defect ROMI's own
  monitoring did not.** She was not testing, and she did not write to ROMI — the fault
  reached ROMI only because administration forwarded it on, two hours later.
- 🔑 **It is a second instance of the same pattern**: the people finding the live defects of
  this platform are its users, not its builders. The same holds for every request logged
  since 14 December.
- ⚠ **She is not in any user list this record holds**, which is the standing problem of
  [OI-356](../items/OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md).
  🔒 Her direct-dial and mobile numbers are in the mail signature and are not copied here.

## Related

- [OI-463 Tickets are available on a partially paid invoice in production](../items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)
- [Pienissimo users who surfaced at go-live](Pienissimo%20users%20who%20surfaced%20at%20go-live.md)
- [Elisa Migliano - Pienissimo administration](Elisa%20Migliano%20-%20Pienissimo%20administration.md)
