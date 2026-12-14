---
id: OI-417
type: open-item
status: resolved
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Paganelli
org: both
raised: 2026-12-11
updated: 2026-12-14
depends_on: [OI-387, OI-407, OI-390]
blocks: []
severity: high
uncertain: the client has not acknowledged the mail in any source read in this sweep. Whether the tutors were separately briefed, and by whom, is not recorded; the training of 3 and 4 December was delivered to marketing, not to the tutors
source: Gmail 1a2661d4c416ee34 2026-12-11 17:18:35Z
also_source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:53-00:55; Slack C0B5T3RB4FM 2026-12-11 18:15:00 CET; Slack D0B5QHS2T7H 2026-12-11 14:21:51 and 17:32:50 CET
---

# OI-417 - The platform goes live for the tutors on 14 December

**After five months, two suspended go-live dates and a PEC contesting the whole
implementation, ROMI told Pienissimo in writing that the migration is finished and
that the tutors can start working in Salesforce on Monday 14 December.**

## The declaration

Elena Spini to the client, **11 December 17:18:35Z**, subject
`[ROMI-PIENISSIMO] - Utilizzo della piattaforma da lunedi 14/12`, to Daniela
Morgese, Fabrizio Paganelli, Sabatino Rinaldi, `amministrazione`, Matteo Distaso and
Rebecca Marmo, copying Aurel Mrruku and Fabrizio Mastracci:

> _"come comunicato in precedenza da Aurel, **tutta la migrazione e stata
> conclusa**. Trovate i dettagli nei thread separati. Quindi, come anticipato a
> Fabrizio, **da lunedi 14/12 i tutor potranno utilizzare la piattaforma**."_

🟢 **It is the first unconditional go-live statement this project has produced.**
The 16 November date was suspended by the PEC
([OI-375](OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md)),
and the 14/12 date of 4 December was stated with a 15/12 fallback that fell inside
Aurel Mrruku's leave
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
**No fallback is offered here.**

## What it rests on

| | |
| --- | --- |
| Accounts and orders | 48 new companies, 10 updated, **177 orders** loaded 10/12 → [OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md) |
| Invoices and scadenziario | linked on 11/12 by re-reading Mexal from 1 October; 99 November-migration orders linked too → [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) |
| Past editions | **18,582** tickets closed to `Utilizzato`, 9,076 invitations `Completed` → [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) |
| Unpaid orders | 22 moved to the 2027 editions; 37 reloaded, so their Salesforce order numbers changed |
| Marketing | Campaign record type and `Nome_Form_Origine__c` in production → [OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md) |
| Lead automation | PR #135 released to Prod 15:51 CET → [OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md) |

Aurel Mrruku on the internal DM, **14:21:51 CET**: _"allora in teoria ho finito con
la migrazione"_, and at **17:32:50**: _"IO ho finito con l amigrazione"_ — followed
immediately by _"o almeno spero, se non esce qualche altro ordine con data
sbagliata"_. On the client call at 00:53 he confirmed it to Fabrizio Paganelli, who
asked for exactly this mail: _"Ci mandate voi qualche cosa per dire che
l'importazione e terminata"_.

## 🔴 What goes live with it, unresolved

1. 🔴 **The only developer who knows the migration is away from Tuesday.** Aurel
   Mrruku, 17:36:40 CET: _"io settimana prossima ci soono solo lunedi"_. ⚠ The same
   phrase was flagged by the sibling project's sweep as possibly general rather than
   Pienissimo-scoped; **it was said in the Pienissimo DM, minutes after the go-live
   mail, and Elena Spini answered _"azzzzzz"_**. His stated leave is 15-18 December.
   The weekly status says the plan is to _"seguire i tutor e chiudere i problemi
   finche c'e Aurel"_.
2. 🔴 **The public form path is not demonstrated.** The Account path works; the
   `Diretta` form test failed live in front of the client →
   [OI-421](OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md).
3. 🔴 **A production flow is failing tonight** →
   [OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md).
4. 🔴 **The creation flows and duplicate rules switched off for the load have no
   recorded restoration** →
   [OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md).
5. 🔴 **Two of the four registries never landed** — the referenti file and a load of
   the locali list →
   [OI-416](OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md).
   **The tutors go live on companies whose referenti are not in the system.**
6. ⚠ **The 2027 ticket-send dates are the client's to set and are all wrong** →
   [OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md).

## What is owed

- **The client's acknowledgement**, which has never arrived in writing for any date.
- **A named owner for the tutors from Tuesday**, when Aurel Mrruku is away. Elena
  Spini was named on 7 December to cover the 15 December fallback, which is presence
  cover and not capability cover.
- **A first-day plan**: who the tutors call, and where a failure is recorded.

---

## 🟢 2026-12-14 - it happened, and the first day did not go quietly

🟢 **The client started using the platform.** Rebecca Marmo to Elena Spini on the 11:00
call, **00:44**, asked outright whether they were using Salesforce today:

> _"la domanda e pericolosa, non ti rispondo neanche si **per scaramanzia**, pero si,
> **hanno iniziato a utilizzarlo**."_

Elena Spini: _"**Mi devo aspettare un'altra PEC?**"_ 🟢 **This is the first confirmation
of actual adoption in this record** — the question
[OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)
has carried since 30 November. ⚠ It is second-hand: Rebecca Marmo is marketing,
reporting on the commercial office, and she left the call to go and help them.

🔴 **What the first day produced, in order:**

| Time | What |
| --- | --- |
| 09:12:12 CET | 🔴 **The technical lead went unavailable**, unplanned → [OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md) |
| 11:01 CET | The ticket meeting ran without him → [the meeting](../meetings/2026-12-14%20Invii%20e%20gestione%20biglietti.md) |
| 15:43-15:52Z | 🔴 **Eleven production consent-flow notifications**, one submission retried ten times → [OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md) |
| 16:01:21Z | 🔴 **The first client bug report**: a named user cannot create a calendar event → [OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md) |

🔴 **None of it was answered.** Every notification and the client's mail were still
unread when this sweep ran at ~21:40Z.

🟢 **One thing owed by this item was delivered**: the client has a named contact. Elena
Spini told Rebecca Marmo to call her directly, **00:45**. ⚠ **It is presence cover, not
capability cover** — exactly the distinction this note drew on 11 December, and the
calendar permission error is the first thing it cannot absorb.

🔴 **Still never given: the client's written acknowledgement of the go-live.** The
closest thing in the record is a marketing manager declining to say it out loud for
luck.
