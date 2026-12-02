---
id: trace-2026-12-02-nightly
type: reference
status: active
updated: 2026-12-02
watermark_used: 2026-12-01T22:00Z
external_watermark: 2026-12-02T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-02 nightly

**Watermark for the next `requirements-check` run: 2026-12-02T22:00Z, single
value.**

**Watermark used: 2026-12-01T22:00Z**, the `external_watermark` stated by
[the 01/12 nightly trace](Source%20trace%202026-12-01%20nightly.md), selected by
`updated:` frontmatter. Scheduled nightly run, executed 2026-12-02 ~21:50Z.
**One day.**

🔑 **The headline: the richest window since the 30 November call, and it came from
one ROMI-internal meeting plus the DM traffic after it.** The 2 December pre-flow
call happened, was recorded, and produced the first client-side acceptance of a
date since the PEC, the first concrete migration window ROMI has ever proposed,
the answer to OI-390, an undocumented production constraint, and a production data
change that is still only half done. 🔴 **And it produced none of the things the
project is waiting for**: no new start date, no training invitations, no commits,
no client mail.

🟢 **Environment note.** The clone opened on **`main`** (two commits, config only)
with none of the knowledge layer in the working tree; `DevMain` did not exist
locally and `git checkout DevMain` needed a `git fetch --all` first. **Forty-sixth
run, same opening pattern.** Working tree **clean** at start, `DevMain` at
**`6c0f40d`**.

