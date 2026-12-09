---
id: trace-2026-12-09-nightly
type: reference
status: active
updated: 2026-12-09
watermark_used: 2026-12-07T22:00Z
external_watermark: 2026-12-09T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-09 nightly

**Watermark for the next `requirements-check` run: 2026-12-09T22:00Z, single
value.**

**Watermark used: 2026-12-07T22:00Z**, the `external_watermark` stated by
[the 07/12 nightly trace](Source%20trace%202026-12-07%20nightly.md), selected by
`updated:` frontmatter. 🟢 **The 08/12 run wrote no trace by design** — it found
nothing on the Immacolata holiday and correctly left the watermark where it was, so
this run covers **two days**. Scheduled nightly run, executed 2026-12-09 ~21:50Z.

🔑 **The richest client window since the PEC.** `[ROMI-PIENISSIMO] - Temi aperti
biglietti`, 9 December 11:01 CET, 70 minutes, with **Gemini notes and a full
transcript** — the first text artefact from any Pienissimo session since 2 December.
🔴 **A statutory invoicing change went into production off-book**, and the repository
still holds the values it replaced. 🔴 **The complimentary ticket the client decided
on has no path through the system.**

🟢 **Environment note.** The clone opened on **`main`** (two commits, config only)
with none of the knowledge layer in the working tree; `DevMain` did not exist locally
and needed `git fetch` first. **Fiftieth run, same opening pattern.** Working tree
**clean** at start, `DevMain` at **`52f9b95`**.

