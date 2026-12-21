---
id: OI-437
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-21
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

## 2026-12-21 - agreed in principle, priority Low

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
01:22:50-01:23:57, **row 15**, note _"Aggiungere filtro x utente"_.

Elena Spini put the mechanism on the table: ROMI would **duplicate the dashboards with a
user filter**, so _"se metti il filtro utente tutor Elena, allora Elena vede tutte le il
cruscotto aggiornato per Elena"_, with management keeping the unfiltered set. Fabrizio
Paganelli confirmed the need in the terms this note already carried — _"il tutor non
gliene frega niente … al tutor e importante guardare le sue di vendite"_ — and set the
priority: _"questa qui magari segnatelo come priorita bassa"_.

- ⚠ **It is conditional on the dashboards being wanted at all.** Elena Spini framed it as
  _"se iniziamo a capire se queste dashboard per voi hanno senso, vi potremmo replicare le
  dashboard con un filtro utente"_. The home page is ROMI's own proposal
  (_"la pagina iniziale l'abbiamo proposta noi"_), and the client has never said the
  dashboards are the right ones — which is the gap
  [OI-377](OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)
  records.
- ⚠ **Duplicating dashboards per user filter is a maintenance decision nobody costed.** No
  count of dashboards, no estimate and no date was given.
- 🔴 A shared departmental login would defeat it —
  [OI-461](OI-461%20The%20Performance%20Plus%20user%20exists%20in%20production%20and%20was%20never%20used.md).
  Not raised in the room.