⚠ **`MAP.md`'s first 120 lines are ~107 KB**, not the read the protocol assumes.
The head was taken as a **per-line 220-character slice of the first 14 lines**
instead. ⚠ **`MAP.md` still carries two `## Where the project stands` headings**
(lines 7 and ~1770); the new entry was inserted after the **first** only.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/01 -in:draft`, 50 requested | **3 threads, 2 in the window** — 🔑 **the Google Meet records mail** for `PIENISSIMO - Interna Pre-Flusso MKT` (`1a236af54dbd5c71`, 02/12 **12:16:29Z**) and the **updated invitation** moving the call from 12:00 to **12:15-13:00** (`1a2365a68817004b`, 10:43:44Z). Both **read in full**. The third is the 01/12 cancellation, already held |
| **Gmail** | `after:2026/12/01 (pienissimo.com OR pienissimo.pro OR "ROMI-PIENISSIMO" OR kreosoft OR mexal OR scadenziario OR biglietto OR PEC OR contestazione OR "nota di credito" OR migrazione OR perimetro OR importazione OR formazione)` | **4 threads, 0 Pienissimo.** All other projects: IUAD Gemini notes, Zucchet/ZCT invoicing, DF Solutions 3CX, Life365 production credentials |
| **Gmail** | `after:2026/12/01` by participant address and client domain — Rinaldi, Paganelli, Morgese, Marmo, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, `pienissimo.com`, `pienissimo.pro` | 🔴 **Empty result. No inbound client mail at all — a twelfth day.** The 30/11 recap mail, which invited corrections and asked for the migration windows, is **still unanswered** |
| **Gmail** | `after:2026/12/01 (invito OR invitation OR calendar OR formazione OR academy OR "pec.it" OR raccomandata OR diffida OR "messa in mora" OR legale OR avvocato OR "data di avvio" OR "nuova migrazione" OR asset OR disponibile OR "nota credito")` | **18 threads, 2 Pienissimo** — the same invitation and cancellation. 🔴 **Still no invitation for the 3/12 or 4/12 training**, a third day — ⚠ while Elena Spini sent **three** Zucchet invitations and **one** cancellation the same day, so the absence is not an absence of activity. 🔴 **The PEC of 17 November and ROMI's reply are still not in this mailbox, a twelfth day** |
| **Gmail** | `in:sent after:2026/12/01` | **3 threads, 0 Pienissimo** — all 247.it. **No Pienissimo mail was sent from this account in the window** |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` 1796162400 | 🔴 **0 messages.** Silent since the 27/11 weekly status |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | 🔑 **15 messages, 16:12:59-16:49:52 CET — the single richest source in this window.** The migration proposal, Fabrizio Paganelli's meeting request, **the OI-390 answer**, and the Elisa Migliano phone call. **Read in full**, plus its one thread |
| **Slack** | `slack_read_thread D0B5QHS2T7H 1796225900.749499` | **1 reply** — Aurel Mrruku, _"digli di no"_, on Elisa Migliano's unnamed new case |
| **Slack** | `slack_read_channel D0C2EN890P7` (Fabrizio Mastracci DM, **surfaced this run**) | 🔑 **7 messages, 17:17:21-17:36:18 CET** — the campaign record type question, the _edizione_ + parent _evento_ rule, and the written warning about the edition overlap. **This conversation had not been swept before** |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM, **surfaced this run**) | 🔑 **8 messages** — the product code and _"per tu shtuar Pienissimo Live 2027 neser"_ at 12:49-12:50, order-value checks at 10:46-11:08, a VFL1 Jira link at 15:29. **This conversation had not been swept before** |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) | 🔴 **0 new messages** |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | 🔴 **0 messages in the window.** My own 01/12 report was posted **21:52:54Z**, just below the watermark. 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_read_channel D0CEWML860G` (Davide Losco DM) | 🔴 **0 new messages.** The Anita Aga reallocation thread is unchanged since 27/11, so the escalation path Aurel Mrruku named himself is still unused |
| **Slack** | `slack_search_public_and_private` `pienissimo` · `migrazione` · `scadenziario` · `Pienissimo Live`, each `after:2026-12-01`, by time | **`pienissimo` 3 hits** (the Elena DM, **the Anita Aga DM — which is how that conversation was found**, and a Calendar bot date header); **`migrazione` 1** (the Elena DM); **`scadenziario` 0**; **`Pienissimo Live`** surfaced the Mastracci DM |
| **Slack** | `slack_search_public_and_private` filter-only, `is:thread after:2026-12-01`, DMs and group DMs | **20 results, 2 Pienissimo** (both already held — the Elisa Migliano thread). The rest Vision/`IntegrationLog__c`, Zucchet messaging-session and VI-214 notification threads. Run because replies arrive long after the parent |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **104 days**. Re-read per the skill |
| **Drive** | `modifiedTime > '2026-12-01T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **22 files, 3 Pienissimo** — the **transcript**, its **shortcut** and its **folder**. The rest Vision/Magento, 247, IUAD and VFL1 Gemini notes, Zucchet. ⚠ **Not opened**: `Piano ferie/assenze Natale 2026` (personal data, another project's) and a **software-engineer CV** uploaded to Aurel Mrruku's Drive at 14:13 (personal data, recruitment, no stated connection to this project) |
| **Drive** | `(title contains 'Pienissimo'/'scadenziario'/'nota di credito'/'migrazione'/'Fase'/'formazione') and modifiedTime > watermark` | **3 files — the same transcript, shortcut and folder.** So **`Pienissimo_Offerta_Fase_2_V_4.1.pptx` was not touched after 26/11 11:43:11Z — a sixth day** (OI-386), and **no training material was created or edited** despite the call deciding to recycle another client's guide |
| **Drive** | `parentId = '1MfNU2gArI-v_QGvWdK_UQUNnLeaTyr28'` (the meeting folder) | **1 file — the transcript shortcut only.** 🔴 **No Gemini notes document for this call**, while the IUAD and VFL1 calls of the same morning each produced one. The Meet mail's "Document" link resolves to no separate artefact in Drive |
| **Drive** | `read_file_content 1fXJ6F_mfqcSrAEFTI_oryHlA79wpZT-32gKeVC2mwME` | **55,127 characters / ~14k tokens.** Exceeded the tool's single-response limit; extracted to the scratchpad and **read in three ordered chunks, once**, per `drill-meeting` step 2. Verified complete: ends on the sign-off and _"La riunione è terminata dopo 00:56:36"_ |
| **Fathom** | `list_meetings created_after 2026-12-01T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-first consecutive run.** Every meeting on this project is recorded by Google Meet now; Fathom has stopped being a source |
| **Git** | `fetch --all`, `log --all --since 2026-12-01T22:00:00Z`, `status` | 🔴 **0 commits in the window** on any branch. Tree **clean** at start |
| **GitHub** | `gh api repos/Calm-Coders/pienissimo/pulls?state=all&sort=updated` | 🔴 **0 pull requests created or updated in the window.** Newest activity is still 27/11 |
| **Repo** | `JOURNAL.md` head, `MAP.md` head slice, `ls notes/items` max-id scan | Watermark and state confirmed. Max existing id **392**; **four allocated this run, next free is 397** |

## Found

1. 🔑 **[The 2 December internal pre-flow call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md)**
   — **drilled from the full transcript**, 55 KB / ~14k tokens, read once in three
   chunks. ROMI-internal, 12:15-13:00 CET, 00:56:36: Elena Spini, Aurel Mrruku,
   Fabrizio Mastracci, no client. ⚠ The slot was **moved from 12:00**, and ⚠ this
   is the meeting the 01/12 cancellation pointed at — **the inference recorded then
   is confirmed by the call's own purpose**, though 12:15 is still not "mattina".
   🔴 **No Gemini notes**, uniquely among the day's four ROMI calls.

2. 🟢🔑 **[Mid-January is confirmed by the client side](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)**
   — **OI-388 and OI-389 updated.** Elena Spini, last six minutes: _"mi ha scritto
   **Angelo**, ha parlato con **Daniela** Aurel. Abbiamo l'ok per fare quello che
   abbiamo detto, quindi scadenziario … per **metà gennaio**, idealmente"_ · _"è
   **confermato anche da Daniela**"_. 🟢 **The first client-side acceptance of a
   date since the PEC**, and it closes the standing question of whether Angelo
   Pastorelli accepted the estimate. 🟡 **It also loosens it** — the 30/11 internal
   call said _"entro il 10 di gennaio"_. ⚠ **Entirely second-hand**: neither the
   message nor the Morgese conversation is in any source this account can reach,
   and the word _"idealmente"_ is Elena Spini's.

3. 🔑 **[The migration finally has a window, and the client asked for the meeting](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)**
   — **OI-392 updated.** Fabrizio Paganelli requested a **3/12 migration meeting**
   (Elena Spini, DM 16:12:59) — the first client-initiated movement since the 25/11
   request. ROMI's proposal, written 16:13:35 and agreed by Aurel Mrruku 16:17:10:
   **dati pronti 8/12 · fermo 9-10 · attivi dall'11**, delta preferred. **Elena
   Spini goes alone.** Sequence fixed: marketing test first, dates after. ⚠ **8/12
   is a public holiday on both sides** and it is the day the data is due. 🔴 Aurel
   Mrruku **on leave 15-18/12** (corrected on this call), and it is **the third
   migration run**.

4. 🔑 **[The edition mapping refuses a product already on an active edition in the same dates](../items/OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)**
   — **OI-393, new.** Three failed saves in production, ~40 minutes of a 56-minute
   call, with the technical lead present. Restated in writing to Fabrizio Mastracci
   the same evening as a warning before the training. ⚠ Attested by behaviour and
   by Aurel Mrruku's explanation of it, **not read off the metadata**. 🔑 Elena
   Spini drew the adoption conclusion herself: _"**come potevo fare sta roba da
   sola?**"_

5. 🔴 **[A live product is unmapped in production and the restore is one Slack message](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)**
   — **OI-394, new.** Aurel Mrruku → Anita Aga, 12:49:35 the product code,
   12:50:05 _"per tu shtuar Pienissimo Live 2027 neser"_. 🔴 **No verification step
   asked for**, due on the day of the demo, and ⚠ **the overlap rule will refuse
   the re-add until the test edition is retired or re-dated first** — which nobody
   said. ⚠ The call and the DM name **two different editions**.

6. 🔴 **[The campaign record type for the training was never settled](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)**
   — **OI-395, new.** Asked 17:17:21, deferred to Elena Spini 17:35:32 (_"non so
   come hanno deciso"_), **never answered in any source read**, fifteen hours before
   the session Fabrizio Mastracci runs alone. 🟢 One thing settled there: an
   _edizione_ campaign must always be linked to a parent _evento_ campaign.

7. 🔴 **[Production layouts are shared between the two apps](../items/OI-396%20Marketing%20layout%20changes%20in%20production%20propagate%20to%20the%20Sales%20app.md)**
   — **OI-396, new.** _"ogni volta che mi cambi il layout in produzione … mi cambi
   il layout anche su l'altra app"_; four remedies offered, none chosen; `data
   evento` and `data invio biglietto` not mandatory, and the second is _"la data
   dove parte tutto"_. ⚠ **This does NOT answer the 13 November question** of who
   made unannounced Prod changes — no date was given and the pattern described is
   recurring, not a single event.

8. 🟢 **[OI-390 answered after three days](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)**
   — **OI-390 updated.** Not on the call — in the DM at 16:41-16:47. The remedy was
   always a script setting past-edition assets to **`Utilizzato`**, due **after the
   event**, never run because _"non siamo andati live … hanno deciso di bloccare
   tutto"_. Elena Spini recalled it identically and independently. ⚠ From memory,
   with Aurel Mrruku's own caveat _"devo verificare nelle riunioni"_. 🔴 **No
   script, no count, no date**, and it must run **before** the 8-11/12 load, not
   after — a point neither participant made. **Status stays `open`.**

9. 🔴 **[The 3 December demo is an unobserved end-to-end flow in production](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)**
   — **the lifecycle risk note updated** (first update since 25/08). Fabrizio
   Mastracci: _"**noi stiamo di fatto andando a far vedere un giro completo che
   sappiamo che funziona, ma non l'abbiamo mai visto**"_. He asked for fallback
   test records and **Aurel Mrruku refused on mechanism** — the chain account →
   order census → order → asset → event is mandatory, so the flow has **no test
   seam**. 🟢 Email dispatch is allow-listed in production.

10. 🟡 **[Anita Aga is working both projects at once](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)**
    — **OI-384 updated.** Pienissimo and the other project in the same DM thread on
    the same day, and named on the call for the January build (_"posso iniziare con
    **Anita**"_). 🟡 The contradiction resolves the expensive way. 🔴 Still nothing
    formal, and her first Pienissimo task since the move is a production data change
    with no verification step.

11. 🔑 **[The first evidence of why the client never adopted the platform](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)**
    — **OI-387 updated.** The call opened on _"ci hanno chiesto di fare eh noi la
    campagna, l'edizione, la mappatura"_ and then demonstrated why. ⚠ **Evidence,
    not an explanation** — nobody has asked the client, a sixth day. 🔴 **The new
    start date still does not exist**, a fifth day, and **development still has not
    started**: Aurel Mrruku asked twice and was deferred twice.

12. 🟡 **[The 3/12 and 4/12 sessions are planned in detail and still uninvited](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)**
    — **OI-378 updated.** 3/12 **10:30-11:30 CET** is a live production flow demo;
    Elena Spini leaves before the training, Aurel Mrruku is unavailable throughout,
    Fabrizio Mastracci runs it alone and will record it. **Training material
    decided** — recycle another client's guide with the brand marks removed — ⚠ the
    other client is deliberately not named, and 🔴 **this is not the scaletta**, a
    thirteenth window. 🔴 **The invitations are still unsent, a third day.**

13. ⚠ **An unrecorded inbound client request.** Elena Spini, DM 16:38:20: _"e mi ha
    appena chiamato **Elisa** con un altro dei loro casi"_; Aurel Mrruku: _"digli di
    no"_. 🔴 **The content is in no source** — it arrived by telephone. Recorded in
    OI-387 as a pattern, not folded into a note of its own, because nothing is known
    about what was asked.

14. ⚠ **Cross-project observation, recorded here and folded into no note.** A
    **software-engineer CV** was uploaded to Aurel Mrruku's Drive at **14:13:22Z**
    on 2 December. ⚠ **Not opened** and the person is not named: personal data and
    recruitment. It is **not evidence about this project's staffing** — no source
    connects it to Pienissimo — and it was deliberately kept out of OI-349 and
    OI-384.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and
  step 6 of `org-status-check` was **not** run. 🔴 **This window is the worst one
  yet for that**, because it contains **three production facts the sweep could have
  verified and did not**: the unmapped edition mapping (OI-394), the shared layout
  and its two missing mandatory flags (OI-396), and the population of Disponibile
  assets (OI-390). The sweep is read-only on the org by default and nothing in
  `requirements-check` authorises a production query.
- **No `notes/flows/` note changed**, so step 6a-bis was not triggered. ⚠ Arguably
  the edition-mapping constraint belongs in a flow note; it was written as an item
  because it is an open question about enforcement, not a documented flow.
- **No Apex test class was written or proposed.** Standing instruction. OI-64,
  OI-66 and [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ The mid-January commitment still contains
  no test allowance.
- **The requirement register was not touched — stays v1.6.** 🔴 **Still the largest
  single gap in the record, and worse this run than last**: the scadenziario
  (OI-388) and the credit-note object (OI-389) now carry a **client-confirmed
  delivery date** and still have no requirement id, no acceptance criteria and no
  entry in either prose document. `AGENTS.md` forbids restructuring the register
  from a note, so this needs a person. **Third consecutive run.**
- **No per-meeting recap in `meetings/results/`.** The call was ROMI-internal, and
  the convention in this vault is that internal calls get a `notes/meetings/` note
  only — the 30/11 internal call was handled the same way.

## Still unreachable

- **A new start date** — a fifth day. The migration now has a proposed window, but
  the date the client begins working in Salesforce does not exist.
- **Angelo Pastorelli's message confirming mid-January**, and what was said on his
  call with Daniela Morgese. Both reached the record only through Elena Spini.
- **Whether the client accepts 8-11 December.** It goes to Fabrizio Paganelli on
  3/12; the proposal exists only in a ROMI DM.
- **The updated invitations for 3/12 and 4/12** — a third day.
- **What Elisa Migliano's new case is** — raised by telephone on 2/12.
- **Fabrizio Mastracci's scaletta** — a **thirteenth** window.
- **The PEC of 17 November and ROMI's reply as sent** — still not in this mailbox,
  a **twelfth** day. Ask Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the
  PEC mailbox copy.
- **An answer on `fatturato` vs `incassato`** — Aurel Mrruku asked twice on 30/11.
- **A count for OI-390**, and the verification Aurel Mrruku set himself in the
  meeting records.
- **Why the client never adopted the platform** — OI-393 is now evidence toward it,
  but nobody has asked them. A sixth day.
- **The Academy's actual dates** — 18-20 or 19-21 January, contradicted inside one
  call (OI-391).
- **Who "Cristian" is**, floated as possibly needed on the flow call.
- **Who created fields and changed a layout in Prod without telling anyone** (raised
  13/11) — ⚠ **OI-396 is adjacent evidence and does not answer it**.
- **ROMI's training record** against the 20 contractual hours; whether the 19/11
  test pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a twelfth
  day.
- **Whether the Fase 2 deck gets corrected** (OI-386) — a **sixth** day, and now
  inconsistent with mid-January as well as with 10 January.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** —
  unmentioned for a fifteenth window (OI-230).
- **The picklist workbook** (OI-265, **thirty-ninth day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and
  the catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363); the exact boundaries of Mexal's nightly maintenance
  window (OI-334); whether the six tutors completed MFA/passkey enrolment (OI-300);
  the contract with the missing third signature (OI-336); whether `numero tranche`
  and `tipo biglietto` are now defined per article (OI-329); the corrected mail to
  the client replacing the 11/11 approval (OI-352).
- **The twelve `PLUS_B` values** · **what `lead-web-to-lead (2).html` is** ·
  **whether the standing 30/07 marketing follow-up notes exist at all**.

## Written back

- **4 new item ids — [OI-393](../items/OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md),
  [OI-394](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md),
  [OI-395](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md),
  [OI-396](../items/OI-396%20Marketing%20layout%20changes%20in%20production%20propagate%20to%20the%20Sales%20app.md).
  Next free is 397.**
- **1 new meeting note** —
  [2026-12-02 INTERNA Pre-Flusso MKT](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md).
- **1 transcript preserved** —
  `meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md` (55 KB, verbatim,
  verified complete).
- **7 notes updated** (`updated:` bumped to 2026-12-02): **OI-378**, **OI-384**,
  **OI-387**, **OI-388**, **OI-389**, **OI-390**, **OI-392**, plus
  [the ticket-lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)
  — its first update since 25 August. **No status changes.**
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 2 item rows amended, 4 item rows added, 1 meeting row, this trace
  row. Note count **667 → 673**.
- **`meetings/open-items.md` and `.it.md`** — **7 regenerated rows each** (#378,
  #384, #387, #388, #389, #390, #392) with last-touched bumped, and **4 new rows
  each** (#393-#396).
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in
  both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — the run's largest deliberate
  omission, for a third consecutive run, and now with a client-confirmed date
  attached to both unregistered scenarios.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Five
  deliberate omissions: the **product code** Aurel Mrruku sent Anita Aga and the
  other codes and the category value spoken on the call (he began to ask the prices
  and stopped — _"Meglio che non facciamo"_); **the other client named** as the
  source of the recycled training material; the **ROMI holiday-plan sheet**; the
  **software-engineer CV** uploaded on 2/12, not opened and the person not named;
  and the **Zucchet, Life365, IUAD, VFL1 and 247 thread contents** (other clients).
