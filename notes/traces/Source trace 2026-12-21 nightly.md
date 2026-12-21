---
id: trace-2026-12-21-nightly
type: reference
status: active
updated: 2026-12-21
watermark_used: 2026-12-18T22:00Z
external_watermark: 2026-12-21T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-21 nightly

**Watermark for the next `requirements-check` run: 2026-12-21T22:00Z, single value.**

**Watermark used: 2026-12-18T22:00Z**, the `external_watermark` stated by
[the 18/12 nightly trace](Source%20trace%202026-12-18%20nightly.md), selected by `updated:`
frontmatter. **Three days** — Sat 19, Sun 20, Mon 21 December. Scheduled nightly run,
executed 2026-12-21 ~21:35Z.

🔑 **The busiest day in this record since go-live week, and most of it is good.** The
triage call the 16 December request flood was deferred to was held, ran 01:33:03, and came
out with priorities on twenty rows. One item was built, deployed and reported to the client
the same day. And three faults were found that nobody has been told about.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch origin`
first. **Fifty-eighth run, same opening pattern.** Working tree **clean** at start,
`DevMain` at **`6c255a1`** — 🟢 **human work on top of the last nightly commit for the first
time in four days.**

⚠ **`MAP.md`'s first 120 lines are ~137 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis" of
`org-status-check`** for regenerating the Flows page and **no such step exists** in that
file — pre-existing documentation defect, reported for a **tenth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/18 -in:draft`, 50 requested, summary view | **6 estimated, 6 threads.** 🔑 **Four new**: the Gemini notes mail for the 21/12 call (12:42:16Z), the `Categoria Statistica Cliente` thread (3 msgs, 17:08–17:32Z), the `OrderItemTrigger` exception (14:10:02Z) and the `Update_Lead_Consent` flow error (17:12:52Z). The other two are the 18/12 threads already held |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito" OR omaggio OR academy) after:2026/12/18` | **8 estimated.** Adds only **calendar invitations for LIFE365** (19/12 10:23:49Z and 10:26:38Z, 21/12 17:08:56Z) — **another project** — and the 18/12 Jira assignment on `VISION - VAPEITALIA / VI-22`, 🔒 not opened |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/18` | **4 threads, 3 new**: `OrderItemTrigger` **14:10:02Z**, and the consent pair **17:12:33Z** (`noreply`) / **17:12:52Z** (`info`, Italian). 🟢 **No `LeadConversionTrigger` failure on 19, 20 or 21 December** |
| **Gmail** | `in:sent after:2026/12/18`, 30 requested | **2 threads.** 🔑 **One is Pienissimo and it matters**: Aurel Mrruku's 17:32:52Z reply on `Categoria Statistica Cliente` reporting 575 mandates and 251 categories — **the first substantive ROMI→client mail since 17/12**. The other is a Bandwidth/DAZE thread, another client |
| **Gmail** | `get_thread` in full on `1a2989fc8874948b` and `1a299934ae6d62fc`; `get_message` on `1a298f01f44e373a` | **All read in full.** The Gemini notes mail carries the complete summary and 22 action items. ⚠ The `Categoria Statistica` thread carries three `image001.png` signature artefacts — 🔒 not opened |
| **Drive** | `modifiedTime > '2026-12-18T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc` | **17 files, 5 Pienissimo.** 🔑 **`New Requests 16.12` modified 17:51:06Z** and **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx` modified 17:51:46Z**; the 21/12 Gemini notes doc and its folder; and **`Esempi Email - CONTRATTI PIENISSIMO PER TIPOLOGIE DI ORDINI.pdf` modified 11:49:02Z**, during the call. The rest are LIFE365, Vision and DAZE — other clients |
| **Drive** | `'1-SG7m6h2VkRssB1H0NLEPIswk63wF8Ls' in ancestors` (the 21/12 meeting folder) | **One file**: the Gemini notes shortcut. ⚠ **No separate transcript document** — unlike the LIFE365 session the same day, which got one. The transcript is **inside** the notes doc |
| **Drive** | `read_file_content` on `1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8` and `1RftArjgDa1nuT_Tf15f9zoT1ddBx7Ej3otDIpmUMb-I` | **Both read.** The sheet is now **20 rows, columns `Id, Richiesta, Stato, Priorita, Note`** — 🔴 `Owner` deleted. The notes doc is ~122 KB and carries the **full 01:33:03 transcript**, which is what made this run possible |
| **Drive** | 🔒 `Campi Oggetti…xlsx` and `Esempi Email…pdf` | **Not opened.** Their modification times are recorded; nothing from their contents is |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🟢 **One message, and it ends a ten-day silence.** Elena Spini's weekly status, **21/12 10:00:04 CET** — go-live 14/12, Academy funnel live 18/12, WhatsApp prefixes cleaned, scadenziario/note di credito with Anita Aga, **16 days to finish**, red flag _"Richieste che continuano ad arrivare"_ |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | 🔑 **18 messages, 21/12 10:19–17:04 CET, all new.** The inbound-WhatsApp thread → **new OI-462**. Two `image.png` attachments (`F0CUE1P1KRU`, `F0CU3F1UJ6T`) 🔒 not opened |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | **11 messages, all LIFE365** — another project's Lead/Account design (`Riga di lavoro` custom object, Giacomo's doc). The only Pienissimo line is _"ci sei per Pienissimo?"_ at 12:02:27, the call reminder |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **0 messages.** 🔒 The two 1Password vault links of 17/12 remain unfollowed and unrecorded beyond their existence |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group), `oldest` = watermark | **0 messages since the watermark.** 🔴 **No human has ever replied to a nightly report** — eleven consecutive reports, zero replies |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-18`, by timestamp | **3 hits, all already read** — the weekly status, the DM reminder and a Google Calendar bot line |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **123 days** |
| **Fathom** | `list_meetings created_after 2026-12-18T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-fourth consecutive run.** Google Meet has fully replaced it — and the 21/12 session proves the point, recorded by Gemini |
| **Git** | `fetch --all`, `log --all --since 2026-12-18T22:00:00Z` | 🟢 **5 commits.** `DevMain`: `10b76da` _"aggiornato rid in prod"_ 14:13:28+01:00 and `6c255a1` _"changes in prod for rid"_ 19:23:27+01:00, both Aurel Mrruku. `DevMain21/12` (a **new branch**): `eb15c72` 12:47:13 _"Modifications for the Credit Note"_, `521fefe` 15:02:19 **_"Changed picklist value from Stornata to Annullata"_**, `64dbfe4` 15:57:14 _"Added the block of status of the assets on the credit note creation"_, all Anita Aga |
| **GitHub** | `pulls?state=all&sort=updated` | 🔴 **0 new pull requests and none open.** Newest is still #138, merged 17/12 17:44:05Z. `DevMain21/12` has **no PR** |
| **Repo** | `notes/` for `updated: 2026-12-21`; `ls notes/items` max-id | Max existing id **456** before this run; **six allocated, 457-462**. 🔑 **Next free is 463** |

## Found

1. 🟢🔑 **[The 21 December triage call was held, and it put priorities on the sheet](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md)**
   — **OI-434 resolved; the transcript preserved; a meeting note and a bilingual recap
   written.** `[ROMI-PIENISSIMO] - Richieste Tutor/Fabrizio`, 12:01 CET, **01:33:03** —
   Elena Spini and Aurel Mrruku for ROMI, Fabrizio Paganelli and Elisa Migliano for
   Pienissimo. **Gemini notes _and_ a full transcript**, the first session since 14/12 with
   both. 🟢 The sheet now carries **seven High, three Low and two TBD** across twenty rows,
   against **one priority in nineteen** on 17/12, and it was shared at 17:51:06Z. 🔴 But the
   **Fase 1 / maintenance / chargeable classification was never made** — the whole reason
   OI-434 existed — the **`Owner` column was deleted**, and **two of twenty rows were never
   spoken about**. ⚠ **Severe attribution garbling**: long stretches labelled Elisa Migliano
   are Fabrizio Paganelli, and the Gemini summary propagates it and additionally places
   **Rebecca Marmo** in a meeting she did not attend.

2. 🔑 **[Contract text changes are definitively ROMI's, and ROMI promised to train the client out of it](../items/OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md)**
   — **new OI-457.** The contract PDFs are **Apex plus HTML**; one comma needs AT/UAT → 75%
   coverage → validation → release, and Aurel Mrruku said so plainly. Fabrizio Paganelli
   accepted it — _"e molto limitante, pero e chiarissimo"_. Elena Spini then committed ROMI
   to **training the client's internal IT at project close**, over Aurel Mrruku's objection
   twice stated, and overruled him. 🔴 No date, no hours, no named resource. 🔑 **The 75%
   rule is now a client-facing justification for ROMI's lead times**, and it rests on the
   suite OI-64 and OI-66 record as broken — which this run did **not** act on, per the
   standing instruction.

3. 🔑 **[Bundles are sellable on a Vendita Standard and the client did not know](../items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)**
   — **OI-436 updated.** Approved at **High**, half a day's work, for a €14,000 Mastery split
   into two €7,000 tranches. Aurel Mrruku explained where the rule came from — a deliberate
   guard against duplicating a **Plus** product — and flagged the side effect **before**
   approval: lifting it also lets a tutor pick the same **bundle** twice. Fabrizio Paganelli
   shipped it anyway and owes a later decision on blocking bundles. 🔴 Duplicate-bundle
   protection now rests on the tutors' attention.

4. 🔑 **[The requested record type was dropped for a checkbox](../items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)**
   — **OI-441 updated.** The real requirement was **attributing a standard sale to marketing
   or to the customer's own initiative**. Elena Spini refused the record type because the
   process is identical; agreed instead: `Iniziativa cliente`, **checkbox**, not mandatory,
   on the New Opportunity screen, default false = marketing. ⚠ A picklist was proposed by
   both ROMI people and **rejected by the client**; a third origin cannot be represented.
   🔴 Elena Spini named the weakness herself — the flag depends on the tutor remembering.

5. 🟢🔑 **[The RID mandate and the statistical category shipped, and the client was told](../items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)**
   — **OI-438 updated.** 575 Accounts with a mandate, 251 with a category, the nightly sync
   for both deployed to Prod, and **the numbers mailed to the client at 17:32:52Z**. 🟢
   Kreosoft named the Mexal field **`cod_cat_sta`** at 17:15:29Z, **seven minutes** after
   Fabrizio Paganelli asked — closing the standing question in writing. 🔑 Aurel Mrruku read
   his own code comment aloud in the call, _"campo libero in attesa della sincronizzazione
   con il gestionale"_: the category had been left unsynced **deliberately**, and the call is
   what changed that. **Why it was wanted**, recorded for the first time: the mandate drives
   the payment method and the category holds _"cliente insolvente"_.

6. 🔴🔑 **[A production order line failed on a missing edition mapping](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)**
   — **new OI-459.** `OrderItemTrigger` `AfterInsert`, **21/12 14:10:02Z**, user
   `005bl000000yFRi`: _"Nessuna mappatura edizione trovata per il prodotto **PIENISSIMO LAB
   (2GG-2PAX)** alla data ordine 2026-12-21"_. 🔑 **ROMI's own guard, with no fallback** — a
   product with no edition row cannot have an order line inserted at all. 🔴 **The Academy
   funnel went live 18/12 and the next edition is 19 January**, and the edition mapping table
   has been rowless and unowned since August. 🔴 **Nobody was told**: no mail, Slack message
   or commit mentions an order failing. Second instance of the class OI-446 records, still
   unanswered on a fifth day.

7. 🔴 **[A High sheet row that was never discussed](../items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)**
   — **new OI-458.** Row 20: `Pienissimo Lab` is missing from the sottocategoria dependent
   picklist under Corsi, **Priorita High**, no Stato, no Note, and **not one word about it in
   1h33m**. ⚠ The same product name failed in production the same day, and **nothing in any
   source links the two** — one is a classification picklist, the other a missing
   edition-mapping row. Recorded as adjacent, not as the same fault.

8. 🟢 **[The Performance Plus user already exists in production and has never been used](../items/OI-461%20The%20Performance%20Plus%20user%20exists%20in%20production%20and%20was%20never%20used.md)**
   — **new OI-461.** Elena Spini opened Setup → Users **in production** live and found it;
   Aurel Mrruku read the state — _"Non e mai entrato"_ — so **verify before password reset**.
   🟢 The cheapest open request in the batch. 🔴 Blocked on Fabrizio Paganelli finding out
   whether the staff are on leave, with ROMI off 24, 30 and 31 December. ⚠ The client's own
   user list was wrong about it. ⚠ A **shared** departmental login cannot attribute orders to
   a person, defeating OI-441 and OI-437 — nobody raised it.

9. 🔴 **[Customer WhatsApp replies have nowhere to go](../items/OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)**
   — **new OI-462.** Fabrizio Mastracci built a report, says a chat view _"non era previsto
   all'inizio"_, that the licences _"sembrerebbero mancare"_ and that he cannot do it before
   the holidays; Elena Spini reads the licence page as showing **Agentforce Contact Center
   Digital** present and pressed him five times. 🔴 Neither is an expert, **the suggested next
   step is to ask the client what Salesforce sold them, and nobody did.** ⚠ ROMI is routing it
   to _"una nuova fase"_ unilaterally; the client has not been told and the Fase 2 offer does
   not contain it.

10. 🔴 **[The consent flow is back after three clear days](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
    — **OI-423 updated.** Failed again at **17:12:33Z**. The run reads 253 on 16/12, 13 across
    14-15/12, **none on 18, 19 or 20 December**, and the fault back on 21/12. 🔑 **The 18/12
    reading of the silence as absence rather than remedy is confirmed.** Ten days open and
    nobody has looked at it.

11. 🟢 **[The weekly status is back after ten days](../items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)**
    — Elena Spini posted to `#tproj-pienissimo` at 10:00:04 CET: go-live 14/12, Academy funnel
    live since 18/12, the skipped-edition orders created by hand _"ed e ok"_ with the dedicated
    flow staying in Fase 2, WhatsApp prefixes cleaned and sends working, **16 days to finish**,
    and the red flag _"Richieste che continuano ad arrivare"_. 🟢 It also confirms OI-449 and
    OI-450's remedy from the client-facing side.

