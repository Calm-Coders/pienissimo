---
id: trace-2026-12-07-nightly
type: reference
status: active
updated: 2026-12-07
watermark_used: 2026-12-04T22:00Z
external_watermark: 2026-12-07T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-07 nightly

**Watermark for the next `requirements-check` run: 2026-12-07T22:00Z, single
value.**

**Watermark used: 2026-12-04T22:00Z**, the `external_watermark` stated by
[the 04/12 nightly trace](Source%20trace%202026-12-04%20nightly.md), selected by
`updated:` frontmatter. Scheduled nightly run, executed 2026-12-07 ~21:45Z.
**Three days.**

🔑 **The headline reverses the last run's.** The 3 and 4 December sessions did
happen, were recorded, and reached the client in a single recap mail on 7 December.
🟢 **The ticket chain ran end to end in production, _"con esito positivo"_** — the
risk this record has carried since 3 August is superseded. 🔴 **And the run left
production records nobody owns, three days before a full data load.**

🟢 **Environment note.** The clone opened on **`main`** (two commits, config only)
with none of the knowledge layer in the working tree; `DevMain` did not exist
locally and needed `git fetch` first. **Forty-ninth run, same opening pattern.**
Working tree **clean** at start, `DevMain` at **`0376c61`**.

⚠ **`MAP.md`'s first 120 lines are ~110 KB**, not the read the protocol assumes; a
byte-capped slice was used instead. ⚠ **`MAP.md` still carries two
`## Where the project stands` headings** (lines 7 and ~1774); the new entry was
inserted after the **first** only. ⚠ **The `requirements-check` skill cites "step
6a-bis" of `org-status-check` for regenerating the Flows page, and no such step
exists in that file** — a pre-existing documentation inconsistency, reported, not
fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/04 -in:draft`, 50 requested | **9 threads, 1 in the window.** 🔑 **The recap mail** `1a251837bca62ecf`, Fabrizio Mastracci, **07/12 17:18:05Z**, `Pienissimo: Recap check Flusso Marketing e Formazione MKT 03-04/12` — **read in full**, the single most important source in this window. The other 8 are the already-held 04/12 material (migration mail, 9/12 invitation, 8/12 cancellation, CMS and Flow notices) |
| **Gmail** | `after:2026/12/04 (invito OR invitation OR "Meeting records" OR calendar OR formazione OR academy OR migrazione OR export OR biglietto OR omaggio OR scadenziario OR "nota di credito" OR pienissimo.com OR pienissimo.pro OR PEC OR "go-live" OR Appunti)` | **18 threads, 3 Pienissimo** — all already read. 🔴 **No Meet-records mail and no Gemini notes for any Pienissimo session on 3, 4 or 7 December**, while a ROMI-internal Vision call on 7/12 produced both within 45 minutes. The rest: Zucchet, 247, Vision, Jira, Daze, Mulesoft, ROMI internal |
| **Gmail** | participant and client-domain scan — `from:`/`to:`/`cc:` `pienissimo.com`, Rinaldi, Morgese, Paganelli, Distaso, Marmo, amministrazione, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, `pienissimo.pro` | **3 threads, 0 inbound.** 🔴 **No inbound client mail — a seventeenth day.** The 4/12 migration mail (which asked for corrections) and the 7/12 recap both still carry **one message each** |
| **Gmail** | `in:sent after:2026/12/04` | **0 threads.** ⚠ The recap was sent by Fabrizio Mastracci, so it reaches this account only via cc |
| **Gmail** | attachment metadata on `1a251837bca62ecf` | 🟢 **`ROMI_Guida-Marketing-Cloud-Next_2026-12.pdf`** — the Marketing Cloud operating guide, the first training artefact on record. ⚠ **Not opened**; name, type and delivery date are the findings |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` 1796421600 | 🔑 **1 message — Elena Spini's weekly status, 07/12 12:00 CET**, the first in that channel in **ten days** and the second richest source here. **Read in full** |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) | 🔑 **1 message, 07/12 14:40:07 CET** — the post-training request recap, carrying **two new constraints on the record type** and the field name `Nome Form Origine`. **Read in full** |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **11 messages, 07/12 09:16:17-18:54:58 CET, 0 Pienissimo** — all VFL1 and Vision. 🔴 **No OI-394 confirmation, a fifth day** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | 🔴 **0 messages** |
| **Slack** | `slack_read_channel D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages.** The `Nome form` request was never answered there; it moved into the client recap instead |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 04/12 nightly report, 22:05:23Z.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-04`, by time | **1 hit** — the 07/12 weekly status. No Life365 or other cross-project Pienissimo mention this window |
| **Slack** | `slack_search_public_and_private` filter-only, `is:thread after:2026-12-04`, DMs/group DMs/private | **20 results, 0 Pienissimo** — all the Vision/VapeItalia group DM (`C0CEYH06BEV`, community/SUPER MASTER visibility). Run because replies arrive long after the parent |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **109 days**. Re-read per the skill; ⚠ **the 3-4/12 recordings were not added to it** |
| **Drive** | `modifiedTime > '2026-12-04T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **9 files, 🟢 2 Pienissimo** — 🔑 **both training recordings, shared at 07/12 17:18:05Z**, the same moment as the mail: `[ROMI-PIENISSIMO] - Formazione Marketing (Modulo 1) - 2026/12/03 11:11 CET - Recording` (`1S7vCthm…`, 309 MB) and `(Modulo 2) - 2026/12/04 10:31 CET - Recording` (`1KZGaRkS…`, 290 MB), both owned by Fabrizio Mastracci. The rest: a ROMI-internal Vision call's recording and Gemini notes, a Mulesoft sheet. ⚠ **Not opened**: `Piano ferie/assenze Natale 2026` (personal data) |
| **Drive** | `(title contains 'Pienissimo'/'scadenziario'/'migrazione'/'formazione'/'biglietto'/'Marketing') and modifiedTime > 2026-11-25` | **17 files.** 🟢 The two recordings are the newest Pienissimo artefacts. 🔴 **Still no migration document and no training material in Drive** (the guide came by mail), and 🔴 **`Pienissimo_Offerta_Fase_2_V_4.1.pptx` is untouched since 26/11 11:42:08Z — an eleventh day** (OI-386) |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording linked in the mail | 🔴 **404: _"Requested entity was not found"_.** Link verified per the skill; **it is a sharing request to raise, not a source held** |
| **Fathom** | `list_meetings created_after 2026-12-04T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-fourth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-04T22:00:00Z`, `status` | 🟢 **1 commit — `0376c61`**, the PR #133 merge by `aureliii`, **07/12 11:09:06Z**. No new development commits. Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, plus `pulls/133`, its files, reviews and comments | 🟢 **PR #133 merged 07/12 11:09:07Z** by `aureliii`, merge commit `0376c61`, 2 files, +10/-0. 🔴 **`reviews: 0`, `review_comments: 0`, `comments: 0`** — three days open, then merged unreviewed. **No new PRs** |
| **Repo** | `force-app` tree scan for Flow metadata; `ls notes/items` max-id; `notes/traces` by `updated:` | 🔴 **No `flows/` directory and no `*.flow-meta.xml` anywhere in the project** — confirms the org-only state for OI-402. Max existing id **401**; **402-403 allocated here, next free is 404** |

## Found

1. 🟢 **[The 3 and 4 December sessions happened, were recorded and are documented](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)**
   — **OI-378 updated and _resolved_.** One mail, 07/12 17:18:05Z, documents three
   sessions: the 03/12 _Flusso Finale MKT_ production test, **Modulo 1** on 03/12
   (segments, promotional and transactional mail, sends by campaign and flow,
   performance) and **Modulo 2 + Q&A** on 04/12 (forms on the Lead, landing pages,
   automatic confirmation by flow, lead consultation and reports), with the
   Marketing Cloud guide attached. 🔑 **So the 04/12 "no trace at all" was a
   pipeline artefact, not a project failure** — the sessions ran on the dates last
   proposed. **Later evidence wins; the reversal is recorded with both dates.**

2. 🟢 **[The ticket lifecycle ran end to end in production and passed](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)**
   — **risk updated, severity high → medium.** _"test end-to-end in produzione del
   flusso biglietti (opportunità, preventivo firmato con DocuSign, ordine, pagamento
   della fattura, asset da "Ordinato" a "Disponibile", invio email di registrazione
   all'evento), con esito positivo"_. 🔑 **The exact chain tracked as unproven since
   3 August**, and precisely what Fabrizio Mastracci said on 02/12 nobody had
   watched. 🟢 Corroborated independently by the weekly status, and the documented
   reminder contract (15 mails, empty-interval drop, `Rinuncia`) was **confirmed by
   observation rather than by its author**. 🔴 **Not closed**: the proving recording
   404s, no transcript exists, one run only, the org was not opened, and check-in
   remains unobserved.

3. 🔴 **[The run left production records nobody owns](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)**
   — **OI-403, new.** Every stage named is a record written to the client's live
   org. 🔑 A direct consequence of the flow having **no test seam** — a successful
   rehearsal and a set of fake production records are the same event. 🔴 The
   client's **full** export loads into that org on **10-11/12**, resolving editions
   by product and date, on top of the 02/12 test edition and the unmapped product;
   production test orders were already found undeletable on 3 November; and the
   client is in the org on 14/12. ⚠ **No record, id, account or count is named
   anywhere**, and whether they were cleared is unrecorded.

4. 🔴 **[The ticket flow sender was changed in production with no source copy](../items/OI-402%20The%20ticket%20flow%20email%20sender%20was%20changed%20in%20production%20with%20no%20source%20copy.md)**
   — **OI-402, new.** _"nei flussi "Invio Richiesta conferma biglietto" e "Invio
   Biglietto assegnato" il mittente è stato cambiato da Giuliano Lanzetti a
   "Pienissimo Eventi" (info@mail.pienissimo.com)"_, agreed in the 03/12 session.
   🟢 **Right in substance** — Giuliano Lanzetti is the client's **resigned**
   commercial lead, so ticket mail was going out over a departed employee's name.
   🔴 **And `force-app/` holds no Flow metadata at all**, verified at `0376c61`, so
   there is no diff, reviewer or rollback, and ⚠ **which org is not stated**. 🔑 The
   org-only pattern is standing; what is new is that **an agreed client-facing
   behaviour change now sits in that gap**.

5. 🟢 **[The 3 December migration meeting is named, and the fallback has a cover](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)**
   — **OI-392 updated.** _"piano deciso il 3/12 con **Fabrizio P. ed Elisa**"_ — so
   the _"bocciato"_ was ROMI's 8-11/12 plan replaced in a working session with
   **Fabrizio Paganelli and Elisa Migliano**. 🔑 **The question five consecutive
   runs have carried is answered.** ⚠ Still no invitation, recording or notes for
   it, and _"deciso"_ is a softer account than _"bocciato"_ — the same event
   described twice by the same person, four days apart. 🟢 The full export is a
   **client capability limit** (_"il delta non riescono a farlo"_), making the
   invoicing freeze a consequence, not a choice. 🟢 **The 15/12 fallback has a
   mitigation at last** — _"se slitta si va al 15 e Aurel non c'è per qualche
   giorno, ci sarei io"_ — ⚠ **presence cover, not capability cover**: the import is
   Aurel Mrruku's named task in her own next-step list.

6. 🟢 **[PR #133 merged, and two constraints arrived after it](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)**
   — **OI-395 updated.** Merged 07/12 11:09:07Z as `0376c61` by `aureliii`, 🔴 with
   **zero reviews and zero comments**. 🟢 The record type has a **purpose** stated
   to the client at last — _"separata da Evento ed Edizione, per gli invii non
   legati ai biglietti"_ — first-hand in a client-facing document rather than
   second-hand. 🔴 **Two constraints arrived three hours after the merge**: _"senza
   campi obbligatori"_ and _"visibili solo da app Marketing"_, unchecked against the
   metadata, which also modifies `Full_Permission`. 🔴 No deployment record, no
   requirement id.

7. 🟢 **[Nome Form Origine is a written client commitment](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)**
   — **OI-401 updated.** The request was never answered in the DM; it was escalated
   into the client-facing recap, where it gained the **final name**, a **purpose**
   (form attribution) and a **mechanism** (a hidden field per form with a client-set
   preset value). 🔑 **The inference the 04/12 entry flagged was correct**, and the
   mail now states it. ⚠ The label changed between the two statements and nobody
   flagged it. 🔴 **Still unbuilt**, owner Aurel Mrruku, **no date**, and the API
   name is now a client-facing contract and still unstated.

8. 🟡 **[The marketing user creation is in writing, the scope still is not](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)**
   — **OI-397 updated.** _"Creazione dell'utenza Marketing per il team Pienissimo,
   richiesta al termine del Modulo 1, e invio del link di accesso"_. 🔑 **One user
   for the team**, singular — ⚠ a shared account, the arrangement ROMI refused in
   substance for the tutors on 3 November, **and nobody made that objection here**.
   🔴 The recap **does not mention the admin profile at all**, and Aurel Mrruku's
   two questions are unanswered a fourth day. ⚠ **The WhatsApp justification is
   contradicted by the same mail.**

9. 🟡 **[WhatsApp is a pending Meta verification, with an owner](../items/OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md)**
   — **OI-382 updated.** _"l'attivazione resta subordinata alla verifica del numero
   da parte di Meta sul Business Manager; Matteo Distaso si è preso in carico il
   recupero di un nuovo numero"_. 🔑 **"Not yet verified" is not the same claim as
   "blocked"** and nothing reconciles them — later evidence wins and both wordings
   are kept with their dates. 🟢 First named owner, first concrete action, first
   stated venue; 🔴 no date.

10. 🟡 **[The Academy send can go from Salesforce, conditionally](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)**
    — **OI-391 updated.** _"L'invio dei biglietti dell'Academy può partire da
    Salesforce se ci confermano quanto fatto finora."_ 🟢 **The first time anyone
    has said Salesforce**, which avoids the self-reinforcing Zoho outcome this item
    was raised for. 🔴 The condition names no artefact, approver or deadline, and it
    waits on a party that has not replied in seventeen days.

11. 🟡 **[The remaining estimate rose from 15 days to 20](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)**
    — **OI-388 updated.** _"Stima giornate a finire: 20 gg (con migrazione e
    scadenziario e note di credito)"_ — the first upward revision since the PEC. ⚠
    **Not like-for-like**: the 20 bundle the migration in and nothing states the
    split. 🔴 Mid-January to the client unchanged; still no code and no requirement
    id, a fifth run.

12. 🟡 **[The start date held, the silence did not break](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)**
    — **OI-387 updated.** 🟢 14/12 repeated unchanged, with the tutor verdict
    scheduled for the afternoon of the 11th. 🔴 **No inbound client mail a
    seventeenth day**, so the client has not accepted 10-11-14 December in writing.
    🔴 **Why the client never adopted is still unasked — a tenth day.**

13. 🔴 **[OI-394 is unconfirmed a fifth day](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)**
    — **OI-394 updated.** Anita Aga's DM carried 11 messages on 07/12, **none about
    Pienissimo**. 🔴 **Only 9 December is left** before a load that resolves editions
    by product and date, 8/12 being a holiday — and the fix is **two steps** while
    one was instructed. ⚠ It is tracked nowhere outside its note, including ROMI's
    own next-step list.

14. 🔴 **[The failing lead forms have no fix, and the client was trained on the pattern](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)**
    — **OI-399 updated.** No commit touches a flow, no further error notice, and
    neither the weekly status nor the client recap mentions the failure. ⚠ Silence
    is consistent with nobody submitting the forms, **not** with a fix. 🔴 **Modulo
    2 taught the client this exact mechanism as working**, so the defect now
    propagates by instruction.

15. 🟢 **[The reminder contract was demonstrated, and the sender changed](../flows/The%20ticket%20confirmation%20request%20flow.md)**
    — **flow note updated.** Three of the five documented exit conditions were
    confirmed by observation; the sending identity changed (→ OI-402).

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and
  step 6 of `org-status-check` was **not** run. 🔴 **This window holds six
  production facts the sweep could not verify**: the 3/12 test records (OI-403),
  the sender change and its sending authentication (OI-402), the merged record type
  against its two new constraints (OI-395), the edition mapping (OI-394), the
  duplicate rule behind the two flow failures (OI-399) and the marketing user's
  profile (OI-397). `requirements-check` is read-only on the org and nothing here
  authorises a production query.
- **The Flows page was not regenerated** although
  [a `notes/flows/` note changed](../flows/The%20ticket%20confirmation%20request%20flow.md).
  ⚠ The skill cites **step 6a-bis of `org-status-check`** for this and **no such
  step exists in that file** — reported as a documentation defect rather than
  invented here.
- **`drill-meeting` was not run.** Three sessions are now evidenced, and **none has
  a transcript, Gemini notes or any text artefact** — only two 300 MB videos and the
  recap mail. There is nothing drillable, and the end-to-end recording is a 404.
- **No meeting note was written.** The recap mail is a single second-hand summary of
  three sessions and **names no attendee**; writing per-meeting notes from it would
  invent participation. The facts are recorded in the items and the risk instead.
- **No Apex test class was written or proposed.** Standing instruction. OI-64,
  OI-66 and [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ A 14 December go-live and a 20-day
  remaining estimate still contain no test allowance.
- **The requirement register was not touched — stays v1.6.** 🔴 **Fifth consecutive
  run.** Eight items now sit in front of a client-committed go-live with no
  requirement id: the scadenziario (OI-388), the credit note (OI-389), the ~50-ticket
  remedy (OI-400), the Campaign record type (OI-395, **now merged**), the public
  lead-capture stack (OI-398), the requested Lead field (OI-401), the production
  sender change (OI-402) and the test-record cleanup (OI-403). `AGENTS.md` forbids
  restructuring the register from a note, so this needs a person.
- **The canvas was not updated.** Not this run's to write — but ⚠ **the two new
  recordings were not added to it by anyone**, and it is 109 days stale.

## Still unreachable

- **The 03/12 end-to-end recording** — `drive.google.com/file/d/1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`,
  Drive returns _"Requested entity was not found"_. **Ask Fabrizio Mastracci to
  share it**; it is the only artefact that would evidence the lifecycle run.
- **A transcript or notes for any of the three sessions**, and **who attended
  each**.
- **An inventory of the records the 3 December run created** (OI-403), and whether
  they were cleared.
- **The client's acceptance of 10-11-14 December** — a third day on the migration
  mail, and no inbound client mail for seventeen.
- **Which org the sender change was made in**, and whether
  `info@mail.pienissimo.com` is authenticated for sending and read by anyone
  (OI-402).
- **Whether the merged `Marketing` record type meets the two constraints** stated
  after the merge (OI-395), and when it is deployed.
- **The API name and length of `Nome Form Origine`** (OI-401).
- **Whether Anita Aga restored the edition mapping** (OI-394) — a fifth day.
- **The identity, email, scope and org of the marketing admin user** (OI-397), and
  whether it is one shared account.
- **What _"quanto fatto finora"_ means for the Academy send, and who confirms it**
  (OI-391).
- **The split of the 20-day estimate** between the migration and the scadenziario
  work (OI-388).
- **What was said in the 3/12 migration meeting** beyond the plan itself.
- **Which duplicate rule blocks Lead creation** (OI-399).
- **A count and a day for OI-390's mass update to `Utilizzato`**, between the 11th
  and Aurel Mrruku's leave on the 15th.
- **The derivation of "circa 50"** (OI-400).
- **Why the client never adopted the platform** — a **tenth** day; nobody has asked
  them.
- **The PEC of 17 November and ROMI's reply as sent** — still not in this mailbox, a
  **seventeenth** day. Ask Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the
  PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's
  new case is** (raised by telephone 2/12); **an answer on `fatturato` vs
  `incassato`**, asked twice on 30/11.
- **The Academy's actual dates** — 18-20 or 19-21 January (OI-391).
- **Who "Cristian" is**; **who created fields and changed a layout in Prod without
  telling anyone** (13/11).
- **ROMI's training record against the 20 contractual hours** — now two modules and
  a Q&A delivered and nothing counts them; whether the 19/11 test pack was ever
  sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a seventeenth
  day.
- **Whether the Fase 2 deck gets corrected** (OI-386) — an **eleventh** day.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230)
  — a twentieth window.
- **The picklist workbook** (OI-265, **forty-fourth day**).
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

- **2 new item ids — [OI-402](../items/OI-402%20The%20ticket%20flow%20email%20sender%20was%20changed%20in%20production%20with%20no%20source%20copy.md)
  and [OI-403](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md).
  Next free is 404.**
- **11 item notes updated** (`updated:` bumped to 2026-12-07): **OI-378** (→
  **resolved**), **OI-382**, **OI-387**, **OI-388**, **OI-391**, **OI-392**,
  **OI-394**, **OI-395**, **OI-397**, **OI-399**, **OI-401**; plus
  [the ticket-lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)
  (**severity high → medium**) and
  [the ticket confirmation request flow](../flows/The%20ticket%20confirmation%20request%20flow.md).
  **One status change (OI-378) and one severity change (the risk).**
- **No new meeting note and no transcript** — see *Not done*.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 12 rows amended, 2 added, this trace row. Note count **679 → 682**.
- **`meetings/open-items.md` and `.it.md`** — regenerated rows for the 11 touched
  items with last-touched bumped to 2026-12-07, **#378 marked resolved**, and **2
  new rows each** (#402, #403).
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in
  both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — eight unregistered items now
  sit in front of a client-committed go-live.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Five
  deliberate omissions: the **client recipients' individual email addresses** in the
  recap mail (names only, and the two client domain addresses that appear —
  `info@mail.pienissimo.com` as a *system sending identity* and the role mailbox —
  are recorded as configuration, not as personal contacts); the **marketing user's
  identity and email**, which do not appear anyway; the **ROMI holiday-plan sheet**,
  not opened; the **Marketing Cloud guide PDF**, not opened; and the **Zucchet,
  Vision, VFL1, Mulesoft, Daze, Jira and 247 thread contents** (other clients).
  ⚠ The Drive file ids and the flow names recorded here are **identifiers from
  notifications and a recap mail, not credentials**.
