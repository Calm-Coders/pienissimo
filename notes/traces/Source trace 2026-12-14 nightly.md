---
id: trace-2026-12-14-nightly
type: reference
status: active
updated: 2026-12-14
watermark_used: 2026-12-11T22:00Z
external_watermark: 2026-12-14T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-14 nightly

**Watermark for the next `requirements-check` run: 2026-12-14T22:00Z, single value.**

**Watermark used: 2026-12-11T22:00Z**, the `external_watermark` stated by
[the 11/12 nightly trace](Source%20trace%202026-12-11%20nightly.md), selected by
`updated:` frontmatter. **Three days — no run on 12/12 or 13/12.** Scheduled nightly
run, executed 2026-12-14 ~21:35Z.

🟢🔑 **Go-live day, and the project both arrived and started failing on the same
morning.** Pienissimo said out loud that they have started using Salesforce — the first
adoption statement this record holds — and in the same meeting **withdrew the
requirement they had raised three days earlier**. 🔴 Meanwhile the technical lead became
unavailable at 09:12 with no stated return, production sent eleven consent-flow
notifications nobody read, and at 16:01 the client reported a user who cannot create a
calendar event.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer in the working tree; `DevMain` did not exist locally and needed
`git fetch` first. **Fifty-third run, same opening pattern.** Working tree **clean** at
start, `DevMain` at **`32389cd`** — the 11/12 nightly commit, unchanged.

🔑 **Nothing had been written back by anyone in three days.** No commits, no PRs, no
notes dated 12/12 or 13/12, no `JOURNAL.md` entries. **Every finding in this run is
external**, and the repository held none of it.

⚠ **`MAP.md`'s first 120 lines are ~127 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **`MAP.md` still carries two `## Where the project stands`
headings**; the new entry was inserted after the **first** only. ⚠ **The
`requirements-check` skill still cites "step 6a-bis" of `org-status-check` for
regenerating the Flows page, and no such step exists in that file** — pre-existing
documentation defect, reported for a **fifth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/11 -in:draft`, 50 requested | **12 threads, 2 new in the window.** 🔑 **`Calendario Salesforce`** `1a27549891f21473`, 14/12 **16:01:21Z** — **read in full with its PNG attachment downloaded and read**; the decisive client source of this run. 🔴 **Flow error `Update_Lead_Consent`** `1a27539062ffab33`, 14/12 **15:43:20Z** — **read in full**, a second occurrence. The other ten threads are at or before 11/12 20:27Z and already held |
| **Gmail** | client-domain and participant scan — `pienissimo.com`, `pienissimo.pro`, `kreosoft.it`, `romi`, `salesforce`, `after:2026/12/11`, 50 requested | **33 threads.** 🔑 **One further Pienissimo thread: `ATTENZIONE: Flusso Salesforce completato con errori`** `1a275390535ba5a4`, **ten messages 15:43:20Z-15:52:00Z** — metadata read for all ten, one body read in full, **four `consent_import_errors.csv` attachments downloaded and inspected**. The rest are **other clients** — LIFE365, Zucchet, Daze, 247.it, Vision-VapeItalia, a Sapi Med sandbox certificate notice — **not opened** |
| **Gmail** | `in:sent OR subject:flusso/biglietti/ordini/tutor/lead/form/calendario OR Mexal/biglietto/omaggio/tranche`, `after:2026/12/11`, 50 requested | **16 threads, 0 further new.** 🔴 **No sent mail on Pienissimo since 11/12 16:29:05Z** — so **the client's 16:01Z report has gone unanswered for five and a half hours**, and the eleven production notifications are unread |
| **Gmail** | attachment reads — `image.png` on `1a27549891f21473`; `consent_import_errors.csv` on `1a275390535ba5a4`, `1a2753b0457517c4`, `1a27540f54f4d586` and **`1a266c952abae068` (11 December)** | 🔑 **The decisive check of this run.** The screenshot carries Salesforce's own _"Non si dispone dei privilegi necessari per creare questo record"_. The CSVs carry `Errors, ContactPointValue, ConsentCapturedDateTime, ConsentStatus, EngagementChannelTypeId, CommSubscriptionChannelTypeId, ConsentLevel`, one row each. 🔒 **Values not copied.** Shape compared only: both dates fail on a **telephone number**, and the three 14/12 samples carry **the same value** |
| **Drive** | `modifiedTime > '2026-12-11T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **10 files, 🟢 4 Pienissimo.** 🔑 **The 14/12 transcript** `1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE`, 31,793 bytes, owner Elena Spini, shared **10:53:14Z**, with its shortcut and session folder. ⚠ **`Pienissimo_Offerta_Fase_2_V_4.1.pptx`** `1G8uQOTnfvLIDFHJdrIXVpxI30mLTXhwr` **modified 14:14:35Z by Elena Spini** — the Fase 2 deck, touched hours after the call. ⚠ `Piano ferie/assenze Natale 2026` modified 17:00:27Z — ROMI-internal HR, **not opened**. The rest: Vision/Mulesoft, Business Blueprint CR-08/CR-12, a `247.it` export folder — **other clients, not opened** |
| **Drive** | `read_file_content` on `1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE` | 🔑 **~31 KB, participants and a complete 00:46:05 transcript. Read in full** and preserved verbatim at `meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md`, which ends on a proper sign-off |
| **Drive** | `(title contains 'Pienissimo'/'ROMI-PIENISSIMO'/'biglietti'/'referenti'/'Academy') and modifiedTime > 2026-12-11` | **7 files, 0 new beyond the above.** 🔴 **Still no referenti file, no migration document, no training material, no omaggio specification, and no list of the ~50 Academy customers** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** **Sixth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), `oldest` 1797026400 | 🔑 **8 messages, 09:11-09:35 CET. Read in full.** 🔴 **The most consequential internal source of this run**: _"oggi non ci sono, ho avuto un imprevisto"_ at **09:12:12**, in answer to _"perche rifiutato il meeting di oggi?"_. 🔒 The reason given is personal and is **not** carried into the record |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) · `D0BKK1D5GF9` (Anita Aga DM) · `C0C38JJ9D1T` (marketing group) · `D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages each.** ⚠ **No weekly status this week**, and the project channel has been silent since the 11/12 post |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 11/12 nightly report, 23:06:13 CET.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-11`, by timestamp | **1 hit, 0 new** — the 11/12 nightly report itself |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **116 days**. ⚠ Nobody added the 11/12 or 14/12 records |
| **Fathom** | `list_meetings created_after 2026-12-11T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-ninth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-11T22:00:00Z`, branch tips, `status` | 🔴 **0 commits in three days** — the longest gap in the recent record. `DevMain` still `32389cd`. Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, 10 rows | 🔴 **No PR activity in three days.** **#136 _"Credit notes"_ still open**, base `DevMain`, untouched since 11/12 16:50:23Z — and Elena Spini named credit notes as one of the two things that close Fase 1 the same morning |
| **Repo** | `notes/` for `updated: 2026-12-1[234]`; `JOURNAL.md` headings; `ls notes/items` max-id; `grep` for the five new client names | 🔑 **Nothing in the repository was dated 12/12, 13/12 or 14/12 before this run.** Max existing id **426**; **427-430 allocated here, next free is 431**. 🔑 **`carmen.t@pienissimo.com` resolves the _"Carmen Troiano"_ of 15 October** from an unidentified screen example to a real Pienissimo mailbox |

