---
id: OI-399
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku
org: ROMI
raised: 2026-12-04
updated: 2026-12-10
depends_on: [OI-398]
superseded_in_part_by: OI-412
blocks: [OI-378]
severity: high
uncertain: both interviews were started by the Tech Romi user, so these are most probably ROMI's own test submissions rather than public traffic - but nothing states that, and the flows are active, so the same failure reaches a real visitor whose address already exists. Which duplicate rule or matching rule fires, and on which object, is not named in the notification
source: Gmail thread 1a24055c23c471ef 2026-12-04 09:14:51Z
also_source: Gmail thread 1a2405975355ff6d 2026-12-04 09:18:53Z
---

# OI-399 - The public lead forms fail in production with DUPLICATES_DETECTED

**Both of the public forms published on 3 and 4 December cannot create a Lead. Both
failed in Pienissimo Production within minutes of being published, at the same
element, with the same error — a duplicate rule the flows have no path around.**

## The two failures

| | Signup Form Training Flow | Form Richiesta Informazioni Pienissimo Flow |
| --- | --- | --- |
| **API name** | `flow_uzJo0wk2RiS2ea8t` | `flow_T6LHzzGjBSjyWTWL` |
| **Flow id** | `301SW00000itsEY` | `301SW00000iripe` |
| **Failed at (UTC)** | **04/12 09:14:51** | **04/12 09:18:53** |
| **Type** | Flusso basato sul pubblico | Flusso basato sul pubblico |
| **Version / state** | 1 · **Attivo** | 1 · **Attivo** |
| **Org** | **Pienissimo srl (00Dbl000005BSMH)** | **Pienissimo srl (00Dbl000005BSMH)** |
| **Element** | `Create_Lead` (FlowRecordCreate) | `Create_Lead` (FlowRecordCreate) |
| **Duration** | 3 seconds | 2 seconds |
| **Started by** | Tech Romi (`005SW00000PV5Ja`) | Tech Romi (`005SW00000PV5Ja`) |

The error is identical in both:

> _"This error occurred when the flow tried to create one or more records:
> **DUPLICATES_DETECTED: You're creating a duplicate record. We recommend you use an
> existing record instead.**"_

Both notifications also record `$Record = null` and flow API version 68.

## What it means

