---
id: trace-2026-12-15-nightly
type: reference
status: active
updated: 2026-12-15
watermark_used: 2026-12-14T22:00Z
external_watermark: 2026-12-15T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-15 nightly

**Watermark for the next `requirements-check` run: 2026-12-15T22:00Z, single value.**

**Watermark used: 2026-12-14T22:00Z**, the `external_watermark` stated by
[the 14/12 nightly trace](Source%20trace%202026-12-14%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-15 ~21:35Z.

🟢 **The first ordinary working day of the live platform, and it reads like one.** The
client is using the system and reporting what it finds — three mails in four hours, all
from real use. ROMI answered two inside ninety minutes. 🔴 **The third needed the org,
and so it was not answered at all.** That is the shape of the day.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer in the working tree; `DevMain` did not exist locally and needed
`git fetch` first. **Fifty-fourth run, same opening pattern.** Working tree **clean** at
start, `DevMain` at **`21e6a1a`** — the 14/12 nightly commit, unchanged.

🔴 **Nothing had been written back by anyone for a fourth day.** No commits, no PRs, no
notes dated 15/12, no `JOURNAL.md` entries. **Every finding in this run is external.**

⚠ **`MAP.md`'s first 120 lines are ~138 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **`MAP.md` still carries two `## Where the project stands`
headings**; the new entry was inserted after the **first** only. ⚠ **The
`requirements-check` skill still cites "step 6a-bis" of `org-status-check` for
regenerating the Flows page, and no such step exists in that file** — pre-existing
documentation defect, reported for a **sixth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/14 -in:draft`, 50 requested | **7 threads, 5 carrying new messages.** 🔑 **`Contratto CORSI`** `1a279d7646af5c0f`, three messages 13:14:45Z-14:31:34Z — **read in full**, the decisive client source of this run. 🔑 **`Stato Preventivi`** `1a27999bbed84206`, two messages 12:07:23Z-14:30:14Z — **read in full**. 🔑 **`Filtri in Preventivi`** `1a2797cf5a4544e1`, 11:35:58Z — **read in full**. 🟢 **`Re: Calendario Salesforce`** `1a278f0516c0278a`, 09:02:10Z — **read in full**, the answer to OI-427. 🔴 **Flow error** `1a2793ba5e179cca`, 10:24:41Z — **read in full** |
| **Gmail** | client-domain and participant scan — `pienissimo.com`, `pienissimo.pro`, `kreosoft`, plus `preventivo`/`biglietti`/`tutor`/`contratto`/`calendario`/`lead`/`form`, `after:2026/12/14`, 50 requested | **7 threads, 0 further new.** The only non-Pienissimo hit is an **IUAD** web-to-lead thread — **other client, not opened** |
| **Gmail** | `(from:info@salesforce.com OR subject:ATTENZIONE OR subject:flusso OR subject:errori) after:2026/12/14` | **5 threads.** 🔑 **One further new: `ATTENZIONE: Flusso Salesforce completato con errori`** `1a2793b32864d422`, **10:24:12Z**, one message, _"Errori: 1"_, one `consent_import_errors.csv` — **read in full**. 🔑 **One pair of notifications on 15/12, not eleven.** The rest are the 14/12 threads already held, plus a **LIFE365** meeting invitation — other client |
| **Gmail** | `in:sent after:2026/12/14`, 30 requested | **1 thread, a `247.it` one.** 🔴 **No sent mail on Pienissimo from this account at all** — ⚠ but the day's two ROMI answers were sent by **Elena Spini**, who is not this mailbox, so this is not the silence it was on 14/12 |
| **Gmail** | attachment inspection — `consent_import_errors.csv` on `1a2793b32864d422` | 🔑 **Downloaded and parsed.** Columns unchanged: `Errors, ContactPointValue, ConsentCapturedDateTime, ConsentStatus, EngagementChannelTypeId, CommSubscriptionChannelTypeId, ConsentLevel`, one row. 🔒 **Value not copied.** Shape only: **10 digits, 0 letters, no `@`, no `+`, no separators**; `OptIn`, `SUBSCRIPTION`, captured 10:24:11.071Z; `Errors` = _"Address is invalid."_ ⚠ **`Preventivo_00000056_-_firma_digitale.pdf` on `1a279d7646af5c0f` was deliberately NOT opened** — a real customer-facing signed contract, and the defects are already stated in the body |
| **Drive** | `modifiedTime > '2026-12-14T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **25 files, 🔴 0 Pienissimo.** All other clients or ROMI-internal: Vision/Mulesoft (`Integrazioni_Vision_Mulesoft`, `Vision_Data_Dictionary`, `Runtime Manager - Parametri`, Blueprint CR-08/CR-12, Gemini notes for a VISION call), an `[IUAD] Web-to-lead` folder, Vape listener, `Materiale Marketing` for IUAD, `Piano ferie/assenze Natale 2026` — **none opened**. ⚠ `Operazioni manuali` was checked by metadata in case it was the Pienissimo manual-steps tracker; its content snippet is **Anypoint/Mulesoft**, so it is Vision |
| **Drive** | `(title contains 'Pienissimo'/'biglietti'/'referenti'/'Academy'/'preventiv'/'contratto') and modifiedTime > 2026-12-14` | 🔴 **Empty result.** **Still no referenti file, no migration document, no training material, no omaggio specification, no list of the ~50 Academy customers, and no corrected contract** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** **Seventh** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), `oldest` 1797285600 | 🔑 **4 messages, 18:06-20:10 CET. Read in full.** 🟡 **The one internal finding of the run**: _"ciao, **da domani sera sono operativo**"_ at **20:10:16**. 🔒 The exchange also contains personal health information, which is **not** carried into the record in any form |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) · `C0C38JJ9D1T` (marketing group) · `D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages each.** ⚠ **The project channel has now been silent since 11/12** and there is still no weekly status |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **3 messages, 09:39-09:41 CET — all forwards of _`[VFL1]`_ nightly reports.** 🔴 **0 Pienissimo content.** ⚠ Worth noting only as evidence that nightly reports are being forwarded and read on another project |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 14/12 nightly report, 23:00:25 CET.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-14`, by timestamp | **1 hit, 0 new** — a Google Calendar bot daily header |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **117 days**. ⚠ Nobody added the 11/12 or 14/12 records |
| **Fathom** | `list_meetings created_after 2026-12-14T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixtieth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-14T22:00:00Z`, branch tips, `status` | 🔴 **0 commits — a fourth day.** `DevMain` still `21e6a1a`. Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, 10 rows | 🔴 **No PR activity in four days.** **#136 _"Credit notes"_ still open**, base `DevMain`, head `CreditNotes`, untouched since 11/12 16:50:23Z |
| **Repo** | `notes/` for `updated: 2026-12-15`; `JOURNAL.md` headings; `ls notes/items` max-id; `grep` for the quote state strings; `ls force-app/main/default` | 🔑 **Nothing in the repository was dated 15/12 before this run.** Max existing id **430**; **431-433 allocated here, next free is 434**. 🔑 **Two decisive negatives**: there is **no `force-app/main/default/flows` directory at all**, and `In Attesa di Accettazione` appears **nowhere** in `force-app/` |

