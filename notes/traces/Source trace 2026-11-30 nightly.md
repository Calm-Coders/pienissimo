---
id: trace-2026-11-30-nightly
type: reference
status: active
updated: 2026-11-30
watermark_used: 2026-11-27T22:00Z
external_watermark: 2026-11-30T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-11-30 nightly

**Watermark for the next `requirements-check` run: 2026-11-30T22:00Z, single
value.**

**Watermark used: 2026-11-27T22:00Z**, the `external_watermark` stated by
[the 27/11 nightly trace](Source%20trace%202026-11-27%20nightly.md), selected by
`updated:` frontmatter. Scheduled nightly run, executed 2026-11-30 ~21:50Z.
**Three days** — Friday evening to Monday, with no run on 28 or 29 November.

🔑 **The headline: the call happened, and it did what six weeks of record-keeping
could not.** The 30 November perimeter call ran 1h29m, validated both residual
scenarios, ruled two ROMI-proposed designs out of scope, produced the project's
first estimate since the PEC — **15 days, "entro il 10 di gennaio"** — and
extracted the sentence that changes the project's position: **the client says
adoption can start without them.** ROMI confirmed the whole thing to Pienissimo in
writing at 17:03:12Z. 🔴 **And it still did not produce a new start date.**

🟢 **Environment note.** The clone opened on **`main`** (two commits, config only)
with none of the knowledge layer in the working tree; `DevMain` did not exist
locally and `git checkout DevMain` needed a `git fetch origin DevMain` first.
**Forty-fourth run, same opening pattern.** Working tree **clean** at start,
`DevMain` at **`bcdf986`**.

