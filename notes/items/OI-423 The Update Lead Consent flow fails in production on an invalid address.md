---
id: OI-423
type: open-item
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-11
updated: 2026-12-22
depends_on: [OI-340, OI-414]
blocks: [OI-417]
severity: high
uncertain: the interview start times reported in the notifications do not reconcile with their delivery times; recorded as stated, not resolved. The failing contact point is identifiable from the attached error report but is personal data and is not copied here. Whether a refused consent also loses the Lead is still unestablished, and no org inspection was made by this sweep
source: Gmail 1a266c9b986d9551 2026-12-11 20:27:05Z
also_source: Gmail 1a27539062ffab33 2026-12-14 15:43:20Z (second flow error); Gmail thread 1a275390535ba5a4 2026-12-14 15:43:20Z-15:52:00Z (ten consent error reports); Gmail 1a266c952abae068 2026-12-11 20:26:39Z (the 11/12 error report); Gmail 1a2793ba5e179cca and 1a2793b32864d422 2026-12-15 10:24Z (the third occurrence)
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

---

## 🔴 15 December: a third day, one submission, the same shape

**It happened again on the second working day of the platform**, and this time it is a
single submission rather than a retry storm.

| | |
| --- | --- |
| Flow error | `1a2793ba5e179cca`, **15 December 10:24:41Z** |
| Consent error report | `1a2793b32864d422`, **10:24:12Z**, _"Errori: 1"_, one `consent_import_errors.csv` |
| Element / version / run-as | `Opt_In`, **version 6 Active**, **Tech Romi**, `$Record` **null** — identical to 11 and 14 December |
| Duration | 33 seconds |
| Error | _"Creazione del consenso non riuscita per 1 record. Motivi: L'indirizzo non e valido."_ |

🔑 **The error report was downloaded and its shape inspected. 🔒 The value was not
copied.** The failing contact point is **ten digits, no international prefix, no
separators, no `@`** — `ConsentStatus` `OptIn`, `ConsentLevel` `SUBSCRIPTION`, captured
**10:24:11.071Z**. **That is the same shape as 14 December**: an ordinary Italian mobile
written the way a person writes it.

### What the third occurrence settles

1. 🔑 **Three occurrences on three separate days, in two distinct shapes, with one
   common property: the contact point is always a phone and never an email.** The
   inference recorded on 14 December — that nothing normalises the number before the
   consent action — now rests on three data points instead of two. ⚠ **It is still an
   inference from value shapes; no org inspection and no reading of the flow has been
   made.**
2. 🔑 **It is not a migration artefact.** Eleven notifications on 14 December could be
   read as one bad retry; a fresh single submission on 15 December with a well-formed
   ordinary mobile means **the public form is losing real consents in ordinary use.**
3. 🔴 **One a day is the rate.** 11/12 one, 14/12 one submission retried ten times,
   15/12 one. The platform has been open to the tutors for two working days and the
   consent leg has failed on both.
4. 🔴 **Nobody has seen any of it.** All thirteen notifications across the three dates
   were **still unread** when this sweep ran. The single recipient was away and has
   stated a return for the evening of 16 December →
   [OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).
   **The second recipient asked for on 11 December has still not been added, four days
   on.**

⚠ **The start-time discrepancy resolves.** The notification reports _"Ora iniziale:
12/15/2026, 2:23 AM"_ against a 10:24Z delivery and a 10:24:11Z capture — **an
eight-hour offset, consistent with the running user's display timezone being US
Pacific rather than Europe/Rome.** 🔑 That would also explain the unreconciled times
recorded for 11 and 14 December. ⚠ **Inferred from the offset, not verified in the
org**, and it is a separate concern of its own: the org was never set to Italian.

---

## 🔴 16 December: it stopped being a trickle

Three separate things happened on 16 December, and the third changes what this item is.

