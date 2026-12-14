---
id: OI-423
type: open-item
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-11
updated: 2026-12-14
depends_on: [OI-340, OI-414]
blocks: [OI-417]
severity: high
uncertain: the interview start times reported in the notifications do not reconcile with their delivery times; recorded as stated, not resolved. The failing contact point is identifiable from the attached error report but is personal data and is not copied here. Whether a refused consent also loses the Lead is still unestablished, and no org inspection was made by this sweep
source: Gmail 1a266c9b986d9551 2026-12-11 20:27:05Z
also_source: Gmail 1a27539062ffab33 2026-12-14 15:43:20Z (second flow error); Gmail thread 1a275390535ba5a4 2026-12-14 15:43:20Z-15:52:00Z (ten consent error reports); Gmail 1a266c952abae068 2026-12-11 20:26:39Z (the 11/12 error report)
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

---

## 🔴 14 December: it happened again, ten times, and now it is diagnosed

**On go-live day the same flow failed again** — `FlowApplication` notification
`1a27539062ffab33`, **14 December 15:43:20Z**, identical in shape to 11 December:
element `Opt_In`, version 6 active, run as **Tech Romi**, `$Record` **null**, duration
23 seconds, the same _"L'indirizzo non e valido"_.

🔴 **And alongside it, ten `ATTENZIONE: Flusso Salesforce completato con errori` reports
in nine minutes** — thread `1a275390535ba5a4`, **15:43:20Z to 15:52:00Z**, each stating
_"Errori: 1"_.

### 🔑 The error reports name the failing value, and answer the question

Each of those ten mails carries a `consent_import_errors.csv` attachment. **The 11
December notification carried one too, which the previous sweep did not open.** Their
columns are `Errors, ContactPointValue, ConsentCapturedDateTime, ConsentStatus,
EngagementChannelTypeId, CommSubscriptionChannelTypeId, ConsentLevel`, one data row
each. 🔒 **The values are personal data and are not copied into this record.** What can
be said about their shape:

| | 11 December | 14 December |
| --- | --- | --- |
| Error | `Address is invalid. Update the address and try again.` | same |
| Contact point | **a telephone number**, with an international prefix and **too many digits to be a real one** | **a telephone number in national format, with no international prefix** |
| `ConsentStatus` | `OptIn` | `OptIn` |
| `ConsentLevel` | `SUBSCRIPTION` | `SUBSCRIPTION` |
| Channel ids | identical on both dates | identical on both dates |

🔑 **So the failing contact point is a phone, not an email**, and Salesforce's
_"indirizzo"_ in the Italian message is its generic word for a contact point. **The
consent action is refusing malformed phone numbers.** The 11 December value looks like a
test submission; the 14 December value looks like an ordinary Italian mobile written the
way a person writes it.

🔑 **The ten 14 December reports carry the same contact point value** — verified by
comparing three of them (15:43:18Z, 15:45:30Z, 15:51:59Z). **It is one submission
retried ten times in nine minutes, not ten people.**

### What this establishes, and what it does not

1. 🔑 **It is a pattern, not a one-off** — the question the 11 December note asked.
   Twice in three days, and the second time in volume.
2. 🔑 **The likely cause is that nothing normalises the phone before the consent action
   is called.** ⚠ **Inferred from the two value shapes, not verified** — no org
   inspection and no reading of the flow was made by this sweep.
3. 🔴 **Still unknown: whether the Lead survives.** If a visitor submits a form with a
   phone written normally and the consent write fails, does the Lead exist? Nothing in
   the record says. ⚠ It is the same question as
   [OI-421](OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md),
   where a submission produced no record at all.
4. 🔴 **Nobody has seen any of it.** All eleven notifications were still unread when this
   sweep ran, hours later. The one recipient is unavailable →
   [OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).

## What is owed

- 🔴 **Phone normalisation before the consent action**, or a fault path that does not
  lose the record — **the first production defect of the go-live with a named cause.**
- **Whether a refused consent loses the lead or only the consent.**
- **A recipient other than one person's inbox**, owed since 11 December and now proven
  necessary: eleven notifications, nobody reading.