## Found

1. 🟢🔑 **[The calendar refusal is diagnosed and it is every user](../items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)**
   — **OI-427 updated.** Elena Spini at **09:02:10Z**: _"si e un problema del **profilo
   Agente, quindi comune per tutti**"_. 🟢 The question the client actually asked is
   answered, and it confirms the profile-level create permission read off the
   screenshot. ⏱ Seventeen hours, the first working hour after it was raised.
   ⚠ **ROMI's own diagnosis, not verified against the org**; the permission and the
   object are still unnamed. 🔴 **Not fixed** — no date, no owner.

2. 🔴🔑 **[Tutors cannot use list filters on the quotes list](../items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)**
   — **OI-432, new.** 🟢 Carries the **first written client acceptance of the org-wide
   record visibility** — _"questo non sarebbe un problema"_ — which closes half of the
   never-agreed sharing model by consent rather than design. 🔴 But _"i filtri sono
   bloccati"_, so the remedy for that design is unavailable. 🔴 **Unanswered after ten
   hours**, alone among the day's three client mails, because it needs the org.
   ⚠ Plausibly the Agente profile again; unverified.

3. 🔴🔑 **[Three defects in the CORSI contract PDF](../items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)**
   — **OI-431, new.** From a **real signed-contract test** that morning: no date on
   pages 4 and 8, a missing signature on page 8, bank coordinates owed under the
   payment method on page 9. 🟢 **All three accepted by ROMI in ninety minutes** —
   🔴 **with no date, no owner, and the developer away**. 🔴 The PPLUS corrections
   promised _"in giornata"_ never arrived. ⚠ The client says these were raised before
   and this record holds no earlier report.

4. 🔑 **[The quote validity state machine was restated from the BBP](../items/OI-433%20The%20quote%20validity%20state%20machine%20was%20restated%20to%20the%20client%20from%20the%20BBP.md)**
   — **OI-433, new.** Five days from the **Opportunity** entering _In Trattativa_,
   automatic expiry to _In Attesa di Accettazione_, the deadline left to the tutor, a
   two-day reminder task and a customer email. 🔑 **So the state the client expected on
   send is the state the design uses for expiry.** 🔴 **None of it is verifiable**: no
   flows directory in source, the string absent from `force-app/`, and no Quote state
   machine in the register.

