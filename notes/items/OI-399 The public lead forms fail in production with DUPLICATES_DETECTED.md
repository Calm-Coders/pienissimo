---
id: OI-399
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku
org: ROMI
raised: 2026-12-04
updated: 2026-12-04
depends_on: [OI-398]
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
