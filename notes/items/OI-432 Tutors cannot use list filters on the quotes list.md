---
id: OI-432
type: open-item
status: resolved
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-15
updated: 2026-12-17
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

---

## 🟢 16 December: fixed in source, and the hypothesis was right

Commit **`8b425b2`** (Anita Aga, 16/12 14:51:07+01:00, PR #137, merged 13:56:06Z) adds to
the **`Agente` permission set**:

```xml
<userPermissions>
    <enabled>true</enabled>
    <name>CreateCustomizeFilters</name>
</userPermissions>
```

🔑 **`CreateCustomizeFilters` is _"Create and Customize List Views"_** — exactly the
permission this note named as the leading hypothesis on 15 December, and exactly the
population it guessed. 🟢 **The pattern reading was correct**: it was the same Agente
grant as the Calendar refusal
([OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)),
and both were granted in the same commit.

🔑 **The scope was deliberately narrowed.**
[The 16 December request tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md),
row 1: _"Permission Set per profilo Agente per poter fare list view (solo per loro) **Only
Create and Customize List Views NOT Manage Public List Views**"_, owner Ana, **`Deployed`**.
🟢 So the tutors get private list views and **not** the right to alter the shared ones —
a considered decision, not a blanket grant.

## 🔴 What is still open

1. 🔴 **The client was never answered.** Fabrizio Paganelli asked on 15/12 11:35:58Z and
   again, in substance, on 16/12 13:32:35Z about the home page
   ([OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)).
   **No reply was sent on either day.** Elena Spini forwarded the thread to Anita Aga at
   16/12 10:31:11Z marked _"FYI >> ID 1"_ — so it was routed internally and closed
   internally, with nothing going back to the person who raised it.
2. ⚠ **`Deployed` is unverified** against the org by this read-only sweep.
3. 🟢 **The accepted visibility finding stands unchanged** — _"questo non sarebbe un
   problema"_ remains the only written client statement about what the tutors should see,
   and [OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)
   now shows the same design producing a second complaint one day later.

⏱ **Twenty-six hours from report to a fix in source.**

## 🟢 2026-12-17 - in production and announced, with the scope stated to the client

**Resolved.** Elena Spini's `[ROMI-PIENISSIMO] - Modifiche disponibili in produzione`
mail of **17 December 15:35:32Z** leads with it:

> _"**List view per gli Agenti**: tramite un Permission Set dedicato al profilo Agente,
> ora possono **creare e personalizzare le proprie list view**. **Non possono invece
> gestire le list view pubbliche.**"_

🟢🔑 **The deliberate narrowing is now stated to the client**, not only in ROMI's internal
tracker — private list views yes, public ones no. ⏱ **Two days and four hours** from the
report to the announcement.

🔴 **But the tutor's second point is unanswered.** The same morning a named tutor reported
through administration that the `Account Personali` list view _"non c'e nulla di filtrato
… e vuoto"_. Elena Spini's reply at 15:40:06Z answers the filter question and does not
mention the empty list →
[OI-451](OI-451%20The%20Account%20Personali%20list%20view%20returns%20nothing%20for%20the%20tutors.md).

⚠ Production state still unverified by this sweep.