| Time | Source | What |
| --- | --- | --- |
| **10:57:41Z** | `FlowApplication` flow error, thread `1a27e8039cb32854` | Element `Opt_In`, v6 Active, run as **Tech Romi** (`005SW00000PV5Ja`), `$Record` **null**, _"Create Consent failed for 1 record(s). Reasons: Address is invalid."_ — identical in every field to 11, 14 and 15 December |
| **15:49:12Z** | same thread | A second, identical failure |
| **16:20:11Z - 16:25:04Z** | `noreply@salesforce.com`, thread `1a27fa778391118c` | 🔴 **Roughly one hundred `ATTENZIONE: Flusso Salesforce completato con errori` notifications in five minutes**, each with its own `consent_import_errors.csv` |

🔴🔑 **The burst is not a hundred form submissions.** One of the hundred was opened and it
reports **`Errori: 29`**, not 1 — so the error count across the burst runs into the
hundreds, and the shape of it (a hundred notifications in five minutes, each batching
errors) is a **bulk operation**, not public-form traffic. ⚠ **What ran at 16:20 was not
established**: no mail, no Slack message and no commit mentions a consent import, and the
org was not opened. A re-run of the consent import over the migrated population is the
obvious candidate — the attachment is literally named `consent_import_errors.csv` — but
nothing confirms it.

🔒 **No contact-point value is recorded here**, from the burst or from the two flow
errors.

## 🟢 One standing uncertainty is now settled

Both flow errors carry an `Ora iniziale` eight hours behind their send time —
_"12/16/2026, 2:57 AM"_ against 10:57:41Z, and _"7:48 AM"_ against 15:49:12Z. 🔑 **Two
independent samples on one day, both exactly eight hours**, which confirms the **US
Pacific display timezone** inferred on 15 December for the running user. 🟢 **Every
unreconciled notification time in this record resolves with that offset**, and it should
be applied rather than re-derived next time. ⚠ Still read off notification text, not from
the user record.

## 🔴 The reporting gap is now a client request

**All notifications across four dates remain unread**, in the same single inbox, and the
second recipient has now been owed for **five days**. 🔑 On the same afternoon the client
asked for exactly this surface —
[OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md),
_"c'e la possibilita di avere un report anomalie?"_ — so the gap this item has recorded
since 11 December is no longer only an internal observation.

🔑 **And the flow still cannot be inspected**: there is no `force-app/main/default/flows`
directory in this repository, so `Update_Lead_Consent` v6 exists only in the org.

## 🔴🔑 2026-12-17 - the 16 December burst was 253 notifications, not 100, and the cause has a name

### The count was understated

The 16 December burst was recorded here as _"roughly a hundred notifications"_ from a
single Gmail thread. Enumerating every Salesforce sender for that day shows **four
separate threads**, all `Update_Lead_Consent` consent-processing failures:

| Thread | Messages | Window (16/12) | Language |
| --- | --- | --- | --- |
| `1a27e7ff906dee0a` | **8** | from 15:49:29Z | **English** |
| `1a27f9f297c2c82e` | **100** | from 16:20:09Z | Italian |
| `1a27fa778391118c` | **100** | 16:20:11Z - 16:25:04Z | Italian |
| `1a27fabf82b6d6bd` | **45** | to 16:27:31Z | Italian |

🔑 **253 notifications in thirty-eight minutes**, not 100. ⚠ The error counts inside them
differ — one body reads `Errori: 1`, another `Errori: 29` — so the number of failed
consent records is larger than the notification count and is not established here. 🔴
**All 253 are still unread.**

⚠ Two of the four threads are in **English** while the rest of this org's notifications
are Italian, which is a second unexplained locale signal beside the US Pacific display
timezone already recorded above.

### 🔑 A cause with a name: the telephone numbers have no country prefix

On 17 December the marketing channel established, independently and without anyone
connecting it to this item, that **the migrated contacts have no international dialling
prefix** and that this is why the ticket sends do not start —
[OI-450](OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md).
Elena Spini, 12:48:21 CET: _"confermo che loro su Zoho li avevano cosi e noi quello
abbiamo importato"_.

