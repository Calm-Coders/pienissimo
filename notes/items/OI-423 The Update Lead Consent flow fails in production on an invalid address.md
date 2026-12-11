---
id: OI-423
type: open-item
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-340, OI-414]
blocks: [OI-417]
severity: high
uncertain: the mail reports the interview start as 12/11/2026 12:26 PM while it was delivered at 20:27:05Z, so either the timestamp is in a different locale or format or the notification was delayed; the discrepancy is recorded and not resolved. Which record triggered it is not identifiable from the notification, and no org inspection was made by this sweep. Whether this is the first occurrence of this flow failing is unknown - only one notification was found
source: Gmail 1a266c9b986d9551 2026-12-11 20:27:05Z
---

# OI-423 - The Update Lead Consent flow fails in production on an invalid address

**Three hours after ROMI told the client the migration was finished and the tutors go
live on Monday, Pienissimo Prod sent a flow error. It is the consent leg of the lead
chain released the same afternoon, and nobody has seen it: it arrived after everyone
had gone.**

## The notification

Salesforce `FlowApplication` to `a.mrruku@romicompany.com`, **11 December
20:27:05Z**:

| | |
| --- | --- |
| Flow | `Update_Lead_Consent`, label _"Update Lead Consent"_ |
| Type | AutoLaunched, **version 6, Active** |
| Org | Pienissimo srl, `00Dbl000005BSMH` |
| Failing element | **`Opt_In`** (`FlowActionCall`) |
| Error | _"An action error occurred: **Creazione del consenso non riuscita per 1 record. Motivi: L'indirizzo non e valido. Aggiorna l'indirizzo e riprova.**"_ |
| Run as | **Tech Romi** (`005SW00000PV5Ja`) |
| Duration | 26 seconds |
| `$Record` | **null** |

⚠ **The reported start time is `12/11/2026, 12:26 PM`**, which does not reconcile
with a 20:27Z delivery. Recorded as stated; not resolved.

## What can be read off it, and what cannot

1. 🔑 **It is the consent creation step, not the lead creation step.** The element
   is `Opt_In` and the action builds a Consent record; the error is Salesforce's own
   _"L'indirizzo non e valido"_, which is the platform refusing a malformed contact
   point rather than a validation rule of ROMI's.
2. 🔑 **This is the marketing-consent leg that
   [OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)
   is about.** That item records that the website lead forms carry no consent field.
   A consent action failing on an address is consistent with a submission that
   reached the org without a usable one.
3. 🔴 **`$Record` is null and the run-as user is `Tech Romi`**, the integration
   identity — so this did not come from a user clicking in the UI. It is an
   autolaunched flow invoked with no record in context, which is itself worth
   explaining.
4. 🔴 **The address that failed is not in the notification and must not be put in
   this record** even if it were. What is recorded here is that a consent write was
   refused for one record.
5. ⚠ **Version 6 is active**, so the flow has been revised five times; nothing in
   the record says when, or by whom, or what changed.

## 🔴 Why it matters on this date

- 🔴 **The tutors go live on Monday**
  ([OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md))
  and the lead automation went to Prod the same afternoon
  ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)).
  **A production error on that chain, on that evening, has not been triaged.**
- 🔴 **One ROMI mailbox is the entire alerting surface.** No Pienissimo recipient,
  no channel, no log entry anyone looks at — the same gap as
  [OI-420](OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md).
- ⚠ **It is the second production flow error in two days** on the public-form chain;
  the 10 December one was `Richiesta Info Diretta 15/12/2026 Flow`
  ([OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)).

## What is owed

- **Which record, and what was wrong with the address.** Answerable in the org, not
  from the notification.
- **Whether it is one record or a pattern**: how many `Update_Lead_Consent` failures
  Prod has had, which this record cannot say.
- **Whether a refused consent loses the lead or only the consent.**
- **A recipient other than one person's inbox**, before Monday.
