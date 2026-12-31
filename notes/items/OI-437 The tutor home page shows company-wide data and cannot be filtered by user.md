---
id: OI-437
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-31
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

## 🟡🔑 2026-12-24 - built as a dashboard filter, which is a view control and not a sharing control

Commit **`a94b9f9`** (Anita Aga, 24/12 11:59:09+01:00, _"Added filters (per user) for the
Dashboards in Home Page"_), in **PR #141** — opened 16:59:32Z against `DevMain`, **still
open**, 0 reviews, 0 comments. The sheet's **row 15** moved to `In UAT` the same afternoon.

**Five dashboards** gained a `dashboardFilters` block on the record owner, each component
wired to it through `dashboardFilterColumns` → `OWNER`:

- `Pienissimo_Dashboards/Lead_per_Stato`, `Pipeline_Opportunita`, `Valori_Ordini_per_Mese`
- `Pienissimo_Admin_Dashboards/Fatture_Incassi_e_Insoluti`, `Tranche_in_Scadenza`

with a new `Fatture_per_Agente` report type (+47) and seven reports adjusted to expose the
owner column.

🔑 **The `uncertain:` above is answered on one point and not the other.** Which components
the page carries is now known from source; **which of the two things the client wanted is
still unestablished**, and what was built answers the weaker reading. A dashboard filter is
**selected by the viewer**: the tutor still lands on company-wide figures and must pick
themselves from a dropdown. It does not restrict what they can see. Elena Spini's 21/12
mechanism was _"replicare le dashboard con un filtro utente"_ so that _"Elena vede il
cruscotto aggiornato per Elena"_ — that is a duplicated, pre-filtered dashboard, and this
is one shared dashboard with a filter on it. ⚠ **Whether the client accepts the weaker form
is unasked.**

### 🔴 The filter options are a hand-maintained list of names

Each block carries one `dashboardFilterOptions` entry per user, **eleven named individuals
hard-coded into the metadata**, `operator equals`. Consequences, none of them recorded
anywhere else:

- 🔴 **It goes stale on every staffing change.** A new tutor does not appear in the
  dropdown until someone edits five dashboards and redeploys.
- 🔴 **[Sabatino Rinaldi](../people/Sabatino%20Rinaldi%20-%20Pienissimo%20project%20lead.md)
  is on the list**, who [OI-455](OI-455%20Sabatino%20Rinaldi%20has%20resigned%20and%20the%20client%20marketing%20side%20has%20no%20owner.md)
  records as having resigned. The list was built from the org as it is, not as it will be.
- ⚠ The names are client and ROMI staff. 🔒 They are **not** reproduced here; they are in
  the metadata of the five files above.

⚠ **It remains conditional on the dashboards being wanted at all** — the gap
[OI-377](OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)
records. The client has still never said these are the right dashboards, and ROMI has now
filtered them twice over without being asked whether to keep them.
⚠ **`In UAT` is the sheet's word**; the metadata is on an unmerged branch and no org was
opened.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so sheet row 15 is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