⚠ **Offered as a reading, not as a finding.** A consent record written against a contact
point whose number carries no country code is exactly the shape of _"L'indirizzo non e
valido"_, and a bulk pass over the migrated contact set is exactly the shape of a
253-notification burst. **Nothing in any source states the connection**, and the two
problems have been handled by different people who have not spoken to each other.

### ⚠ A bulk operation on the same day, org not named

A separate Salesforce notification of **16 December 12:01:53Z** reports
_"**16.028 new members have been added to the campaign 'Cmap'** with a Status of 'Sent'"_,
from the report `New Contacts & Accounts Report`. 🔴 **The notification does not name the
org.** It is recorded here because it is the only bulk operation visible in this inbox on
the day of the burst, and because 16,028 is the order of magnitude a migrated contact set
would have. **Whether it is Pienissimo, and whether it is related, is not established.**

### 🟢 It did not recur

**No consent notification arrived on 17 December at all** — the only Salesforce
notification that day was the `ContactTrigger` failure
([OI-452](OI-452%20Deleting%20a%20Contact%20fails%20because%20Agente%20is%20mandatory%20on%20the%20Account.md)).
That is consistent with a one-off bulk run rather than ongoing form traffic.

## 🔴 2026-12-21 - the consent failures are back after two clear days

`Update_Lead_Consent` failed again in production on **21/12 17:12:33Z** (`noreply@salesforce.com`,
_"ATTENTION: Salesforce flow finished with errors"_, Gmail `1a2999735c9c92b2`) with the
Italian `FlowApplication` twin at **17:12:52Z** (`1a2999781a823fcd`):
_"Si e verificato un errore nel flusso Update_Lead_Consent"_.

The run of days now reads: **253** notifications on 16/12, 13 across 14-15/12, **none on
18, 19 or 20 December**, and the fault back on 21/12.

- 🔑 **The two clear days were not a fix.** The 18/12 record recorded the silence as absence
  rather than remedy, and that reading is now confirmed: nothing was changed and the fault
  returned. Ten days open.
- 🔴 **Nobody has looked at it in the ten days it has been open**, through the heaviest
  production week of the project. No commit, deploy or flow version touches
  `Update_Lead_Consent`.
- ⚠ The failing contact point is in the attached error report. 🔒 It is personal data and is
  not copied here, and the attachments were not opened.
- ⚠ Whether the 21/12 occurrence is the same invalid-address cause as 11/12 is **not
  established** — the body was read, the attached report was not.

## 🔴 2026-12-22 - a second consecutive day

It failed again on **22/12**, in the same pair it has arrived in since 11 December:
`noreply@salesforce.com` _"ATTENTION: Salesforce flow finished with errors"_ at
**14:23:02Z** (Gmail `1a29e2263c9ed81b`) and the Italian `FlowApplication` twin at
**14:23:11Z** (`1a29e2284705c900`).

The run of days now reads: 13 across 14-15/12, **253** on 16/12, none 17-20/12, **21/12**,
**22/12**.

- 🔴 **Two days running turns the 21/12 return into a trend.** The three clear days of
  18-20 December were a weekend plus one day, not a remedy, and the fault is now present on
  both working days since.
- 🔴 **Eleven days open, and still nobody has looked at it.** No commit, deploy or flow
  version touches `Update_Lead_Consent`; the repository holds no Flow metadata at all, so
  v6 remains inspectable only in the org.
- ⚠ **Whether the cause is the same invalid contact point is still not established** — the
  notification bodies were read, the attached `consent_import_errors.csv` was not opened.
  🔒 It carries personal data.
- 🔑 **The same inbox took a silent lead-conversion failure the same afternoon** —
  [OI-464](OI-464%20The%20Academy%20marketing%20form%20does%20not%20send%20Nome%20Form%20Origine%20so%20the%20lead%20never%20converts.md),
  which sent no notification at all. The two together are the public-form chain failing at
  both ends on one day, one loudly and one silently.
- 🔴 **The second recipient is now owed eleven days.**