🔴 **A duplicate or matching rule on Lead is blocking creation, and neither flow
handles it.** A public form that posts a name and an email will hit this whenever
the address already exists as a Lead — which, on a client whose contact data is
known to be poor (_"sui contatti ne abbiamo una valanga di contatti che non sono
corretti"_, recorded in
[OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
is the normal case rather than the edge case.

🔴 **The failure is silent to the submitter as far as the record shows.** Nothing
in either notification describes a fault path, a screen message or a fallback;
the interview simply ends with _"Creazione del record non riuscita"_.

⚠ **These are almost certainly ROMI's own tests.** Both interviews were started by
**Tech Romi**, three minutes after the _Signup Form Pienissimo_ landing page was
published (09:11:44Z) and about an hour after _Landing Richiesta Informazioni_ was
republished (08:19:26Z). That is the shape of someone testing their own form. ⚠ **It
does not make the defect theoretical** — the flows are **active** in production and
the next submitter gets the same result.

## Why it is gating for the training

🔴 **`Signup Form Training Flow` is, by its name, the signup path for the training**
that [OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)
tracks. If the training is to be delivered through a signup page, the page cannot
currently register anyone whose address is already in the org.

## 🔴 What is owed

- **The duplicate rule identified** — which rule, on which object, with which
  matching rule — and a decision: suppress it for these flows, or branch to an
  update of the existing record.
- **A fault path on `Create_Lead`** in both flows, so a submitter sees something.
- **Whether any real submission has failed**, as opposed to the two Tech Romi tests.
- **Whether the consent field is on these forms**
  ([OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)).
- ⚠ **Org verification.** This note is built from two notification mails only; the
  flows, the rule and the pages have **not** been inspected.

## 🔴 2026-12-07 - no fix, and the forms were taught as working

**Three days on, nothing records a fix.** No commit touches a flow (the repository
holds no Flow metadata at all —
[OI-402](OI-402%20The%20ticket%20flow%20email%20sender%20was%20changed%20in%20production%20with%20no%20source%20copy.md)),
no further error notification arrived, and neither ROMI's weekly status nor the
client-facing recap mentions the failure.

⚠ **No new error notice is not evidence of a fix.** It is equally consistent with
nobody having submitted either form since 4 December, which is the more likely
reading given there is no public traffic to them.

🔴 **The client was trained on this mechanism as if it worked.** Fabrizio
Mastracci's recap of Modulo 2, **4 December**: _"creazione di **form collegati al
Lead**, **landing page**, **email di conferma automatica tramite flow**,
consultazione dei lead e report"_ — the client's marketing team was taught to build
exactly the pattern that is currently failing at `Create_Lead`, and told to add a
hidden origin field to future forms
([OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)).
**So the defect now propagates by instruction.**

🔴 Both flows remain `Attivo` in production as far as any reachable source says, and
nothing has been verified in the org — this session is read-only on it.

## 🟡 2026-12-09 - the question behind the failure was finally asked, and not answered

**Nineteen days after the first `DUPLICATES_DETECTED`, somebody inside ROMI asked how
the matching is supposed to behave.** Elena Spini, ROMI DM, 9 December 18:59:22 CET:

> _"se arriva un lead (da form che faranno loro) che è in realtà un **contatto di
> un'azienda già esistente**, com'è la **logica del controllo**?"_

🔑 **That is this item's root cause, stated as a design question rather than an error
report** — and it comes from the person writing the client's instructions, about the
forms _"che faranno loro"_, i.e. forms the client will build after the Modulo 2
training taught them the pattern.

🔴 **It was not answered.** Aurel Mrruku: _"non ho capito un tubo"_ · _"cosa centra il
lead con il contatto?"_ · and then _"**faccio un check domani** e te lo dico"_ at
19:01:14 CET, the last message of the day. ⚠ So the duplicate rule is still unnamed
after a nineteenth day, and the answer is promised for 10 December — the day of the
data load and of the marketing deploy.

🔴 **Meanwhile another public form was published to production inside this window.**
Salesforce CMS notified at **9 December 18:51:35Z**: _Your Form "**Copia di
Pienissimo Pro - Form Home**" was published_ — a **copy** of the home form, published
**eight minutes before** the dedup question was asked and while the two existing lead
flows are still failing. 🔴 **So the broken pattern has been duplicated, not fixed**
→ [OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md).
⚠ The notification names neither org nor author.

🟡 **Still no further error notices** in this window, and neither the 9 December call
nor any mail mentions the failure. ⚠ Silence remains consistent with nobody
submitting the forms, **not** with a fix.

## 2026-12-10 - 🔑 the cause was found, and it is not what this item says

A **third** failure notice arrived at **14:51:57Z**, and it names a different
mechanism: flow `Richiesta Info Diretta 15/12/2026 Flow` failed at `Create_Lead` with

> `FIELD_CUSTOM_VALIDATION_EXCEPTION: Esiste gia un Lead aperto con la stessa Partita
> IVA oppure con la stessa email e lo stesso telefono.`

🔑 **That string is in this repository**, in `LeadConversionTriggerHandler`. The
blocker on that submission is **ROMI's own Apex guard against open duplicate Leads**,
not a Salesforce duplicate rule and nothing to do with Contacts →
[OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md),
which carries the correction and the verification.

⚠ **This does not retract the 4 December notices.** Those reported
`DUPLICATES_DETECTED`, which is a duplicate rule; today's is a custom validation
exception. **Both failure modes are plausibly live**, and the diagnosis Aurel Mrruku
gave in writing at **15:36:43 CET** — _"se esiste già un contatto e da un form arriva
un lead con la stessa mail, il lead non viene creato. Il flow si blocca con
`DUPLICATES_DETECTED`"_ — describes only one of them, ninety minutes after the other
one fired.

🔴 **The promised 10 December check happened and produced the wrong answer.** _"La
validation rule e standard, non abbiamo creato noi nada"_ (15:53:34 CET) is
contradicted by source. 🔴 **A fourth form now exists** — this one date-named for
15/12/2026 — and the remedy agreed hours later lowers only the standard rules
([OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md),
[OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)).
