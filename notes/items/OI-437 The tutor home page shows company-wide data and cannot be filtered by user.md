---
id: OI-437
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
depends_on: [OI-434, OI-432, OI-186]
severity: medium
uncertain: which components the home page carries was not established; the screenshot was not opened. Whether the reports behind them can be scoped with "My" filters without new report types or a sharing change was not assessed. Whether the client wants the tutor to see only their own data or merely to be able to switch view was not stated
source: Gmail 1a27f0e10f53dddc 2026-12-16 13:32:35Z
---

# OI-437 - The tutor home page shows company-wide data and cannot be filtered by user

**The same complaint as the blocked quote filters, one object up: the tutors land on a
home page showing the whole company and want it scoped to themselves.**

## The request

Fabrizio Paganelli, **16 December 13:32:35Z**, subject `Pagina Iniziale`, with a
screenshot:

> _"Nella pagina iniziale i tutor vedono **la situazione aziendale nel suo complesso**. In
> questo caso **e possibile filtrare i dati in base all'utente/tutor che accede**?"_

## 🔑 It is the third report against the same design

| | Reported | Object |
| --- | --- | --- |
| Every customer visible in the lists | 15/12 11:35Z | Accounts / quotes → [OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md) |
| Home page shows the whole company | 16/12 13:32Z | Reports and dashboards on the home page |

🔑 **The pattern is now unmistakable.** The tutors have org-wide visibility — which the
client accepted in writing on 15 December — and **no per-user view anywhere**. OI-432 is
the list symptom; this is the dashboard symptom; the cause is the sharing model that
[OI-186](OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)
records as never agreed.

🟢 The home-page reports and dashboards were themselves remediated and released in
November under
[OI-381](OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md),
so this is a scoping question against work that is known to be live, not a missing build.

## What is owed

- **Whether the request is "only their own" or "able to filter"** — these need different
  work, one a sharing change and one a report filter.
- **Which components are on the page**, which needs the org.
- **An answer to the client**, now part of
  [the 21 December batch](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).
