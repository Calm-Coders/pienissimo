---
id: OI-432
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-15
updated: 2026-12-15
depends_on: [OI-417, OI-186, OI-356]
blocks: [OI-417]
severity: medium
uncertain: what "i filtri sono bloccati" means technically was not established - it may be the list-view filter panel disabled by the profile, list views owned by another user and not editable, or the Agente profile lacking "Create and Customize List Views". No screenshot was attached and no org inspection was made by this sweep. Which object the list belongs to is given only as "Preventivi" in the subject and "clienti" in the body, which are not the same object
source: Gmail 1a2797cf5a4544e1 2026-12-15 11:35:58Z
---

# OI-432 - Tutors cannot use list filters on the quotes list

**The tutors can see every customer in the org, which the client says is fine. What they
cannot do is filter the list to find their own, because the filters are blocked. The
report is ten hours old and unanswered.**

## The report

Fabrizio Paganelli to Elena Spini and Aurel Mrruku, **15 December 11:35:58Z**, subject
`Filtri in Preventivi`, copying `amministrazione@pienissimo.com`:

> _"ci segnalano i tutor che **vedono tutti i clienti** (anche quelli che non sono
> clienti loro) e **questo non sarebbe un problema**. Per facilitare la visualizzazione
> potrebbero utilizzare dei filtri ma ci segnalano che **i filtri sono bloccati**.
> Potete Verificare?"_

## 🔑 Two findings, and the smaller one is the important one

1. 🟢🔑 **The client has accepted the wide record visibility, in writing.** _"questo non
   sarebbe un problema"_ is the first statement in this record of what the client
   expects the tutors to see. The sharing model was never agreed —
   [OI-186](OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)
   records that the user list and profiles were never settled with the client — and this
   mail closes one half of that gap by consent rather than by design. ⚠ **It is one
   sentence in a mail about something else, not a ruling**, and it says nothing about
   edit or delete, only about seeing.
2. 🔴 **The usability remedy they reached for is blocked.** With org-wide visibility and
   no filters, a tutor has no way to narrow a list to their own customers. **The
   workaround for the design is unavailable, which turns an accepted behaviour into a
   daily obstruction.**

## 🔴 It is the second permission refusal of the go-live week

| | Reported | Diagnosis |
| --- | --- | --- |
| Calendar event create | 14/12 16:01Z | 🟢 **Answered 15/12** — the **Agente profile**, common to all users → [OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md) |
| Quote list filters | 15/12 11:35Z | 🔴 **Unanswered after ten hours** |

⚠ **The two are plausibly the same profile** — the tutors are the Agente users, and
_"Create and Customize List Views"_ is a profile permission like the Event create
right. **This is a hypothesis from the pattern, not a verified diagnosis**; nothing in
this sweep read the profile.

🔴 **Nobody answered.** The pattern of
[OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md) holds:
Elena Spini replied to the other two client mails of the day within ninety minutes and
to this one not at all, because this one needs the org.

## What is owed

- **What exactly is blocked** — the filter panel, list-view creation, or the saved views
  themselves — and **on which object**, since the subject says `Preventivi` and the body
  says `clienti`.
- **Whether it is the Agente profile**, which would make it the second finding of the
  week against that profile.
- **An answer to the client**, who has now asked twice in two days and been answered
  once.
