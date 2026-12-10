---
id: OI-409
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Paganelli
org: both
raised: 2026-12-10
depends_on: [OI-407]
blocks: [OI-403]
severity: medium
updated: 2026-12-10
uncertain: nothing in this window shows the deletion was executed. Aurel Mrruku says on the call only that the permission arrived - "m'hanno anche scritto che posso cancellare gli account". The twenty companies are named in the mail with their VAT numbers and record counts; none of those values are copied here
source: Gmail thread 1a25f0b0e65c5ef6 2026-12-10 16:29:00Z
also_source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:38
---

# OI-409 - The client authorised deleting the twenty production test companies

**Pienissimo gave ROMI written permission on 10 December to delete the twenty test
companies in production together with their orders, referenti, opportunities and
locali. It is the first written cleanup authorisation this project has had, and it
has not been executed.**

## The authorisation

ROMI listed the twenty, with per-company counts of orders, referenti, opportunities
and locali, and asked:

> _"Sono tutte anagrafiche di test, create durante le prove. Non le abbiamo toccate.
> Possiamo cancellarle dalla produzione, insieme ai relativi ordini, referenti e
> locali di test?"_

Fabrizio Paganelli, in red, 16:29:00Z:

> **_"Ok, cancellate pure tutto per le aziende di test"_**

## What is in scope

**Twenty companies**, carrying in total **10 orders, 23 referenti, 25 opportunities
and 6 locali** by the counts in ROMI's own table. The heaviest single record holds
7 orders, 8 referenti and 18 opportunities. The set includes ROMI's own test
companies, duplicate-rule test fixtures, a WooCommerce UAT fixture and records named
for individual people on the project.

## 🟢 Why this matters

1. 🟢 **It supersedes the open question in
   [OI-403](OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)** -
   the 3 December production test records had no cleanup owner and no permission.
   There is now permission, in writing, for a wider set than that item covered.
2. ⚠ **It is not the same list.** OI-403 concerns six records created on 3 December;
   this authorisation is scoped to companies **present in Salesforce and absent from
   the export**. Whether the 3 December records all fall inside it is unverified.
3. 🔴 **It is time-boxed in practice.** Go-live is 14-15 December
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
   and the loaded orders start linking to invoices at 05:00 the next morning
   ([OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)).
   Test records left in place will be in the client's first real reports.

## 🔴 What is owed

- **The deletion itself**, with a record of what was removed.
- **A check that it reaches the 3 December records** (OI-403), and an inventory of
  anything it misses.
- ⚠ **Whether deleting opportunities and orders in production triggers the ticket,
  invoice or Mexal automations.** Nothing in the record says this was considered.