5. 🔴 **[The consent flow failed a third day](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
   — **OI-423.** One submission, same shape, 🔒 value not copied. 🔑 **A fresh
   well-formed ordinary mobile means the public form is losing real consents in
   ordinary use** — which eleven retries of one bad value could not show. 🔴 All
   thirteen notifications across three dates **still unread**. ⚠ The start-time
   discrepancy resolves as a **US Pacific display timezone** offset; inferred.

6. 🟡 **[The technical lead states a return](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md)**
   — **OI-428.** _"da domani sera sono operativo"_, the evening of **16 December**.
   🔒 The reason stays out of the record. ⚠ Intent on an internal DM, not a confirmed
   return, and silent on the already-announced 15-18 December leave.

7. 🔴 **[PR #136 is four days unreviewed](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425.** Untouched since 11/12, against the credit note named on 14/12 as half
   of what closes Fase 1, with nobody allocated to review it.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🔴 **This run is the clearest demonstration yet
  of what that costs**: of the day's three client mails, the two answerable from
  documents were answered and the one needing the org was not, and **four of this run's
  seven findings terminate in a question only the org can settle** — which permission in
  the Agente profile refuses the Event create (OI-427), what exactly blocks the filters
  (OI-432), whether the five-day transition and the two-day task exist at all (OI-433),
  and whether the consent flow normalises its phone input (OI-423).
  `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so
  it was not due — ⚠ but the skill still cites **step 6a-bis of `org-status-check`** and
  **no such step exists**, reported as a documentation defect for a **sixth** run.
  ⚠ **OI-433 makes the Flows page newly relevant**: a quote state machine was quoted to
  the client and the repository holds no flow metadata to render.
- **The requirement register was not touched — stays v1.6.** 🔴 **Tenth consecutive
  run.** **Twenty-six** items now sit in front of it. 🔴 **OI-433 is the sharpest case
  the register has faced**: ROMI quoted a state machine to the client as the
  authoritative specification, and the register does not contain it — while the document
  that was quoted is already known to omit `Firmato`. `AGENTS.md` forbids restructuring
  the register from a note.
- **The San Marino back-port of `Residenza_Fiscale.SM` was not made** — a fifth run. It
  is a change to the build, not a knowledge write. 🔴 **Still owed in
  [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md),
  with a 1 January obligation, seventeen days out.**
- **PR #136 was not reviewed or commented on.** Commenting on GitHub is not this
  procedure's to do, and the PR is not this session's. 🔴 Reported instead.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on.
- **`JOURNAL.md` was not archived.** It holds **112** session entries against the
  protocol's _"twenty most recent"_ and is ~595 KB. A standing drift, reported since
  mid-October and not introduced here.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **117 days**
  stale.

## Still unreachable

- **Which permission inside the Agente profile refuses the Event create**, and on which
  object (OI-427) — the diagnosis is named but not located.
- **What exactly is blocked about the quote list filters** — the filter panel,
  list-view creation, or the saved views — **and on which object**, since the subject
  says `Preventivi` and the body says `clienti` (OI-432). **And an answer to the
  client**, who has now asked twice in two days and been answered once.
- **Whether the five-day quote transition and the two-day reminder task actually exist
  in production** (OI-433) — unanswerable from source, because the repository holds **no
  flow metadata at all**.
- **The corrected CORSI contract and a date for it**, and **the PPLUS corrections**
  promised for 15/12 (OI-431). **Whether page 8 is the annex of OI-336**, and whether
  the fault is template or DocuSign envelope.
- **Whether the consent flow normalises its phone input before calling the action**
  (OI-423), and **whether a refused consent loses the Lead or only the consent**.
  **Whether the org's display timezone is really US Pacific**, which would explain every
  unreconciled notification time in this record.
- **A second recipient on the production notifications** — owed since 11 December, now
  **four days**, across thirteen unread notifications.
- **The roles of the five client mailboxes** — Valentina Veronesi, Martina Pizzoni,
  Barbara, Sara D., Carmen T. — and whether they are the tutors. **Carmen T.'s surname**.
- **The API name of the skipped-edition flag, the rule that raises it, and a build date**
  (OI-429), and how a holder who skips twice is represented.
- **Whether `data fine evento` exists on the Campaign** (OI-430), and **the four 2027
  editions' real dates** (OI-411) — a fifth run of asking, answerable from the org.
- **Whether the eleven WhatsApp templates are approved** (OI-426, OI-133) — ask Matteo
  Distaso. The Academy send this week depends on it.
- **Whether the ~50 Academy manual round has started, and which orders it created**
  (OI-400, OI-405). **The list of the ~50 customers**, an **eighth** ask.
- **Whether a ruling in contract terms on OI-418 will ever be given**, and what the
  revised Fase 2 perimeter contains — the deck moved on 14/12 and has not been seen.
- **Why the `Diretta` submission produced no record** (OI-421), and whether Salesforce
  retains a refused submission anywhere (OI-420).
- **Whether the client has been told the VAT guard is gone** (OI-419), and the decision
  on short forms that is not a fake VAT. **Whether the Contact match is email or email
  plus phone** (OI-414).
- **Whether anything the `amministrazione` or marketing user edited was saved** (OI-424),
  and whether any asset in production carries an edition its order date cannot account
  for.
- **The referenti file**, a load report for the locali list, and a verification that the
  article registry is in sync (OI-416) — **a sixth day, with the tutors live.**
- **The definitive `Categoria` / `Sottocategoria` list** (OI-422, OI-265 — fifty-second
  day), and whether `Altri Servizi` and `Generica` are to be created or removed.
- **The two cancelled orders still in production** from the November load (OI-407).
  **Which Mexal code is valid for each of the six duplicated customers** (OI-408).
  **Whether the twenty test companies were deleted** (OI-409) and an inventory of the 3
  December records (OI-403).
- **Which flows were switched off and which duplicate rules were lowered**, who did it,
  and when they come back (OI-413). **Who _"Anna"_ is.**
- **Who populates `Nome_Form_Origine__c`** — the client builds the forms and nobody has
  told them the hidden field exists.
- **The roles of Christian Catalini and Roberto Cevoli**, and **a meeting for Roberto
  Cevoli's marketing-flow questions**, which nobody has booked.
- **The two San Marino values as actually saved in production**, and a test that a San
  Marino customer reaches Mexal with the new sezionale (OI-404).
- **The 03/12 end-to-end recording** — `drive.google.com/file/d/1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`
  returns _"Requested entity was not found"_ for a **seventh** run. **Ask Fabrizio
  Mastracci to share it.**
- **The PEC of 17 November and ROMI's reply as sent** — a **twenty-fifth** day. Ask
  Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's new
  case is**; **an answer on `fatturato` vs `incassato`**; **the split of the 20-day
  estimate**, restated unchanged on 11/12 and not revisited since.
- **ROMI's training record against the 20 contractual hours** (OI-378); whether the
  19/11 test pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a twenty-fifth
  day. **Whether the Fase 2 deck gets corrected** (OI-386).
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230).
  **The picklist workbook** (OI-265, **fifty-second day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and the
  catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role** (OI-356) — ⚠ **actively needed for a
  second day**, the marketing and Performance Plus profiles (OI-363); the six tutors'
  MFA/passkey enrolment (OI-300); the contract with the missing third signature
  (OI-336); whether `numero tranche` and `tipo biglietto` are defined per article
  (OI-329).
- **The twelve `PLUS_B` values** · **whether the standing 30/07 marketing follow-up notes
  exist at all**.

## Written back

- **3 new item ids — OI-431 to OI-433. Next free is 434.**
- **4 existing notes updated** (`updated:` bumped to 2026-12-15): **OI-423**, **OI-425**,
  **OI-427**, **OI-428**. **No status changes.**
- 🔴 **No meeting was drilled — there was no meeting.** The one Pienissimo calendar entry
  of the day, a **17:00-18:00 internal follow-up**, was **cancelled** (notification
  10:03:06Z). Fathom returned nothing and Drive holds no Pienissimo recording or notes
  for 15/12.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 4 rows added (3 items, 1 trace). Note count **722 → 726**.
- **`meetings/open-items.md` and `.it.md`** — 4 rows bumped to 2026-12-15, **3 new rows
  each** (#431-#433), and a sweep header note in both.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — twenty-six unregistered items.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Deliberate
  omissions: **the bank and account identifiers the client supplied in the `Contratto
  CORSI` mail**, which are recorded as having been provided and never reproduced; **the
  failing contact-point value in the 15/12 `consent_import_errors.csv`**, described only
  by shape; **the signed test contract PDF**, which was listed and deliberately not
  opened; **the personal health information in the Elena Spini DM**, which is not
  carried into the record in any form, only the stated return date; and **the contents
  of `Piano ferie/assenze Natale 2026`** and every other-client file listed by the Drive
  sweep, none of which were opened. ⚠ The Salesforce org id, flow API name, Drive file
  ids, Slack ids, Gmail thread ids and commit SHAs recorded here are **identifiers from
  notifications, from Drive and from git**, not credentials.