12. ⚠ **A tranche state was renamed in the build, again, without the register moving.** Anita
    Aga's `521fefe` on `DevMain21/12` changes the `Stato` and `Stato_Scadenza__c` picklist
    value on `Tranche__c` from **`Stornata` to `Annullata`**, plus `OrderItemTriggerHandler`.
    🔑 **This is exactly the divergence this record has carried since 17/12** — the build held
    a tranche state the register's `state_machines` do not contain — and it has now been
    renamed without the register being touched. The branch has **no pull request**.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Four of this run's questions terminate in the org**:
  whether the `PIENISSIMO LAB` edition row exists (OI-459), whether the `Pienissimo Lab`
  picklist value is the same product (OI-458), who `005SW00000R9lJV` is (OI-447), and whether
  flow V58 was ever activated (OI-456). `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it was
  not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which **does
  not exist**, reported as a documentation defect for a **tenth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Fourteenth consecutive run.**
  **Fifty-five** items now sit in front of it, and the divergence is worse, not better: the
  build renamed a tranche state the register does not carry (Found #12). ⚠ The 21/12 call
  decided a **new field** (`Iniziativa cliente`) and a **rule change** (duplicate product codes
  in Vendita Standard); neither is in the register, and whether either needs a register entry
  is a judgement this run did not make.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text changed —
  the call priced existing requests, it did not alter a signed requirement. Stated so the next
  run does not look for the edit.
- **Six attachments were not opened** — three `image001.png` signature artefacts on the
  Kreosoft thread, two Slack licence screenshots, and the error report on the consent
  notification. 🔒 Their existence is recorded and nothing else; the consent report carries
  personal data.
- **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx` was not opened**, although it
  was modified at 17:51:46Z. 🔒 Only its modification time is recorded. ⚠ **A session that can
  open it should** — the call added a field and a user question, which is exactly its subject.