## Found

1. 🟢🔑 **[The client has started using the platform](../items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)**
   — **OI-417 → resolved.** Rebecca Marmo at 00:44, asked outright: _"la domanda e
   pericolosa, non ti rispondo neanche si per scaramanzia, pero si, **hanno iniziato a
   utilizzarlo**"_. 🟢 **The first adoption statement in this record**, answering
   [OI-387](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)
   after fifteen days. ⚠ Second-hand, from marketing reporting on the commercial office.
   🔴 **The written acknowledgement was never given, for any date.**

2. 🟢🔑 **[The differentiated-send request was withdrawn](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)**
   — **OI-418, the ruling the record asked for.** _"facciamo un invio unico. Amen."_
   ⚠ **Deferred by agreement, still not classified Fase 1 or change request**, with a
   February deadline the requester set herself. 🔴 Fabrizio Mastracci's objection — that
   an automated second send means re-pointing asset and campaign to a new year — was
   never answered.

3. 🔴🔑 **[The technical lead is unavailable from go-live day](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md)**
   — **OI-428, new.** Unplanned, from 09:12, no stated return, on the Monday that was
   meant to be the handover. 🔒 **The reason is personal and is not recorded.** 🟢 The
   client has a contact, Elena Spini. 🔴 **Six items are now unowned and the production
   alerting surface is his inbox.**

4. 🔴🔑 **[Client users cannot create Calendar events in production](../items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)**
   — **OI-427, new.** The first client bug report of the go-live, unanswered after five
   and a half hours. 🔑 An object-level or record-type **create** permission. 🔴 **Four
   of the five copied mailboxes are new to this project** →
   [the people note](../people/Pienissimo%20users%20who%20surfaced%20at%20go-live.md),
   [Valentina Veronesi](../people/Valentina%20Veronesi%20-%20Pienissimo%20platform%20user.md).

