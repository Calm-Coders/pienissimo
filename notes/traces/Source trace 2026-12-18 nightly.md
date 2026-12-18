---
id: trace-2026-12-18-nightly
type: reference
status: active
updated: 2026-12-18
watermark_used: 2026-12-17T22:00Z
external_watermark: 2026-12-18T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-18 nightly

**Watermark for the next `requirements-check` run: 2026-12-18T22:00Z, single value.**

**Watermark used: 2026-12-17T22:00Z**, the `external_watermark` stated by
[the 17/12 nightly trace](Source%20trace%202026-12-17%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-18 ~21:35Z.

🔑 **A near-silent Friday with two events and one correction.** One production failure
repeating for a third time, one blocking defect the client closed without explaining, and
🟢 **the 17/12 record found to be wrong on its headline** — the ticket sends did recover.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch origin`
first. **Fifty-seventh run, same opening pattern.** Working tree **clean** at start,
`DevMain` at **`1ccf920`** — the 17/12 nightly commit, 🔴 **no human work on top of it for
the first time in three days**.

⚠ **`MAP.md`'s first 130 lines are ~141 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **The `requirements-check` skill still cites "step 6a-bis"
of `org-status-check` for regenerating the Flows page, and no such step exists in that
file** — pre-existing documentation defect, reported for a **ninth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/17 -in:draft`, 50 requested | **8 estimated, 8 threads.** 🔑 **Two new 18/12 messages, both read in full**: the `LeadConversionTrigger` exception `1a288cddac3c3f36` **10:58:41Z**, and `R: Creazione Lead` `1a288f626fc78db5` **11:42:42Z** from `amministrazione@pienissimo.com`. The other six are the 17/12 threads already in the record |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito") after:2026/12/17`, summary view | **8 estimated, 0 further Pienissimo.** The only new non-Pienissimo hit is a **Jira** assignment on `VISION - VAPEITALIA / VI-22` 18/12 16:02:46Z — **another client, not opened** |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/17` | 🟢 **Two threads, one of them new: only the `LeadConversionTrigger` failure on 18/12.** 🟢 **No consent-flow notifications at all** — the first clear day since 14/12, against 253 on 16/12 and 13 across 14-15/12 |
| **Gmail** | `in:sent after:2026/12/17`, 30 requested | **1 thread, another client** — a 247.it brand-assignment exchange. 🔴 **Nothing Pienissimo was sent from this mailbox, and nothing from Elena Spini's either**: the 17/12 release mail had Aurel Mrruku in cc and would have been visible here, so **no ROMI mail reached the client on 18/12** |
| **Gmail** | attachments on `1a288f626fc78db5` | **Six**: `~WRD0001.jpg` (a Word artefact) and `image001-005.png`. ⚠ **Not opened** — the mail body is one sentence and names no defect, and the thread's earlier screenshots were already read on 17/12. 🔒 Nothing from them is recorded |
| **Drive** | `modifiedTime > '2026-12-17T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **40+ files, 0 Pienissimo.** All other clients — Vision (`Stima Task`, `VFL1_Stime_Epiche`, `Vision_Data_Dictionary_Salesforce`, `Integrazioni_Vision_Mulesoft_v0.1`), a `[ROMI-ZUCCHET]` 3CX transcript Aurel Mrruku shortcut at 12:24:33Z, ~30 Dazebox portal images, `Campi Oggetti, Flussi e Utenti Salesforce - **BE.MA** v2.xlsx` (the BE.MA twin of the Pienissimo file, **not** this project), and `[ROMI] Slide Team`. **None opened beyond the listing** |
| **Drive** | `(title contains 'Pienissimo'/'biglietti'/'referenti'/'Academy'/'preventiv'/'Richieste'/'Requests'/'omaggio'/'Mexal') and modifiedTime > 2026-12-17` | 🔴 **0 hits.** Neither `New Requests 16.12` nor the Fase 2 deck was touched. **Still no referenti file, no migration document, no training material, no omaggio specification, no list of the ~50 Academy customers, and no corrected contract** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Item not found"_.** **Tenth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group), `oldest` = watermark | **0 messages on 18/12.** 🔑 **But a re-read from 13:20Z on 17/12 was the decisive source of this run** — see Found #3 |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | **0 messages.** Silent since 18:43:31 CET on 17/12 |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **0 messages.** 🔒 The two 1Password vault links of 17/12 remain unfollowed and unrecorded beyond their existence |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) | 🔴 **0 messages.** ⚠ **Silent since 11/12** — seven days — and still no weekly status |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **The 17/12 nightly report, 22:55:58 CET, and nothing since.** 🔴 **No human has ever replied to a nightly report** — ten consecutive reports visible in this channel, zero replies |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-17`, by timestamp | **0 hits.** Re-run with `after:2026-12-16` returned the 5 known 17/12 hits, confirming the search path works |
| **Slack** | `slack_search_public_and_private` `from:<@U0B2WQ41HTQ> after:2026-12-17` (Elena Spini, any channel) | **11 hits, 0 Pienissimo.** All in the Sabia/Bellasalma/Favaro group DM — 3CX, Meta and a training slot for **another project** |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **120 days** |
| **Fathom** | `list_meetings created_after 2026-12-17T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-first consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-17T22:00:00Z` | 🔴 **0 commits.** `DevMain` still at `1ccf920`, the 17/12 nightly commit; the newest human commit is the 17/12 18:44:04+01:00 merge of PR #138 |
| **GitHub** | `pulls?state=all&sort=updated`, 8 rows | 🔴 **0 new pull requests and none open.** Newest is still #138, merged 17/12 17:44:05Z |
| **Repo** | `notes/` for `updated: 2026-12-18`; `ls notes/items` max-id | 🔑 **Nothing in the repository was dated 18/12 before this run.** Max existing id **456**; 🟢 **no new ids were needed this run — next free is still 457** |

## Found

1. 🔴🔑 **[LeadConversionTrigger failed a third time, two days after the second](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)**
   — **OI-447 updated.** `ApexApplication`, **18/12 10:58:41Z**, user **`005SW00000R9lJV`** —
   the same user as both 16/12 failures — Opportunity **`006SW00000esYLpYAM`**, the same
   `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `copyConvertedFields` line 108.
   🔴 **Nothing changed between the second failure and the third**: the handler was not
   opened, the user was not resolved, and the one query that names `005SW00000R9lJV` is now
   two days owed. 🔑 **Three failures, three days, three records, one user, one line of code,
   no action** — the only recurring production fault in this record where class, line and
   user are all known. ⚠ No client mail mentions a conversion failure.

2. 🟡🔑 **[The client closed the blocked Lead save themselves, and nobody knows how](../items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)**
   — **OI-442 updated.** `amministrazione@pienissimo.com`, **18/12 11:42:42Z**, replying to
   Elena Spini's two questions, in full: _"**Dovremmo aver risolto**"_. 🟢 **No tutor is
   stopped today**, 1d 23h after the report. 🔴 **Neither question was answered** — no tutor
   named, no record type, no cause, no remedy — and _"dovremmo"_ is conditional. ⚠ **ROMI did
   not fix it**: no commit, deploy or permission change stands between the report and the
   claim, and a client administrator cannot alter a validation rule, a layout or FLS in that
   org without a ROMI deploy. 🔴 **So either the demand was configuration the client could
   reach, or a tutor was handed the agent code and the defect is still there for the next
   one.** The item stays `open` and **unexplained**, and the cause that would separate the
   three agent-shaped faults of this week (OI-448, OI-452) is still unknown.

3. 🟢🔑 **[Correction: the ticket sends did recover on 17 December](../items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)**
   — **OI-449 and OI-456 corrected; MAP, INDEX, both trackers and both recaps amended.**
   🔑 **This record's 17/12 headline on the ticket sends was wrong and the evidence was in
   the same channel.** That sweep read the ROMI marketing group DM to **14:23:22 CET** — a
   message that reads like a closing line — and recorded _"at the end of the day email
   arrives and WhatsApp does not"_. The five newest messages in the channel reverse it:
   **14:31:22 _"email+whatspp arrivano"_** → 14:34:46 _"Se il test e ok fai attivare la V
   58"_ → 14:40:06 _"siamo al flusso 2 ora"_ → **14:46:30 _"arrivato tutto"_**, and the
   channel has been silent on it since. 🟢 **Failure to fix in two hours fifty-six minutes**,
   the fastest remedy in this record this month, with no regression reported on 18/12.
   ⚠ **The note's filename records the superseded 14:22 state**; it is kept because the id
   and its links are cited across MAP, INDEX, both trackers, both recaps and three trace
   notes, and the body now carries the correction with both dates. **A rename is a human
   call.**
   🔴 **Three things survive the correction**: _"perche esce spam mo?"_ at 14:31:11 is the
   only mention of deliverability anywhere in this record and nobody followed it up;
   **[the missing dialling prefixes](../items/OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md)**
   were **never addressed** — the sends recovered around them, so OI-450 is now invisible
   rather than fixed, and still unowned; and **nothing was ever sent to the client** saying
   the sends work, so a _"grossa urgenza"_ was resolved entirely inside a ROMI DM.
   🔑 **[The V58 activation instruction was also given](../items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)**
   at 14:34:46 CET with its condition met, and **nothing anywhere says it was carried out** —
   so the version labelled _"di test"_ may still be serving real customers. OI-456 is now a
   one-question item, answerable in the org in seconds.

4. 🟢 **No consent-flow notifications on 18 December.** The first clear day since 14/12,
   against **253** on 16/12 and 13 across 14-15/12 (OI-423). ⚠ **Absence of notifications is
   not evidence the flow was fixed** — nobody changed it, and no source says why the traffic
   stopped. Recorded as absence, not as remedy.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Three of this run's questions terminate in the
  org**: who `005SW00000R9lJV` is (OI-447), what actually changed to stop the Lead-save
  demand (OI-442), and whether flow V58 was activated (OI-456) — the last of which is a
  single lookup. `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`** and **no
  such step exists**, reported as a documentation defect for a **ninth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Thirteenth consecutive
  run.** **Forty-nine** items still sit in front of it, and the 17/12 finding stands
  unchanged: the build carries an order state (`Annullato`) and a tranche state (`Stornata`)
  that the register's state machines do not contain.
- **The six attachments on the client's reply were not opened.** The body is one sentence
  naming no defect, and this thread's earlier screenshots were read on 17/12. 🔒 Nothing from
  them is recorded.
- **The 1Password links were not followed.** 🔒 Their existence is recorded and nothing else.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged.
- **`JOURNAL.md` was not archived.** It holds **115** session entries against the protocol's
  _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **120 days**
  stale.
- **`OI-449`'s filename was not changed**, although its title is now contradicted by its own
  body. See Found #3.

## Still unreachable

- 🔴 **Who `005SW00000R9lJV` is**, three failures on. One query answers it (OI-447).
- 🔴 **What actually changed to stop the Lead-save demand** on 18 December, and whether the
  defect is still there for the next tutor (OI-442).
- 🔴 **Whether flow version 58 was ever activated** in production, and by whom (OI-456).
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence**, and therefore whether OI-404 is live in production (OI-448). **Fourteen days
  to the obligation**, and nobody has answered Fabrizio Paganelli since 17/12 09:44Z.
- **How many contacts have no dialling prefix**, and who owns normalising them (OI-450) —
  now harder to get attention for, because the sends work without it.
- **Why WhatsApp failed for two and a half hours on 17/12** and what fixed it; **whether any
  client recipient was in the 14:31 retest** or only ROMI numbers; and **whether the eleven
  templates are approved**, which Matteo Distaso still owns (OI-426, OI-449).
- **Why the consent notifications stopped** after 16/12, and **whether the 16,028-member
  `Cmap` campaign add was this org** (OI-423).
- **Confirmation of Sabatino Rinaldi's resignation from Pienissimo**, with an effective
  date, and **who maintains the WooCommerce plugin afterwards** (OI-455).
- **Which validation rule demands `Agente__c`**, and whether the 17/12 Contact delete
  rolled back (OI-452).
- **What `Account Personali` filters on**, and whether any Account satisfies it (OI-451).
- **The corrected CORSI contract retested**, and **the PPLUS corrections** — now a
  **fourth** day owed (OI-431).
- **The anomaly report**, asked for outright on 16/12 and unanswered for a **third** day
  (OI-446).
- **A second recipient on the production notifications** — owed since 11 December, now
  **seven days**, against four distinct unhandled fault classes.