⚠ **`MAP.md`'s first 130 lines are ~104 KB**, not the ~120-line read the read
protocol assumes. The head was taken as a **2.5 KB byte slice** plus a line-start
scan instead. ⚠ **`MAP.md` carries two `## Where the project stands` headings**
(lines 7 and ~1762); the new entry was inserted after the **first** only.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/11/27 -in:draft`, 50 requested | 🔑 **3 threads, 1 decisive** — **the client-facing recap of the 30/11 call** (`1a22d694d9acad23`, Elena Spini → Daniela Morgese, Sabatino Rinaldi, Fabrizio Paganelli, `amministrazione@`, Rebecca Marmo, cc Angelo Pastorelli, Andrea Galotto, Aurel Mrruku, **30/11 17:03:12Z**), **read in full**; the 2/12 internal pre-flow invitation; a Salesforce security-token notice (⚠ not opened beyond the subject, and nothing copied) |
| **Gmail** | `after:2026/11/27 (pienissimo.com OR pienissimo.pro OR "ROMI-PIENISSIMO" OR kreosoft OR mexal OR scadenziario OR biglietto OR PEC OR contestazione OR "nota di credito" OR migrazione OR perimetro OR importazione)` | **6 threads, 1 Pienissimo** — the same recap. The rest Zucchet/ZCT invoicing, Life365 production credentials, Permo/DVM article images, a Gemini notes mail — **all other projects** |
| **Gmail** | `after:2026/11/27` by participant address and client domain — Rinaldi, Paganelli, Morgese, Marmo, `amministrazione@pienissimo.com`, Migliano, Montesi, Merendi, Parmeggiani | 🔴 **1 thread, and it is ROMI's own.** **No inbound client mail in the window at all — a tenth day.** The client has not replied to the recap, which explicitly invites corrections |
| **Gmail** | `after:2026/11/27 (pec.it OR raccomandata OR legale OR avvocato OR "art. 1454" OR "messa in mora" OR diffida OR inadempimento OR "nuova migrazione" OR "importazione dei dati" OR "data di avvio" OR training OR formazione)` | **5 threads, 1 Pienissimo** — the recap again. 🔴 **The PEC of 17 November and ROMI's reply are still not in this mailbox, a tenth day** |
| **Gmail** | `get_thread 1a22cd4b2ab58053` — Gemini notes, `Romi tech-planning settimanale` 30/11, **read in full** | ⚠ **ROMI-internal, cross-project, Pienissimo not named.** One item bears on [OI-343](../items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md): Angelo Pastorelli ruled that **the blueprint is the formal project perimeter**, that later change requests are extra, and that the process needs review with decision-makers, a PDF and a **signed approval**. **Recorded here only; Pienissimo was not mentioned**, so it is not folded into OI-343 as evidence about this project |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` 1795903200 | 🔴 **0 messages.** ⚠ A first read used `1795989600` (29/11 22:00Z) by mistake and was **re-run** with the correct watermark; both returned nothing. **No channel post about the call at all** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | 🔑 **THE SECOND FINDING. 19 messages**, 30/11 11:30-16:48 CET — the internal meeting link, **the release sequence**, _"potra anche essere Gennaio"_, and **the production defect** → **OI-390**, OI-380, OI-388, OI-389, OI-392 |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) | 🔴 **0 new messages** |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | 🔴 **0 messages in the window.** **No human has ever replied to a nightly report** |
| **Slack** | `slack_read_channel D0CEWML860G` (Davide Losco DM) | 🔴 **0 new messages.** The Anita Aga reallocation thread is unchanged since 27/11 |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-11-27`, by time | ⚠ **1 result, a Google Calendar bot date header.** The semantic search **missed the DM thread its own keyword searches found** — recorded because it means a single project-name search is not a sufficient sweep |
| **Slack** | `slack_search_public_and_private` `scadenziario` · `migrazione` · `asset` (`is:dm`), each `after:2026-11-27`, with context | 🔑 **The DM thread, from three directions** — the sequence, the January slip, and the Disponibile defect. All in `D0B5QHS2T7H` |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **102 days**. Re-read per the skill |
| **Drive** | `modifiedTime > '2026-11-27T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | 🔑 **26 files, 5 Pienissimo** — **the two transcripts**, their shortcut folders, and nothing else of the project's. The rest Daze ×11, `Romi tech-planning` notes + recording, a Magento mapping sheet, a price-list sheet, `[ROMI] Slide Team`, `Piano ferie/assenze Natale 2026` — **all other projects or ROMI HR** (⚠ the holiday sheet was **not opened**: personal data, and not this project) |
| **Drive** | `read_file_content 1dHcOp4V2WUu32gqV3Xvm11npJkn28sIY_zJxz7dncXw` | 🔑 **The client call transcript, 103,230 chars.** Exceeded the tool's inline limit, was spooled to a file and **read in four ordered chunks, once** per `drill-meeting` §2. Ends with a sign-off — **complete** |
| **Drive** | `read_file_content 1p1peY2i4_L37WTcyxYsN-m_QItDHaPnUWDTdT44O3kw` | 🔑 **The internal call transcript, ~19 KB**, read in full. Complete, ends with a sign-off |
| **Drive** | `(title contains 'Pienissimo'/'scadenziario'/'perimetro'/'migrazione') and modifiedTime > watermark` | 🔴 **Nothing beyond the two transcripts.** **`Pienissimo_Offerta_Fase_2_V_4.1.pptx` was not touched after 26/11 11:43:11Z** — a fourth day — which is what keeps OI-386's contradiction documentary |
| **Fathom** | `list_meetings created_after 2026-11-27T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a forty-ninth consecutive run.** ⚠ **Both of today's meetings were recorded by Google Meet, not Fathom** — as every meeting since mid-October has been. Fathom has stopped being a source for this project |
| **Git** | `fetch --all`, `log --all --since 2026-11-27T22:00:00Z`, `status` | 🔴 **0 commits in the window** on any branch. Tree **clean** at start, `DevMain` at `bcdf986` |
| **Repo** | `JOURNAL.md` head, `MAP.md` head slice, `ls notes/items` max-id scan | Watermark and state confirmed. Max existing id **387**; **388-392 allocated this run, next free is 393** |

## Found

1. 🔑🟢 **[The two residual scenarios do not block adoption](../items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md)**
   — **OI-380 updated, status → in-progress.** Angelo Pastorelli asked directly
   whether the scadenziario and the credit notes gate using the platform; Daniela
   Morgese: **_"assolutamente si, Angelo, cioe io andrei avanti anche perche noi
   cominciamo, dobbiamo riprendere la migrazione, dobbiamo cominciare a usare lo
   strumento"_**. ROMI repeated it to the client in writing. 🔑 **This answers a
   demand standing since 20 November without conceding that the items were owed
   inside Fase 1** — they become the first release *after* adoption. 🔴 The Fase 1 /
   Fase 2 classification is still unruled.

2. 🔑 **[The scadenziario reverse flow is specified](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)**
   — **OI-388, new.** Paid → **any** earlier state, blank included, returns the
   asset **Disponibile → Ordinato**; **the opportunity does not move**; a **task
   and notification to the opportunity's commercial** plus an _"in sospeso"_
   indicator in the order header replace the rollback. Build: a **trigger on the
   invoice/scadenza**, **asset → order line → order**, the indicator a new **value
   on the existing `stato mexal` field**. 🔴 **Two designs ruled out by the
   client**: tickets already sent are not controlled (_"non succede proprio"_) and
   **check-in will not verify asset state** (_"oggi e fuori perimetro"_). 🔴
   `fatturato` vs `incassato` asked twice, never answered.

3. 🔑 **[The credit note object is specified, and ROMI's preferred flow was rejected](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)**
   — **OI-389, new.** Manual on both systems; created from the reference order with
   **order LINES** selected; tickets → Annullato and the warehouse realigns behind
   a confirmation pop-up; order → Annullato **only on total reversal**. 🔑 **The
   requirement is the warehouse and nothing else** — Daniela Morgese: _"quando c'e
   una nota credito questa cosa crea un aggiornamento nel sistema magazzino
   biglietti"_; Angelo Pastorelli: _"basta che gli aggiorni il magazzino, basta"_.
   🔑 **The new sale comes before the credit note**, because the note is often
   _postuma_ and _"piu diamo opportunita ai clienti di tornare indietro piu io devo
   far fatica per andare avanti"_. 🔴 **Integration trap**: credit notes arrive
   carrying a **paid flag**, so no ticket may ever be Disponibile on a credit-noted
   line. Volume **~30 a year**.

4. 🔑 **[The estimate and the date, from the internal call](../meetings/2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md)**
   — **15 working days**, implementation plus migration, client testing and deploy,
   **_"entro il 10 di gennaio"_** (⚠ a Sunday; the working day is the 11th). Work
   starts 1-2 December. 🔴 **Before Christmas was asked for and refused** — _"Ti sto
   dicendo che ho altri quattro progetti in cui sto lavorando"_. 🔴 Aurel Mrruku on
   leave **20-26 December** (⚠ exact dates uncertain). 🔴 **Whether Angelo
   Pastorelli accepted the number is not recorded anywhere.**

5. 🔑 **[The new import is a repeat of the order migration, and it waits on the client](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)**
   — **OI-392, new; OI-387 and OI-361 updated.** Fabrizio Paganelli's 25/11 request
   finally has a shape. 🔑 **It is ticket CREATION, not migration** — Aurel Mrruku
   insisted the distinction reach the mail. 🔴 **Participants and check-ins cannot
   come across**, told to the client in writing, and **Fabrizio Paganelli had
   assumed the opposite** (_"io l'avevo dato per assodato"_). 🔴 **No window has been
   supplied**, and adoption now runs through this. 🟢 ROMI may create a **test
   edition and bundle in production**.

6. 🔴🆕 **[Migrated assets for past editions are left Disponibile in production](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)**
   — **OI-390, new.** Elena Spini, DM 16:46:51-16:47:54 CET: _"asset creati dalla
   migrazione che fanno riferimento ad edizioni passate... rimane 'erroneamente' in
   DISPONIBILE"_, with one example PROD Asset record. 🔴 **Unanswered by Aurel
   Mrruku, uncounted, and the next migration will create more.** ⚠ They are held
   harmless only by the backdated event dates (OI-353). **The record reference was
   deliberately not copied.**

7. 🔴🆕 **[The January Academy tickets have no dispatch decision](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)**
   — **OI-391, new.** Salesforce or Zoho, for an event on **19-21 January** (⚠ given
   as 18-20 by Daniela Morgese in the same call). The 60-day dispatch window has
   already closed, and Rebecca Marmo named the consequence: Zoho dispatch means Zoho
   check-in. 🔴 Parked behind the start date, with no owner and no decision date, and
   it squeezes the 10 January release to about a week of margin.

8. 🔴 **[The resourcing collision is on the record](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)**
   — **OI-384 updated.** Costing the agreed work, Aurel Mrruku assigned Anita Aga
   _"la maggior parte del lavoro"_ and said in the same breath _"anche Ana e su un
   altro progetto"_ — **the morning before she starts there**. 🔴 Both statements
   are his, three days apart, and nothing reconciles them. Escalation path, his
   words: _"parlate con gli altri PM, con Alessandro e con Davide Losco"_. 🟢 He did
   attend the 30/11 call, on a day he was on leave.

9. 🟡 **[The training calendar moved again, reshaped by the client](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)**
   — **OI-378 updated.** 🔴 **1/12 cancelled** because Fabrizio Paganelli refused to
   leave Rebecca Marmo alone on the ticket flow. New shape: **2/12 12:00 internal
   pre-flow, 3/12 morning two calls back to back, 4/12 10:30**. 🔴 **The updated
   invitations were promised and none was found.** 🟢 **Rebecca Marmo attended her
   first call in the whole record and her surname is attested** — a standing unknown
   **closed**, and [her person note](../people/Rebecca%20Marmo%20-%20Pienissimo%20marketing.md)
   corrected.

10. 🟡 **[The perimeter contradiction is settled in substance and still carried in the deck](../items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)**
    — **OI-386 updated.** Which perimeter ROMI holds is now answered. 🔴 **The slide
    was not corrected** — still 26/11 11:43:11Z, still omits both, still prices them
    `R1` 14/12/2026 and `R6` 12/04/2027, now inconsistent with the 10 January
    estimate too. ⚠ **Two client-facing documents disagree**, and nothing records
    which ROMI stands behind.

11. 🔴 **[The freeze has stopped describing the project](../items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md)**
    — **OI-376 updated.** Nothing revoked _"il resto fermi tutti"_, and ROMI spent
    30/11 agreeing a perimeter, designing two features and dating fifteen days of
    work, in writing, to the client.

12. 🔴 **[The tranche report missed month end](../items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)**
    — **OI-381 and OI-377 updated.** It was the one scheduling commitment on OI-381,
    due before the end of November, and **nothing in this sweep schedules or
    delivers it**; its author starts elsewhere tomorrow. ⚠ Angelo Pastorelli named
    _"le dashboard"_ among what is still missing, most likely meaning training on
    them.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and
  step 6 of `org-status-check` was **not** run. ⚠ Nothing in this window was a
  metadata change — 0 commits, 0 PRs, no release — so the org-vs-record gap did not
  widen. 🔴 **But OI-390 is a production-data finding that a status check would
  have quantified**, and it was left unquantified: the sweep is read-only on the
  org by default and nothing in the skill authorises a production query.
- **No Apex test class was written or proposed.** Standing instruction. OI-64,
  OI-66 and [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ Worth noting that the 15-day estimate
  agreed today contains **no test allowance**, and the coverage gate still stands
  between this work and production.
- **The requirement register was not touched — stays v1.6.** 🔴 **This is now the
  largest single gap in the record**: two scenarios are agreed with the client and
  confirmed in writing, with **no requirement id, no acceptance criteria and no
  entry in either prose document**. The register is contract-bound and versioned,
  and `AGENTS.md` forbids restructuring it from a note, so a human must decide
  whether these become requirements and under which ids. **Flagged, not acted on.**
- ⚠ **The Fase 2 deck was not re-read** — deliberately. It did not change in the
  window, and confirming that is what makes OI-386's contradiction documentary.
- ⚠ **Elena Spini's change workbook of 13/11 was again not found** — a
  **thirteenth** window.
- **The client change sheet was not re-read** — no Drive edit in the window, so
  OI-344 stands at 7 `SI` / 4 `IN LAVORAZIONE` / 2 `NON SI FA` / 6 blank.
- **No customer-data workbook or attachment was opened.** ⚠ `Piano ferie/assenze
  Natale 2026` was listed and **deliberately not opened** — ROMI HR, personal data,
  and not this project, though it bears on the December resourcing question.
- ⚠ **A Salesforce security-token mail was listed and not opened beyond its
  subject.** Nothing from it is in the records.
- ⚠ **A departing colleague on another project is named in the internal
  transcript** and **deliberately not recorded** — other-project staffing, personal
  to them.
- ⚠ **A JWT assertion is again visible in the Life365 thread** in this mailbox.
  Recorded as having occurred; **the value is not in the repository**, and it is
  another project.
- ⚠ **Prices were spoken on the client call** (an annual package figure, an order
  value, a turnover figure) and are **deliberately not copied** anywhere in the
  records, per `docs/publishing.md`.
- ⚠ **One example PROD Asset record link** was shared in the DM and is
  **deliberately not copied** — its existence is recorded in OI-390 instead.
- **OI-336, OI-343, OI-345, OI-347 to OI-352, OI-354 to OI-360, OI-362 to OI-375,
  OI-379, OI-382, OI-383 were not updated** — **no new evidence in this window.**
- **VISION / VapeItalia, Life365, Permo / DVM / doydesign, 247.it, Zucchet / ZCT,
  IUAD, VFL1, Daze, Magento mapping, `[ROMI] Slide Team` and the ROMI
  tech-planning session were excluded** — other projects, per the skill.
- **`prettier:verify` was not run** (not executable in this environment, as on
  previous runs).

## Still unreachable

Named precisely enough to ask someone for them:

- 🆕🔴 **A new start date for the platform.** Asked for on the call by Angelo
  Pastorelli and not fixed; by ROMI's own sequence it now sits **behind** a
  migration that is waiting on dates the client has not supplied (OI-387, OI-392).
- 🆕🔴 **The migration windows**, from Pienissimo. Promised on the call by Daniela
  Morgese, requested in writing, **not given** (OI-392).
- 🆕🔴 **Whether the January Academy's tickets go out from Salesforce or Zoho**,
  with an owner and a date, and **the Academy's actual dates** — 18-20 or 19-21
  January, stated both ways in the same call (OI-391).
- 🆕🔴 **Who builds the 15 days of work**, given that the only named developer
  starts on another project on 1 December and the technical lead has four others
  (OI-384, OI-388, OI-389).
- 🆕🔴 **Whether Angelo Pastorelli accepted the 10 January date**, and **what number
  Elena Spini gave him** on the ~12:57 call she was waiting for.
- 🆕🔴 **A requirement id and acceptance criteria for both agreed scenarios**, and
  whether they enter `REQUIREMENTS.md` and `REQUISITI.it.md` (OI-388, OI-389).
- 🆕🔴 **Aurel Mrruku's reply on OI-390**, the affected population, and whether the
  defect is fixed before the next migration runs.
- 🆕⚠ **Whether the Annullato transition is automatic or manual**, which the call
  and the recap mail describe differently (OI-389).
- 🆕⚠ **The tracking field's name and shape** — three descriptions, none
  authoritative (OI-389).
- 🆕⚠ **Who issues credit notes, by name** — never decided on the call (OI-389).
- 🆕⚠ **An answer on `fatturato` versus `incassato`** — asked twice (OI-388).
- 🆕⚠ **Whether the client accepts the recap mail**, which invites corrections, and
  in particular **that participants and check-ins cannot be migrated** (OI-392,
  OI-361).
- 🆕⚠ **The updated training invitations for 3/12 and 4/12** (OI-378).
- 🆕⚠ **Who "Cristian" is**, floated as possibly needed on the flow call.
- ⚠ **Whether the Fase 2 deck will be corrected or withdrawn**, and whether it is
  sent to the client in its present state (OI-386).
- ⚠ **Whether Anita Aga agreed to the move**, and **whether anyone above Aurel
  Mrruku approved it** (OI-384).
- 🔴 **Whether the agreed perimeter is put to the client in writing as the closed
  scope** — the recap mail covers the two scenarios and the migration, **not the
  whole residual list**.
- 🔴 **Why the client never adopted the platform** — no source states a reason, and
  **nobody asked on the call**.
- ⚠ **Whether Pienissimo's Zoho contract was extended past 31 October**, and until
  when — now better supported, since the client discussed sending January tickets
  _"di nuovo con Zoho"_; still an inference (OI-387).
- 🔴 **Gianpaolo Motta's ok or refusal on the production release** — never recorded
  at any point (OI-381).
- 🔴 **Who may see the reports and dashboards**, and **whether the client tests
  them** (OI-377, OI-381).
- 🔴 **The tranche report** — **month end has passed** (OI-377, OI-381).
- ⚠ **Whether anything was deployed to Pienissimo Prod outside source control.**
- 🔴 **The PEC of 17 November itself** — its text, heads of claim and above all
  **the term it fixes under art. 1454 c.c.** — **and ROMI's reply as sent**, with
  receipts. **Confirmed not in this mailbox**, so ask Angelo Pastorelli, Elena
  Spini or Gianpaolo Motta for the PEC mailbox copy. **Tenth day.**
- 🔴 **The detailed rebuttal ROMI reserved**, and the Fase 2 chronology behind it.
- 🔴 **Any record of the 20/11 14:30 meeting**, and of the four private contacts
  with the client's direction.
- **Whether the calendar of next activities ROMI promised in its reply was handed
  over.**
- **Fabrizio Mastracci's scaletta** for the two training modules — an **eleventh**
  window — **ROMI's training record**, and **whether the 19/11 test pack was ever
  sent** (OI-378).
- **The WhatsApp number, its block date and Meta's stated reason** (OI-382).
- **Whether no Biglietto from migrated data is correct or a defect**, with an owner
  (OI-373) — ⚠ now bearing directly on OI-390 and the next load.
- ⚠ **What the two Slack audio messages of 20/11 morning say**, and **what was
  agreed in the Slack huddle of 26/11 12:02:47 CET** — neither readable by this
  account.
- **The contract clause that makes reports and dashboards a deliverable**, quoted,
  and the contractual training provision behind the 20-hour figure (OI-377,
  OI-378) — **tenth day**.
- **Who may write to the client about anything other than training**, by name
  (OI-375, OI-381, OI-383).
- **Whether the order PDF DocuSign configuration exists in production** (OI-373,
  OI-374) — eleventh day.
- **Whether any real WooCommerce order has ever been taken end to end in
  production** — eleventh day.
- **Whether a production quote PDF now prints an Italian date** (OI-358).
- **Whether the three Mexal schedulers in production run as `amministratore
  pienissimo`** (OI-301, OI-334), and **the written run instructions and the
  job-times mail to Sabatino Rinaldi** (OI-370).
- **The restore date for the event end dates**, with an owner (OI-353) — ⚠ now
  deferred a second time, and load-bearing over OI-390.
- **Whether ROMI accepts or contests the Blueprint claim** (OI-343) — ⚠ a ROMI-wide
  ruling that the blueprint is the formal perimeter was made on 30/11 in a
  cross-project planning session **that did not mention Pienissimo**; it is not
  evidence about this project — and `OP-1`, `OP-2`, `OP-4` of the R0 analysis.
- **Which articles the live WooCommerce shop sells**, set against those deactivated
  on 15/11, and whether the deferred retest passed (OI-366).
- **Leaving dates and successors for Marco Montesi and Sabatino Rinaldi** (OI-357).
- **Fabrizio Mastracci's go-ahead on the Pienissimo Live forms**, and **which field
  they write for the marketing consent** (OI-371, OI-340 — **fourteenth window**).
- **The id-extraction date and format for Pienissimo Live attendance**, and the
  written specification Elisa Migliano asked for (OI-361); **which event Andrea
  Parmeggiani's QR scanner will be ready for** (OI-323).
- **A list of the Aziende with more than one flagged principal contact** (OI-372).
- **Which cleanup option, A or B, for the 50,000 referenti leads** (OI-351), and **a
  corrected mail to the client** replacing the 11/11 approval (OI-352).
- **Whether `numero tranche` and `tipo biglietto` are now defined per article**
  (OI-329).
- **The contract with the missing third signature** (OI-336).
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** —
  unmentioned for a thirteenth window (OI-230).
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363).
- **Whether the six tutors completed MFA/passkey enrolment** (OI-300).
- **The exact boundaries of Mexal's nightly maintenance window** (OI-334).
- **The picklist workbook** (OI-265, **thirty-seventh day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and
  the catalogue prices** — all four owed by mail, confirmed absent again.
- **The twelve `PLUS_B` values** · **what `lead-web-to-lead (2).html` is** ·
  **whether the standing 30/07 marketing follow-up notes exist at all**.
- **Who created fields and changed a layout in Prod without telling anyone**
  (raised 13/11, never answered).

## Written back

- **5 new item ids — [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md),
  [OI-389](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md),
  [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md),
  [OI-391](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md),
  [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).
  Next free is 393.**
- **2 transcripts preserved verbatim** in `meetings/` —
  `2026-11-30-next-step-transcript.it.md` (104 KB) and
  `2026-11-30-interna-scadenziario-e-note-di-credito-transcript.it.md` (24 KB).
- **2 new meeting notes** —
  [the client call](../meetings/2026-11-30%20Next%20step%20-%20scadenziario%20e%20note%20di%20credito.md)
  and [the internal follow-up](../meetings/2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md).
- **2 per-meeting recaps**, EN + IT, at `meetings/results/2026-11-30-next-step.md`
  and `.it.md`.
- **1 new decision note** —
  [the opportunity does not roll back](../decisions/Decision%20-%20the%20opportunity%20does%20not%20roll%20back%20when%20a%20payment%20reverses.md).
- **14 notes updated** (`updated:` bumped to 2026-11-30): **OI-353**, **OI-361**,
  **OI-376**, **OI-377**, **OI-378**, **OI-380**, **OI-381**, **OI-384**,
  **OI-385**, **OI-386**, **OI-387**, the first-collected-invoice decision, and the
  person notes for **Rebecca Marmo** and **Daniela Morgese**.
- **2 status changes** — **OI-385 → resolved** (the call it tracks happened) and
  **OI-380 → in-progress**. ⚠ Two `uncertain:` fields were rewritten rather than
  deleted: OI-378's (Rebecca Marmo's surname is now attested) and OI-389's (new).
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 11 item rows amended, 5 item rows added, 2 meeting rows, 1
  decision row and this trace row added. Note count **657 → 666**.
- **`meetings/open-items.md` and `.it.md`** — **11 regenerated rows each** (#353,
  #361, #376, #377, #378, #380, #381, #384, #385, #386, #387) and **5 new rows
  each** (#388-#392), last-touched bumped on each.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in
  both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — this is the run's largest
  deliberate omission.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Six
  deliberate omissions: the **spoken prices** on the client call, the **JWT
  assertion** in the Life365 thread, **another project's departing colleague**, the
  **ROMI holiday-plan sheet**, the **Salesforce security-token mail**, and the
  **example PROD Asset record link**.