5. 🔑 **[The consent flow failure is diagnosed](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
   — **OI-423.** Eleven notifications on 14/12, and the error report attached to all of
   them — **including the one the previous sweep did not open on 11/12** — shows the
   failing contact point is a **telephone number**, malformed in two different ways.
   🔑 **The ten 14/12 reports carry the same value: one submission retried ten times, not
   ten people.** ⚠ The cause (no normalisation before the consent action) is **inferred
   from the value shapes, not verified in the org.**

6. 🔑 **[A skipped-edition flag was agreed without a name or a trigger](../items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md)**
   — **OI-429, new**, and 🟡 **[the ticket mail needs an event end date](../items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)**
   — **OI-430, new.** What ROMI conceded for the withdrawal.

7. 🔴 **[The omaggio workaround runs this week](../risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md)**
   — **new risk note.** ~50 manual orders, ten each, with an internal contact
   substituted as the quote's signatory and then removed. 🔑 It also established that a
   **`prodotto omaggio` exists in the catalogue and is in ordinary commercial use** —
   closing a standing unknown of
   [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md).

8. 🔴 **[The WhatsApp templates are eleven, not one](../items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md)**
   — **OI-426**, and neither ROMI person on the call knew their approval state. The
   Academy send depends on it this week.

9. 🔴 **[The marketing user can edit asset status, edition and campaign](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)**
   — **OI-397**, **[OI-424](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md)**.
   _"si puo fare sia con marketing che con amministrazione"_, and the cost was finally
   stated: _"se tu mi modifichi un record esistente **perdi lo storico**"_, with no
   ticket generated.

10. 🔑 **[What closes Fase 1 was stated to the client](../items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)**
    — **OI-386.** _"scadenziario e nota di credito … i punti che mancavano per chiudere
    la fase uno"_, with the infopoint, multiedizione and the differentiated funnel named
    Fase 2. ⚠ Said on a call, not written anywhere the client holds.

11. 🟢 **[A meeting was drilled](../meetings/2026-12-14%20Invii%20e%20gestione%20biglietti.md)**
    — the 14/12 ticket session, transcript preserved verbatim (~31 KB), meeting note and
    per-meeting recap in both languages.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🔴 **Worse than usual this run**, because
  nothing was written back by anyone in three days: the whole of 12-14 December exists
  in this record only as external evidence. **Three things need the org and only the
  org** — which profile refuses the Event create (OI-427), whether the consent flow
  normalises its phone input (OI-423), and whether any asset carries an edition its
  order date cannot account for (OI-424). `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so
  it was not due — ⚠ but the skill still cites **step 6a-bis of `org-status-check`** and
  **no such step exists**, reported as a documentation defect for a **fifth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Ninth consecutive
  run.** **Twenty-three** items now sit in front of it. 🔴 **OI-429 is the new sharpest
  case**: a field ROMI committed to build, in a client meeting, with no name, no trigger
  rule and no date — exactly the thing a register exists to pin down. `AGENTS.md`
  forbids restructuring the register from a note.
- **The San Marino back-port of `Residenza_Fiscale.SM` was not made** — a fourth run. It
  is a change to the build, not a knowledge write. 🔴 **Still owed in
  [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md),
  with a 1 January obligation, and its owner is now away with no return date.**
- **PR #136 was not reviewed or commented on.** Commenting on GitHub is not this
  procedure's to do, and the PR is not this session's. 🔴 Reported instead — and it is
  now three days open against a theme the project manager named as closing Fase 1.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on.
- **`JOURNAL.md` was not archived.** It holds **111** session entries against the
  protocol's _"twenty most recent"_ and is ~590 KB. A standing drift, reported since
  mid-October and not introduced here.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **116 days**
  stale.

## Still unreachable

- **Which profile or permission set refuses the Event create, and whether it affects
  every client user** (OI-427) — the question Fabrizio Paganelli actually asked.
- **Whether the consent flow normalises its phone input before calling the action**
  (OI-423), and **whether a refused consent loses the Lead or only the consent**.
- **The roles of the five client mailboxes** — Valentina Veronesi, Martina Pizzoni,
  Barbara, Sara D., Carmen T. — and whether they are the tutors. **Carmen T.'s surname**,
  which would confirm the 15 October identification.
- **The API name of the skipped-edition flag, the rule that raises it, and a build date**
  (OI-429) — and how a holder who skips twice is represented.
- **Whether `data fine evento` exists on the Campaign** (OI-430), and **the four 2027
  editions' real dates** (OI-411) — a fourth run of asking, answerable from the org.
- **Whether the eleven WhatsApp templates are approved** (OI-426, OI-133) — ask Matteo
  Distaso. The Academy send this week depends on it.
- **Whether the ~50 Academy manual round has started, and which orders it created**
  (OI-400, OI-405) — nothing in the agreed procedure records it. **The list of the ~50
  customers**, a **seventh** ask.
- **Whether a ruling in contract terms on OI-418 will ever be given**, and what the
  revised Fase 2 perimeter contains — the deck moved on 14/12 and has not been seen.
- **A named technical owner for this week** and **a second recipient on the production
  notifications** (OI-428) — both owed since 11/12 and both now proven necessary.
- **Why the `Diretta` submission produced no record** (OI-421), and whether Salesforce
  retains a refused submission anywhere (OI-420).
- **Whether the client has been told the VAT guard is gone** (OI-419), and the decision
  on short forms that is not a fake VAT. **Whether the Contact match is email or email
  plus phone** (OI-414).
- **Whether anything the `amministrazione` or marketing user edited was saved** (OI-424),
  and whether any asset in production carries an edition its order date cannot account
  for.
- **The referenti file**, a load report for the locali list, and a verification that the
  article registry is in sync (OI-416) — **a fifth day, and the tutors are now live.**
- **The definitive `Categoria` / `Sottocategoria` list** (OI-422, OI-265 — fifty-first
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
  returns _"Requested entity was not found"_ for a **sixth** run. **Ask Fabrizio
  Mastracci to share it.**
- **The PEC of 17 November and ROMI's reply as sent** — a **twenty-fourth** day. Ask
  Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's new
  case is**; **an answer on `fatturato` vs `incassato`**; **the split of the 20-day
  estimate**, restated unchanged on 11/12 and not revisited since.
- **ROMI's training record against the 20 contractual hours** (OI-378); whether the
  19/11 test pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a twenty-fourth
  day. **Whether the Fase 2 deck gets corrected** (OI-386) — ⚠ **it moved on 14/12 and
  this record has not seen it**.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230).
  **The picklist workbook** (OI-265, **fifty-first day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and the
  catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role** (OI-356) — ⚠ **now actively needed**, the
  marketing and Performance Plus profiles (OI-363); the six tutors' MFA/passkey
  enrolment (OI-300); the contract with the missing third signature (OI-336); whether
  `numero tranche` and `tipo biglietto` are defined per article (OI-329).
- **The twelve `PLUS_B` values** · **whether the standing 30/07 marketing follow-up notes
  exist at all**.

## Written back

- **4 new item ids — OI-427 to OI-430. Next free is 431.**
- **8 existing notes updated** (`updated:` bumped to 2026-12-14): **OI-386**, **OI-397**,
  **OI-400**, **OI-405**, **OI-417** (→ **resolved**), **OI-418**, **OI-423**,
  **OI-424**, **OI-426**. **One status change.**
- 🟢 **A meeting was drilled properly**: the transcript is preserved verbatim at
  `meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md`, with
  [the meeting note](../meetings/2026-12-14%20Invii%20e%20gestione%20biglietti.md) and the
  per-meeting recap in **both languages**.
- **1 new risk note** — [the omaggio signatory workaround](../risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md).
- **2 new person notes** — [Valentina Veronesi](../people/Valentina%20Veronesi%20-%20Pienissimo%20platform%20user.md)
  and [a holding note for the five go-live mailboxes](../people/Pienissimo%20users%20who%20surfaced%20at%20go-live.md),
  to be split as roles become known.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 9 rows added (4 items, 1 meeting, 1 risk, 2 people, 1 trace). Note
  count **713 → 722**.
- **`meetings/open-items.md` and `.it.md`** — 9 rows bumped to 2026-12-14, **4 new rows
  each** (#427-#430), **#417 marked resolved in place**, and a sweep header note in both.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — twenty-three unregistered items.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Deliberate
  omissions: **the failing contact-point values in all five `consent_import_errors.csv`
  attachments** — only their shape is described, never the numbers; **the reason given
  for the technical lead's absence**, which is personal and appears in the Slack DM and
  in the preserved transcript but in no note; **the `omaggio` product's code and price**,
  which Fabrizio Paganelli referred to on the call; and **the contents of
  `Piano ferie/assenze Natale 2026`**, a ROMI HR file that was listed and not opened.
  ⚠ The Salesforce org id, flow API name, Drive file ids, Slack ids, Gmail thread ids and
  commit SHAs recorded here are **identifiers from notifications, from Drive and from
  git**, not credentials. The five client mailbox local parts are recorded because the
  project has no user list and needs to be able to ask who they are.