⚠ **`MAP.md`'s first 120 lines are ~110 KB**, not the read the protocol assumes; a
byte-capped slice was used instead. ⚠ **`MAP.md` still carries two
`## Where the project stands` headings**; the new entry was inserted after the
**first** only. ⚠ **The `requirements-check` skill still cites "step 6a-bis" of
`org-status-check` for regenerating the Flows page, and no such step exists in that
file** — pre-existing documentation defect, reported for a second run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/07 -in:draft`, 50 requested | **5 threads, 3 new in the window.** 🔑 **Elena Spini's client recap** `1a25c090ead784d1`, **09/12 18:20:15Z**, `[ROMI-PIENISSIMO] - Biglietti pagati e non utilizzati: come gestirli` — **read in full**, the seven-step procedure and the referente-swap stopgap. 🔑 **Gemini notes** `1a25a87152145af8`, 09/12 11:18:51Z, for `Temi aperti biglietti` — **read in full**. 🟡 Salesforce CMS form publication `1a25c2590a294b55`, 09/12 18:51:35Z. 🟡 Aurel Mrruku forwarded the 30/11 recap to Anita Aga at 13:18:39Z (`in:sent`) |
| **Gmail** | `after:2026/12/07 (invito OR invitation OR "Meeting records" OR calendar OR formazione OR academy OR migrazione OR export OR biglietto OR omaggio OR scadenziario OR "nota di credito" OR pienissimo.com OR pienissimo.pro OR PEC OR "go-live" OR Appunti OR "San Marino" OR fatturazione)`, 50 requested | **15 threads, 3 Pienissimo** — all the above. 🟢 **A Meet-records/Gemini artefact exists for a Pienissimo call for the first time since 2 December.** The rest: Life365, 247, Daze, Zucchet, VFL1, Vision, Jira digests |
| **Gmail** | participant and client-domain scan — `from:`/`to:`/`cc:` `pienissimo.com`, Rinaldi, Morgese, Paganelli, Distaso, Marmo, amministrazione, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, `pienissimo.pro` | **6 threads, 🔴 0 inbound.** **No inbound client mail — a nineteenth day.** The 4/12 migration mail, the 7/12 recap and the 9/12 procedure mail each still carry **one message** |
| **Gmail** | `in:sent` within the keyword pass | **1** — the forward to Anita Aga. Elena Spini's own client mail reaches this account by **cc** |
| **Drive** | `modifiedTime > '2026-12-07T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **~31 files, 🟢 4 Pienissimo** — the **Gemini notes document** `1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc` (owner Elena Spini, shared 09/12 11:17:51Z), its shortcut, its session folder, and the Modulo 2 recording's metadata touched at 16:25:27Z. ⚠ **No recording for the 9/12 call.** The rest: BE.MA, Vision, VFL1, Mulesoft, a ROMI deck, a shared-drive price list — **other clients, not opened** |
| **Drive** | `read_file_content` on `1_wzLB_…` | 🔑 **82 KB: short summary, full summary, decisions, next steps and a complete 01:10:26 transcript.** **Read in full** and preserved verbatim at `meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md` (~58 KB), which ends on a proper sign-off |
| **Drive** | `(title contains 'Pienissimo'/'biglietti'/'omaggio'/'migrazione'/'Academy'/'San Marino') and modifiedTime > 2026-12-01` | **8 files.** 🔴 **Still no migration document, no training material and no omaggio specification in Drive.** The newest Pienissimo artefacts are the 9/12 notes |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** Third verification; still a sharing request to raise |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` 1796680800 | 🔴 **0 messages.** The weekly status of 7/12 is still the only one in eleven days |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), 3 pages | 🔑 **~95 messages, 11:36–19:01 CET — by far the richest internal source in this window.** **Read in full.** Carries the failed order test, Aurel Mrruku's scope objection in writing, the referente-swap invention, the marketing RT/field work and the closing dedup question |
| **Slack** | `slack_read_thread D0B5QHS2T7H 1796822116.484589` | 🟢 **OI-394 resolved** — _"il record di mappatura edizione è ora ok?"_ → _"fatto"_ (14:22:34) → a link to the restored `Mappatura_Edizione__c` record (14:26:01) |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **11 messages, 09/12 10:03–11:06 CET, 🔴 0 Pienissimo** — all VFL1 branch and meeting traffic. She was never asked about OI-394 and did not do it |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) | 🔴 **0 messages** |
| **Slack** | `slack_read_channel D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages** |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 08/12 nightly report, 22:47:14 CET.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-07`, by timestamp | **5 hits, 0 new** — two from the Elena Spini DM already read, a calendar bot, and the VFL1 and Pienissimo nightly reports |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **111 days**. ⚠ Neither the 3-4/12 recordings nor the 9/12 notes were added to it by anyone |
| **Fathom** | `list_meetings created_after 2026-12-07T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-sixth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-07T22:00:00Z`, branch tips, `status` | 🔴 **0 commits on any branch.** Tips unchanged; `origin/DevAnita09/12` points at `52f9b95` with **no commits of its own**. Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, `branches/DevAnita09%2F12`, `events?per_page=100` | 🔴 **No new or updated PRs** — #133 is still the newest, merged 7/12. One event since the watermark: the 7/12 nightly push. ⚠ **No creation event for `DevAnita09/12`** appears in a timeline reaching back to 20 November, so when and by whom it was cut is **unverified** |
| **Repo** | `force-app` inspection of `Residenza_Fiscale__mdt` and its `customMetadata` records | 🔑 **The decisive check of this run.** The type and **32 custom metadata records are in source**, and `Residenza_Fiscale.SM.md-meta.xml` at `52f9b95` holds `Fatturazione_Elettronica__c = P` and `Sezionale_IVA__c = 1` — **the two values the call replaced**. `Residenza_Fiscale.IT` holds `S` and `3`, matching what was read out on the call, so Italy is consistent. Readers: `FiscalResidenceResolver`, `MexalCustomerCreateService` |
| **Repo** | `ls notes/items` max-id; `notes/traces` by `updated:` | Max existing id **403**; **404-406 allocated here, next free is 407** |

## Found

1. 🔴 **[San Marino e-invoicing was set in production and the repository still holds the old values](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)**
   — **OI-404, new.** Fabrizio Paganelli brought an obligation starting **1 January
   2027** that ROMI's record did not carry, already live in Mexal since 4 December.
   `Sezionale_IVA__c` **1 → 5** and `Fatturazione_Elettronica__c` **P → S**, edited
   live on a screen share after _"non si può fare il deploy in ogni caso"_ →
   _"allora la facciamo direttamente in produzione"_. 🔑 **This is the first known
   source-vs-production divergence on a statutory field in this record** — verified
   in the repository, not inferred. 🟢 Italy was inspected and correctly left alone.

2. 🔴 **[There is no zero-value omaggio ticket path and the client got a manual procedure](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)**
   — **OI-405, new.** _"obiettivamente non si crea sto cavolo di ordine"_. DocuSign
   is the only entry point to order creation and a zero invoice is impossible, so the
   client received a **seven-step manual procedure** in which their administration
   forces order lines to `pagato` by hand on ~50 live records. 🔑 ROMI's scope
   objection is in writing for the first time: _"altrimenti questo progetto non
   finisce mai"_, _"prima voglio un documento"_.

3. 🔴 **[The client was told to swap the main referente to suppress the quote mail](../items/OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md)**
   — **OI-406, new.** Invented at 14:35:54 CET while the mail was drafted, debated
   nine minutes, and client-facing four hours later with _"il rischio è lasciare il
   database sporco"_ in the same paragraph and no control attached. 🔴 The main
   referente is who receives the **nomina biglietti** mail, the only mechanism that
   ever names participants.

4. 🟢 **[The ~50 Academy case is decided and its number is derived](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)**
   — **OI-400 updated.** One edition, the **Academy 2026**; the client's own ruling
   is complimentary Academy 2027 tickets, which drops the credit-note dependency and
   falls outside the 10-11/12 load. 🔴 Still no list, no executor, no requirement id,
   and Rebecca Marmo's volume objection went unanswered.

5. 🟢 **[The client set the go-live date out loud](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)**
   — **OI-392 updated.** _"se riusciamo lunedì 14 siamo live, sennò martedì 15"_, with
   an **11/12 check-in**. 🔴 Aurel Mrruku stated his 15-18 absence on the same call
   and the group accepted cover to the 14th. 🔴 The 10/12 export is being chased **by
   telephone**. ⚠ Gemini dates it all in January; the transcript names no month.

6. 🟢 **[The edition mapping was restored](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)**
   — **OI-394 → `resolved`**, owner corrected to **Aurel Mrruku**. Seven days late,
   and not by Anita Aga, who was assigned it in a two-line DM and never acknowledged
   it across five sweeps. 🔑 Six minutes once Elena Spini asked by name.

7. 🔴 **[The marketing record type and field are claimed built and are not in the repository](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)**
   — **OI-395 and [OI-401](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)
   updated.** _"la struttura l'ho fatto in uat e l'ho portato sul branch per il deploy
   in prod"_ against **zero commits on any branch**. _Senza campi obbligatori_ is
   addressed; _visibile solo da app Marketing_ is **not implementable as stated**, and
   the interim rule is its opposite. ⚠ Which field _"campo"_ refers to is never said.

8. 🔑 **[The past-ticket close-out has a failure mode and no owner](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)**
   — **OI-390 updated.** On 1 January the send would reach every customer who ever
   bought an Academy ticket. 🔑 Past-edition tickets carry **no participants**, and
   that history stays in the old system on a paid **master licence the client will
   keep** — ⚠ which the project's own record still has ending with the 31 October
   contract.

9. 🔑 **[The marketing user is the client admin's own permission set, shared](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)**
   — **OI-397 updated.** _"con gli stessi permessi di Fabrizio … Così non avete
   limiti"_, used by at least two people, and Rebecca Marmo does not have the
   credentials yet. 🔑 **The client raised the blast radius ROMI had not.** A **user
   access matrix** is a new unassigned deliverable.

10. 🔴 **[A third public form was published as a copy](../items/OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md)**
    — **OI-398 and [OI-399](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)
    updated.** _"Copia di Pienissimo Pro - Form Home"_ at 18:51:35Z, eight minutes
    before the dedup root-cause question was asked for the first time and deferred to
    the next day.

11. 🟡 **[The Academy's dates got vaguer](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)**
    · 🟡 **[the client worked for 70 minutes and still has not written](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)**
    · 🟡 **[one of the 3/12 test records has an owner](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)**
    · 🟢 **[the client accepted the Lead referenti marketing list view](../items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md)**
    · 🔑 **[the DocuSign trigger is confirmed by a failed bypass](../flows/The%20quote%20to%20order%20flow.md)**.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and
  step 6 of `org-status-check` was **not** run. 🔴 **This window holds production
  facts the sweep could not verify**: the two San Marino parameter values as saved
  (OI-404), the restored edition mapping (OI-394), the marketing user's profile
  (OI-397), the published form (OI-398), the duplicate rule (OI-399) and the 3/12
  test records (OI-403). `requirements-check` is read-only on the org and nothing
  here authorises a production query. 🟢 **One production fact was verified from the
  repository instead** — the `Residenza_Fiscale.SM` divergence — which is why OI-404
  is stated as known rather than suspected.
- **The Flows page was not regenerated** although
  [a `notes/flows/` note changed](../flows/The%20quote%20to%20order%20flow.md).
  ⚠ The skill cites **step 6a-bis of `org-status-check`** and **no such step exists**
  — reported as a documentation defect for a second run rather than invented here.
- **The requirement register was not touched — stays v1.6.** 🔴 **Sixth consecutive
  run.** **Eleven** items now sit in front of a client-committed go-live with no
  requirement id: OI-388, OI-389, OI-395, OI-398, OI-400, OI-401, OI-402, OI-403 and
  the three opened here. 🔴 **OI-404 is the sharpest case yet** — a statutory rule
  with a 1 January deadline and no acceptance criteria. `AGENTS.md` forbids
  restructuring the register from a note, so this needs a person.
- **The source back-port of `Residenza_Fiscale.SM` was not made.** It is a one-line
  metadata fix, but it is a **change to the build**, not a knowledge write, and
  nothing in this procedure or the standing authorisations covers editing
  `force-app/` during a sweep. 🔴 **Recorded as owed in OI-404 instead.**
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66
  and [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on.
- **`JOURNAL.md` was not archived.** It holds **102 session entries** against the
  protocol's _"twenty most recent"_ and is ~570 KB. A standing drift, reported since
  mid-October and not introduced here; moving ~80 entries to `notes/sessions/` is a
  large mechanical change that does not belong in a nightly sweep's diff.
- ⚠ **`npm run prettier:verify` could not run** — _"Cannot find package
  'prettier-plugin-apex'"_, i.e. no `node_modules` in this clone. `vault:check` is
  dependency-free and is the gate this run used; it **passes**.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **111
  days** stale with neither the 3-4/12 recordings nor the 9/12 notes added by anyone.

## Still unreachable

- **The two San Marino values as actually saved in production**, and a test that a
  San Marino customer now reaches Mexal with the new sezionale (OI-404).
- **A specification for the omaggio flow** — the document Aurel Mrruku said he wants
  before building (OI-405) — and **whether a `prodotto omaggio` exists in the
  catalogue at all**.
- **Whether anyone has used the referente-swap stopgap yet**, and which field it
  actually means (OI-406).
- **The list of the ~50 Academy customers**, as a query or export with an as-at date
  — a fourth run of asking.
- **The branch that supposedly carries the marketing record type and field**, and the
  **API name** of `Nome Form Origine` (OI-395, OI-401).
- **Which duplicate rule blocks Lead creation** — Aurel Mrruku's answer is promised
  for 10 December (OI-399).
- **The client's acceptance in writing** of 10-11-14 December; **no inbound client
  mail for nineteen days**.
- **The 03/12 end-to-end recording** — `drive.google.com/file/d/1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`
  returns _"Requested entity was not found"_ for a third run. **Ask Fabrizio
  Mastracci to share it.**
- **An inventory of the other five 3 December production records** (OI-403), and
  whether they were cleared.
- **Which edition the restored product went back onto** (OI-394), and what happened
  to the test edition's dates.
- **The identity, email, scope and org of the marketing user** (OI-397), and the
  **user access matrix**.
- **A count and a day for OI-390's mass update**, between the 11th and Aurel Mrruku's
  leave on the 15th.
- **The Academy's actual dates** — 18-20, 19-21 or _"metà gennaio"_ (OI-391).
- **Why the client never adopted the platform** — a **twelfth** day; nobody has asked
  them, with both their leads in the room for seventy minutes.
- **What Fabrizio Paganelli said on the telephone on 10 December** about the
  migration tables.
- **Mail from Fabrizio Paganelli to Rebecca Marmo on the Academy ticket templates**,
  referenced on the call and not in this mailbox.
- **Whether the old system's master licence has an end date or a cost**, and how it
  squares with the 31 October contract expiry in the project record.
- **The PEC of 17 November and ROMI's reply as sent** — a **nineteenth** day. Ask
  Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's new
  case is**; **an answer on `fatturato` vs `incassato`**, asked twice on 30/11.
- **What _"quanto fatto finora"_ means for the Academy send, and who confirms it**
  (OI-391); **the split of the 20-day estimate** (OI-388).
- **Who "Cristian" is**; **who created fields and changed a layout in Prod without
  telling anyone** (13/11); **who "Claudio" is** — named twice in the 9/12 DM as a
  source to consult, with no person note and no other appearance in the record.
- **ROMI's training record against the 20 contractual hours**; whether the 19/11 test
  pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a nineteenth
  day. **Whether the Fase 2 deck gets corrected** (OI-386) — a **thirteenth** day.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230)
  — a twenty-second window. **The picklist workbook** (OI-265, **forty-sixth day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and
  the catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363); Mexal's nightly maintenance window (OI-334); the six
  tutors' MFA/passkey enrolment (OI-300); the contract with the missing third
  signature (OI-336); whether `numero tranche` and `tipo biglietto` are defined per
  article (OI-329); the corrected mail replacing the 11/11 approval (OI-352).
- **The twelve `PLUS_B` values** · **what `lead-web-to-lead (2).html` is** ·
  **whether the standing 30/07 marketing follow-up notes exist at all**.

## Written back

- **3 new item ids — [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md),
  [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)
  and [OI-406](../items/OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md).
  Next free is 407.**
- **13 existing item notes updated** (`updated:` bumped to 2026-12-09): **OI-351**,
  **OI-387**, **OI-390**, **OI-391**, **OI-392**, **OI-394** (→ **resolved**, owner
  corrected to Aurel Mrruku), **OI-395**, **OI-397**, **OI-398**, **OI-399**,
  **OI-400**, **OI-401**, **OI-403**; plus
  [the quote to order flow](../flows/The%20quote%20to%20order%20flow.md) and the
  **Rebecca Marmo** and **Fabrizio Paganelli** person notes. **One status change
  (OI-394).**
- 🟢 **A meeting was drilled properly for the first time since 2 December**: the
  transcript is preserved verbatim at
  `meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md`, with
  [the meeting note](../meetings/2026-12-09%20Temi%20aperti%20biglietti.md) and the
  per-meeting recap in **both languages**.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 14 rows amended, 5 added (3 items, 1 meeting, this trace). Note
  count **682 → 687**.
- **`meetings/open-items.md` and `.it.md`** — 12 rows bumped to 2026-12-09, **3 new
  rows each** (#404, #405, #406), and **#394 moved to Resolved** in both.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in
  both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — eleven unregistered items, one of
  them statutory with a 1 January deadline.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Deliberate
  omissions: the **client recipients' individual email addresses** in the recap mail
  (names only; the two client-domain addresses that do appear are recorded as
  *configuration*, being a system sending identity and a role mailbox); the **named
  client company** Rebecca Marmo used as a worked example on the call; the
  **`Mappatura_Edizione__c` record link** Aurel Mrruku posted as evidence; the
  **product code** behind OI-394, unchanged; the **BE.MA, Vision, VFL1, Life365, 247,
  Daze, Zucchet and Mulesoft** material (other clients), not opened. ⚠ The custom
  metadata field names and the `1 → 5` / `P → S` parameter change recorded here are
  **configuration, not prices or credentials**; the Drive file ids and flow names are
  **identifiers from notifications**. ⚠ **The preserved transcript is a raw record**
  and is handled as one under `AGENTS.md`: it contains one client company name and
  ordinary meeting speech, and it is never edited.