- **The LIFE365 and Vision material was not opened.** Different clients.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged — ⚠ although the 75% coverage rule was quoted to the client this day as the
  reason their text edits are slow, which raises what that task is worth without acting on it.
- **`JOURNAL.md` was not archived.** It holds **116** session entries against the protocol's
  _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- ⚠ **`INDEX.md` had no row for the 16/12, 17/12 or 18/12 trace notes.** This run added its
  own and recorded the gap; it did **not** backfill the three missing rows.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **123 days** stale.

## Still unreachable

- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`**, and whether the
  order that failed at 14:10:02Z was a real customer's (OI-459). One org query answers both.
- 🔴 **Whether anyone at the client knows an order failed on 21 December.** Nothing was sent.
- 🔴 **Whether `Pienissimo Lab` the picklist value and `PIENISSIMO LAB` the failing product are
  the same product set up incompletely** (OI-458, OI-459).
- 🔴 **Who `005SW00000R9lJV` is**, now five days on from the third failure (OI-447).
- 🔴 **Whether flow version 58 was ever activated** in production, and by whom (OI-456).
- 🔴 **What the `Nome referente` lookup actually breaks** — Elena Spini's sentence stopped at
  _"e una volta che si creava la quote poi…"_ and nobody asked (OI-440).
- 🔴 **Whether the org has the licence for inbound WhatsApp**, and what Salesforce sold the
  client (OI-462). Two ROMI people disagree and neither will say.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the call, now a
  **sixth** day owed (OI-431) — and **the corrected CORSI contract retested**, which Fabrizio
  Paganelli again promised and did not deliver.
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date (OI-460).
- 🔴 **Which Fase 1 / maintenance / chargeable position each of the twenty rows holds.** Not
  asked, not answered, in either session (OI-434).
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Fourteen days to the obligation on 18/12; eleven now**, and nobody
  has answered Fabrizio Paganelli since 17/12 09:44Z.
- 🔴 **Why the consent notifications stopped for three days and came back** (OI-423), and
  **whether the 16,028-member `Cmap` campaign add was this org**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date, and who maintains
  the WooCommerce plugin afterwards (OI-455).
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali` filters
  on** (OI-451).
- **The anomaly report**, asked for outright on 16/12 and unanswered for a **fifth** day
  (OI-446).
- **A second recipient on the production notifications** — owed since 11 December, now **ten
  days**, against five distinct unhandled fault classes.
