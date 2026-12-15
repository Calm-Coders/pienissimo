---
id: OI-428
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Gianpaolo Motta
org: ROMI
raised: 2026-12-14
updated: 2026-12-15
depends_on: [OI-417]
blocks: [OI-417, OI-427, OI-423, OI-421, OI-404]
severity: high
uncertain: a return was stated by the person himself on 15 December - operational from the evening of 16 December - but it is a statement of intent, not a confirmed return, and it was given on an internal DM rather than to the project. It does not say whether the 15-18 December leave he had already announced still stands or has been overtaken. Who covers the work until then is still not recorded anywhere. The reason for the absence is personal and is deliberately not recorded here
source: Slack D0B5QHS2T7H 2026-12-14 09:12:12 CET
also_source: meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md 00:45; Gmail 1a265fc8150fa063 (the 11:00 meeting he declined); Slack D0B5QHS2T7H 2026-12-15 20:10:16 CET (the stated return)
---

# OI-428 - The technical lead is unavailable from go-live day

**The platform opened to the tutors on 14 December and the one person who built the
migration was unavailable from that morning, unplanned and with no stated return. He
had already said he would be in on Monday only; Monday is now gone too.**

## What is recorded

Aurel Mrruku to Elena Spini on the internal DM, **14 December 09:12:12 CET**, in reply
to her asking why he had declined the 11:00 meeting:

> _"ciao, **oggi non ci sono, ho avuto un imprevisto**"_

🔒 **The reason is personal and is not recorded in this repository.** What the project
needs from it is the availability, and that is all this note carries.

Elena Spini, 09:14:19: _"ok allora **buona fortuna**"_. He answered, 09:13:36:
_"io nada , **gli altri sono il problema** :)"_.

She stated it to the client herself at the 11:00 session, **00:45**, when Rebecca Marmo
asked who to call:

> _"chiama me perché **Aurel purtroppo** … **è attualmente** … quindi chiama pure me.
> Metto la suoneria."_

🟢 **So the client has a contact and knows it is Elena Spini.** That is the one piece of
cover that exists.

## 🔴 Why this is the compounding item

The 11 December record already carried this as a risk — _"io settimana prossima ci
soono solo lunedi"_, his leave starting 15 December, and
[OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)
asking for a named owner for the tutors from Tuesday. **The Monday that was supposed to
be the handover day did not happen.** What was owed on that day and is now unowned:

| Owed | Where |
| --- | --- |
| 🔴 Answer the client's calendar permission error, raised 16:01Z | [OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md) |
| 🔴 Triage the consent flow failure, which recurred today ten times | [OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md) |
| 🔴 Diagnose why the `Diretta` form test created nothing | [OI-421](OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md) |
| 🔴 Tell the client the VAT guard no longer exists | [OI-419](OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md) |
| 🔴 Back-port `Residenza_Fiscale.SM`, due 1 January | [OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md) |
| 🔴 Review PR #136, which holds half of what closes Fase 1 | [OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md) |

🔴 **The alerting surface is also his inbox.** Every production notification in this
record — the consent failures, the flow errors, the CMS publications — goes to
`a.mrruku@romicompany.com` and nowhere else
([OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)).
**Ten consent failures arrived there today and nothing in the record shows anyone saw
them.**

## What is owed

- **A named technical owner for the week**, not a contact for calls. Elena Spini is
  covering presence; nothing in the record covers capability.
- **A second recipient on the production notifications**, which was already owed on
  11 December and is now the difference between a failure being seen and not.
- **A return date, or a decision to resource around its absence** —
  [Gianpaolo Motta](../people/Gianpaolo%20Motta%20-%20ROMI%20staffing%20authority.md)
  is the staffing authority in this record.

---

## 🟡 15 December: a return is stated, for the evening of the 16th

Aurel Mrruku on the same internal DM, **15 December 20:10:16 CET**:

> _"ciao, **da domani sera sono operativo**"_

🟡 **So there is a return date at last: the evening of 16 December.** 🔒 The reason for
the absence is personal, was discussed on the same DM, and is **not** recorded here.

⚠ **It is a statement of intent on an internal DM, not a confirmed return**, and it was
not communicated to the project or to the client. ⚠ **It also does not say what became
of the 15-18 December leave he had already announced** on 2 December — whether this
supersedes it, or whether he returns on the 16th and then goes on the planned leave, is
**not stated in any source**.

🔴 **A second full working day passed with the work unowned.** What accumulated on
15 December alone, against the table above:

| Arrived 15 December | Where |
| --- | --- |
| 🟢 The calendar error was answered — by Elena Spini, naming the Agente profile | [OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md) |
| 🔴 A second permission refusal, **unanswered after ten hours** | [OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md) |
| 🔴 Three contract defects accepted with no date and no named owner | [OI-431](OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md) |
| 🔴 A **third** day of consent-flow failures, still unread | [OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md) |

🔴 **The second recipient on the production notifications was still not added**, so the
third day of consent failures landed in the same unattended inbox as the first two.
**It has now been owed for four days.**
