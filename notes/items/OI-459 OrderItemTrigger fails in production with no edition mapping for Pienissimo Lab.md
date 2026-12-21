---
id: OI-459
type: open-item
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-96, OI-121]
blocks: []
severity: high
uncertain: the user 005bl000000yFRi is not resolved to a person by this sweep and is a different id prefix from the 005SW user failing in OI-447. Whether the order was a real customer order or a test is not stated. Whether any ticket was generated for the order, and whether the order itself saved, is not established - the exception is thrown in an AfterInsert trigger, so the insert rolls back, but no source confirms what the user saw. No org inspection was made; requirements-check is read-only on the org
source: Gmail 1a298f01f44e373a 2026-12-21 14:10:02Z
---

# OI-459 - OrderItemTrigger fails in production with no edition mapping for Pienissimo Lab

**A production order line for `PIENISSIMO LAB (2GG-2PAX)` could not be saved on 21
December because the edition mapping table has no row for that product at the order date.
Ticket generation threw, and the trigger took the insert down with it.**

## The failure

`ApexApplication`, Pienissimo srl production (`00Dbl000005BSMH`), **21/12 14:10:02Z**,
user `005bl000000yFRi`:

> `OrderItemTrigger: execution of AfterInsert`
>
> `caused by: OrderTriggerHandler.TicketGenerationException: Nessuna mappatura edizione
> trovata per il prodotto PIENISSIMO LAB (2GG-2PAX) alla data ordine 2026-12-21.`
>
> `Class.OrderTriggerHandler.assignCampaigns: line 487`
> `Class.OrderTriggerHandler.createTicketsForOrderLines: line 264`
> `Class.OrderItemTriggerHandler.afterInsert: line 14`
> `Trigger.OrderItemTrigger: line 4`

The exception is raised deliberately by ROMI's own code - it is a guard, not a platform
error. The guard has no fallback: an order line for a product with no edition row cannot
be inserted at all.

## Why it matters

- 🔴 **This is the Academy funnel's own failure mode, in the week the funnel is live.**
  The funnel started 18/12 per the 21/12 weekly status, and the next Academy edition is
  **19 January**.
- 🔑 **The edition mapping table has been an unowned gap since August.**
  [OI-121](OI-121%20The%20edition%20mapping%20table%20has%20no%20rows%20and%20no%20owner.md)
  records that it has no rows and no owner;
  [OI-96](OI-96%20Edition%20mapping%20table%20on%20Salesforce.md) is the requirement. This
  is the first time the record carries a **named product and a dated production order**
  failing on it.
- ⚠ **A hard exception in an AfterInsert trigger is a design choice worth questioning.**
  A missing catalogue row stops the sale rather than creating the order and flagging the
  ticket for later. Nobody has written this down as a decision; recorded here as
  observed behaviour, not as an agreed design.
- **Nobody has been told.** No client mail, Slack message or commit between 14:10:02Z and
  this sweep mentions an order failing. The client was asked outright on 16/12 for an
  anomaly report ([OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md))
  and has had no answer for a **fifth** day; this is a second instance of the same class.
- `PIENISSIMO LAB` also appears, the same day, as the missing subcategory picklist value
  in [OI-458](OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md).
  ⚠ Whether the product was configured incompletely in one pass is **not** established.

## Related

- [OI-393 Edition mapping rejects a product already on an active edition in the same dates](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)
- [OI-394 The product removed from the live edition mapping must be restored](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)
- [OI-77 Mexal event product creates the Campaign](OI-77%20Mexal%20event%20product%20creates%20the%20Campaign.md)
