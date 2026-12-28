---
id: trace-2026-12-28-nightly
type: reference
status: active
updated: 2026-12-28
watermark_used: 2026-12-25T22:00Z
external_watermark: 2026-12-28T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-28 nightly

**Watermark for the next `requirements-check` run: 2026-12-28T22:00Z, single value.**

**Watermark used: 2026-12-25T22:00Z**, the `external_watermark` stated by
[the 25/12 nightly trace](Source%20trace%202026-12-25%20nightly.md), selected by `updated:`
frontmatter. **Three days** — Saturday 26, Sunday 27 and Monday 28 December. Scheduled
nightly run, executed 2026-12-28 ~21:35Z.

🟢 **The 25 December run's commit `f28ece0` was pushed and is the tip of `origin/DevMain`.**
The loss that cost the 24 December run its write-back did not recur.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch` first.
**Sixty-second run, same opening pattern.** Working tree **clean** at start.
⚠ **`MAP.md`'s first 120 lines are ~147 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis" of
`org-status-check`** for regenerating the Flows page and **no such step exists** in that
file — pre-existing documentation defect, reported for a **fourteenth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/25 -in:draft`, 50 requested, summary view | **1 thread, and it is new** — `Anomalia Aggiornamento Codice Agente`, Fabrizio Paganelli → Aurel Mrruku and Elena Spini, cc `amministrazione@pienissimo.com`, **28/12 10:33:53Z**, three messages. Read in full |
| **Gmail** | `get_thread 1a2bc36c6d8564c4`, `PLAIN_TEXT` | **All three messages read.** The client report, Aurel Mrruku's 13:55:08Z forward to Anita Aga, and his 14:35:21Z reply to the client. 🔒 An inline `image001.png` rides on all three; **not opened** |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/25` | 🟢🔑 **Zero threads.** **Not one production exception notification in three days** — no `LeadConversionTrigger` ([OI-447](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)), no `Update_Lead_Consent` ([OI-423](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)), no `OrderItemTrigger` ([OI-459](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)). With 24 and 25 December that is **five consecutive clear days** |
| **Gmail** | `(subject:exception OR subject:error OR subject:Apex OR subject:"flow error" OR from:salesforce.com) after:2026/12/25` | **Zero threads.** Run as a second, differently-shaped check on the same silence |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito" OR omaggio OR academy OR whatsapp OR fattura OR agente) after:2026/12/25` | **6 estimated, one Pienissimo** — the same `Codice Agente` thread. The rest are Jira notifications on **VISION - VAPEITALIA** and a Gemini notes mail for a **LIFE365** meeting; other clients |
| **Gmail** | `after:2026/12/25`, unfiltered, 50 requested | **10 threads, one Pienissimo.** Five Jira VISION tickets, the LIFE365 Gemini notes, a MeshMesh newsletter. 🟢 **The mailbox is live and the project's quiet is genuine** |
| **Gmail** | `in:sent after:2026/12/25`, 30 requested | **1 thread** — the reply to Fabrizio Paganelli at 14:35:21Z. 🟢 **The first outbound Pienissimo mail from this account since 21 December**, and the only one in the window |
| **Drive** | `modifiedTime > '2026-12-25T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc`, rich metadata | **15 files, one Pienissimo.** 🔑 **`New Requests 16.12`** (`1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8`), owner Elena Spini, **modified 28/12 14:30:09Z by Anita Aga**. Everything else is VISION, BE.MA, LIFE365, Magento mapping, a holiday plan — other clients. 🟢 **No Pienissimo meeting folder, recording or transcript was created** |
| **Drive** | `read_file_content` on the requests sheet | **Read in full, 19 rows, `A1:E20`.** 🔑 **Row 14 → `Deployed`, row 16 `TBD` → `In UAT`.** Columns still `Id, Richiesta, Stato, Priorita, Note`; 🔴 **`Owner` still absent**, fifth read running |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🔴 **0 messages.** Silent for a **seventh** consecutive day; no weekly status this Monday |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | **0 messages.** Silent since 13:16:27 CET on 23/12 — five days, so [OI-467](../items/OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md) was never taken further |
| **Slack** | `slack_read_channel C0A43NQLZ24` (`#team-romi-tech`) | **3 messages, none Pienissimo** — a LinkedIn link, _"ci sta di tutto"_, and Riccardo Singh at 11:40:01 CET sharing `forcedotcom/sf-skills` for WhatsApp channel configuration. ⚠ Adjacent to [OI-465](../items/OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md) by subject only; it names no project and asks nothing |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | **6 messages, 28/12 14:49→16:10 CET, none Pienissimo.** _"sorry aggiunta ora Sara"_, _"oki dopo le vediamo"_, _"5 min"_, a `claude.ai/artifact` link. 🔑 Read back to 23/12 to settle it: the 23/12 ask was _"mi puoi abilitare sara su life 365"_ and a **LIFE365** meeting ran at 16:05 CET — the thread is LIFE365. 🟢 The plaintext-credential posts of 22 and 23 December did not recur |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **2 messages, 28/12 13:40:20Z and 13:40:34Z.** 🔑 **The sheet summarised in Albanian** — _"pjesa me e madhe jane ne uat pervec pikes 4, 8, 13, 14 edhe 17 qe nuk kam shume informacion se si duhen bere"_ — plus the sheet link. The only Pienissimo message in Slack in three days |
| **Slack** | `slack_read_channel C0BQD34LLF4` (the nightly report group) | **0 messages.** The 25/12 report was posted before the watermark; nothing since |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-25`, by timestamp | **1 hit — Anita Aga's DM.** **No human mentioned this project in any channel for three days**, and no nightly report of this account appears in the window |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **130 days** |
| **Fathom** | `list_meetings created_after 2026-12-25T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-ninth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all --prune`, `log --all --since 2026-12-25T22:00:00Z` | 🔴 **0 commits on every branch.** `origin/DevMain` stands at `f28ece0`, the **25/12 nightly knowledge commit**. **Three consecutive days with no code of any kind** |
| **Repo** | `AccountTriggerHandler.cls`, `AccountTrigger.trigger`, `QuoteTriggerHandler.cls:248`, the `Account`/`User` field metadata for `Agente__c`, `Codice_Agente_Esterno__c`, `Categoria_Provvigioni_Cliente__c`, `Zona__c`, the Account layout and `Account_Azienda_Two_Column` | **All read.** This is what produced findings 1 and 2 below, and `git log -S'copySelectedAgentFields'` dated the OI-248 remedy to `10fa31e`, **19 October**, Anita Aga |
| **GitHub** | `pulls?state=all&sort=updated`, then `pulls/141`, its `reviews` and `issues/141/comments` | 🔴 **PR #141 still open and still untouched.** Created **24/12 16:59:32Z**, `updated_at` **24/12 16:59:33Z** — **unchanged for four days** — 5 commits, 32 files, +885/-79, **0 reviews, 0 comments, no description**. No new pull request |
| **Repo** | `notes/items` max id | Max existing id **467** at start; **OI-468 allocated this run**. 🔑 **Next free is 469** |

## Found

1. 🟡🔑 **[A new client defect report, answered in four hours and still unexplained](../items/OI-468%20The%20codice%20agente%20does%20not%20refresh%20immediately%20when%20the%20agent%20changes.md)**
   — **new [OI-468](../items/OI-468%20The%20codice%20agente%20does%20not%20refresh%20immediately%20when%20the%20agent%20changes.md).**
   Fabrizio Paganelli, 28/12 10:33:53Z: on an agent change the `Categoria provvigioni
   cliente` updates at once and the `codice agente` does not — _"devo andare nuovamente in
   modifica dell'agente"_. 🟢 Aurel Mrruku forwarded it to Anita Aga at 13:55:08Z and
   replied to the client at 14:35:21Z having checked **UAT and production with Fabrizio
   Paganelli's own user**: he cannot reproduce it, and asks for a browser-cache clear.
   **Four hours from report to a reasoned answer — the fastest response this record carries
   in December.** 🔑 **But the source cannot produce the asymmetry**: both fields are
   assigned in one loop from one `User` query in
   `AccountTriggerHandler.copySelectedAgentFields()` (`AccountTriggerHandler.cls:14-58`),
   both are plain `Text`, and the labels match the mail exactly. ⚠ The repository holds
   **no Flow metadata at all**, so an org-only write path is the one explanation source
   cannot rule out. No reply from the client at the time of this sweep.

2. 🔑 **[The OI-248 remedy shipped on 19 October and this record never said so](../items/OI-248%20The%20Account%20agent%20and%20provvigioni%20fields%20are%20stale%20against%20the%20User%20record.md)**
   — **OI-248 updated**, after standing at `updated: 2026-10-15` for **seventy-four days**.
   `10fa31e`, 19 October, Anita Aga, _"Logic to populate the agent related fields on
   account"_ implements the _"Te li metto aggiornati di la"_ Aurel Mrruku agreed to four
   days earlier. 🔴 **Two of the three fields are covered and the third cannot be**: the
   15/10 complaint named `zona` as well, `Account.Zona__c` exists, and **there is no
   `User.Zona__c` in source** for the handler to copy from. 🔑 Fabrizio Paganelli's 15/10
   words were _"se io cambio l'agente mi deve cambiare anche la categoria provvigioni
   cliente"_ — **the half that now works is the half he named**, and OI-468 is him reporting
   the other half. OI-248 stays `open`: zona is unsynced and nobody has checked what reads
   the stale copies.

3. 🟡 **[Two requests-sheet rows moved, and the sheet was read back to the technical lead](../The%20New%20Requests%20tracker%20of%2016%20December.md)**
   — row **14** (RID mandate, [OI-438](../items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md))
   from blank to **`Deployed`**, and row **16** from `TBD` to **`In UAT`**; sheet modified
   28/12 14:30:09Z by Anita Aga. The sheet now reads **5 `Deployed` + 10 `In UAT`** of
   nineteen rows. 🟢 Row 14's work was done on **21 December** — seven days and five reads
   for the record to catch up. 🔴 **Row 16 has no OI mapping and no commit, pull request or
   message anywhere in this sweep names it**; if it moved because `5cca29a` removed the
   duplicate-code guard, that is the same work as row 19 counted twice and nobody has said
   so. 🔑 **Anita Aga summarised the sheet to Aurel Mrruku at 13:40:20Z** — _"most are in
   UAT except 4, 8, 13, 14 and 17"_ — naming row 14 as unclear **fifty minutes before
   marking it `Deployed`**; the state of a delivered item was known to its author and to
   nobody else.

4. 🔴 **[PR #141 is four days open with not one event on it](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated.** `updated_at` is still **one second after creation**. No review, no
   comment, no push, no label. 🔴 **And no commit reached any branch of this repository on
   26, 27 or 28 December** — three days with no code at all, on the first working Monday
   after Christmas. 🔴🔑 **So the gap is widening**: the sheet now claims **ten** `In UAT`
   rows while the integration branch has had nothing added to it since **24 December**.

5. 🟢🔑 **Production has been completely silent for five consecutive days.** **Zero**
   Salesforce exception notifications of any kind across 24–28 December, confirmed by two
   differently-shaped queries. **Recorded as absence, not as a fix** — nothing was changed
   in OI-447, OI-423 or OI-459, and the two user ids OI-447 needs are now **twelve days**
   owed.

6. 🔑 **[The register's `not_built` entry for the agent fields is false in source](../items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)**
   — **OI-169 updated.** Under `not_built` against `INT-01` the register still says _"no
   agent, zona or provvigione field on User, Account, Lead or Order in the org or in
   force-app"_. **Source now carries ten such fields** plus the handler that maintains two
   of them. ⚠ **The register was not edited** — the entry asserts both _"in the org"_ and
   _"in force-app"_ and only the second can be settled from here, so it is flagged for the
   next `org-status-check` rather than half-rewritten.

7. 🟢 **26 and 27 December produced nothing at all.** No mail, no message, no Drive change,
   no commit, no pull-request activity, no meeting. The whole window's activity is one
   Monday.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **OI-468 terminates in the org**: whether a Flow
  writes `Categoria_Provvigioni_Cliente__c` on its own path, and which record page Fabrizio
  Paganelli is actually using, cannot be answered from source, and the repository holds no
  Flow metadata. So do five older questions: whether any of the ten `In UAT` rows is
  deployed anywhere, who `005SW00000R9XWh` and `005SW00000R9lJV` are (OI-447), whether the
  `Nome_Contatto_Principale__c` backfill has been run (OI-440), whether the Contact-versus-
  Account Notes list was already there (OI-435), and whether `Spread_Price__c` is net of
  discount (OI-444). `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which
  **does not exist**, reported as a documentation defect for a **fourteenth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Eighteenth consecutive
  run.** Nothing in this window changes a requirement: OI-468 is a defect report against
  behaviour the register never specified, and the two sheet rows are status edits. 🔑 **One
  divergence was found and deliberately left**: the `not_built` entry for `INT-01` is false
  in `force-app` (finding 6), and correcting only the half this run can verify would leave
  the org half asserted. ⚠ The
  `Stornata` → `Annullata` divergence on `DevMain` stands; correcting `state_machines` from
  a commit subject would be inventing a decision and still needs whoever renamed it.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text changed.
  ⚠ Stated explicitly because OI-468 is about a field-refresh behaviour that **no
  requirement specifies**: `grep` finds no acceptance criterion for the agent-change
  refresh anywhere in the register or either prose document, which is why the 15/10
  agreement lives only in OI-248. That absence belongs to OI-248 and OI-468, not to a
  register edit this run could make honestly.
- **No attachment was opened.** 🔒 `image001.png` rides on all three messages of the
  `Codice Agente` thread under the same name, which is the shape of an inline signature
  image rather than a screenshot; either way it was not downloaded and its content is not in
  these records.
- **The VISION, BE.MA, LIFE365, Magento, ROMI-ZUCCHET and MeshMesh material was not
  opened.** Different clients. The LIFE365 Gemini notes of 28/12 16:24:48Z and the Elena
  Spini DM thread of 14:49–16:10 CET belong to that project, not this one.
- **`BundleComponentTriggerHandler` (+75/-0) was still not read** — the OI-444 net-price
  question is unchanged and no new source touched it.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged. ⚠ Recorded for the brief: PR #141's +95 lines of Apex still carry no Apex
  test, and no test was added in this window because no code was written at all.
- **`JOURNAL.md` was not archived.** It holds well over the protocol's _"twenty most
  recent"_ entries. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **130 days**
  stale.

## Still unreachable

- 🔴 **Whether Fabrizio Paganelli can still reproduce the `codice agente` lag** after
  clearing his cache (OI-468) — one reply from him settles it, and nothing else does.
- 🔴 **Whether any org-only Flow writes `Categoria_Provvigioni_Cliente__c` or
  `Codice_Agente_Esterno__c`** (OI-468/OI-248). The repository holds **no Flow metadata**,
  so source cannot answer it.
- 🔴 **What was built for requests-sheet row 16**, and whether it is the same work as row 19
  counted twice — only Anita Aga can say.
- 🔴 **Whether PR #141 will be reviewed by anyone before it is merged** — four days open,
  and three consecutive pull requests with no review between them.
- 🔴 **Whether any of the ten `In UAT` rows is deployed to any org.** The sheet says `In
  UAT`, the repository says five of them are on an unmerged branch, and only the org
  settles it.
- 🔴 **Contact or Account for the Notes related list** (OI-435) — only Anita Aga can say.
- 🔴 **Whether a read-only formula is acceptable where the call said lookup, and whether
  the quote PDF needs the field too** (OI-440) — Elena Spini.
- 🔴 **Who will run the `Nome_Contatto_Principale__c` backfill on existing Accounts**, and
  when (OI-440).
- 🔴 **Whether removing the duplicate-code guard breaks the bundle component logic or the
  tranche rollups** (OI-436), and **Fabrizio Paganelli's decision on blocking bundles on a
  Vendita Standard**, owed since 21/12 with no date.
- 🔴 **Who `005SW00000R9XWh` and `005SW00000R9lJV` are** (OI-447). **Twelve days owed**, two
  ids, on the only production fault where class, line and users are all known.
- 🔴 **Whether the Academy duplicate messages were ever explained to the client and what
  remedy was chosen** (OI-467) — nothing in five days; **22 days to the 19 January
  edition**.
- 🔴 **Whether any Academy 2027 referente generated two sets of real tickets** (OI-467).
- 🔴 **A date for the scadenziario deploy** (OI-463), a client-facing commitment of 22
  December, and **whether that scope contains OI-75's availability rule**.
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Four days to the 1 January obligation**, and nobody has answered
  Fabrizio Paganelli on it since 17/12 09:44Z — while a different mail from him was
  answered in four hours on 28/12.
- 🔴 **Whether `Spread_Price__c` is net of discount, and of which discount** (OI-444).
- 🔴 **How many production Leads sit unconverted with both `Nome_Form_Origine__c` and
  `LeadSource` empty** since 18 December (OI-464).
- 🔴 **Whether a real WhatsApp message has ever reached a queue, and which components a
  `DevMain` deploy would overwrite** (OI-465).
- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`** (OI-459) —
  🟢 seven clear days, and nothing in this window addresses it.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the 21/12 call, now
  a **thirteenth** day owed (OI-431).
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date (OI-460);
  sheet row 8 still blank and still named by Anita Aga as one she cannot act on.
- 🔴 **Which Fase 1 / maintenance / chargeable position each sheet row holds** (OI-434), a
  **fifth** read without the column, and **where requests arriving after the triage are
  recorded at all** (OI-466, OI-467, OI-468 — none of the three is on the sheet).
- 🔴 **The anomaly report**, asked for outright on 16/12 and unanswered for a **twelfth**
  day (OI-446).
- 🔴 **Whether `Account.Zona__c` is still wanted on the agent section at all**, given that
  no `User.Zona__c` exists to refresh it from (OI-248).
- **A second recipient on the production notifications** — owed since 11 December, now
  **seventeen days**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date, and who
  maintains the WooCommerce plugin afterwards (OI-455).
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali`
  filters on** (OI-451).
- 🔒 **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`**, modified 21/12
  17:51:46Z and still not opened by any run.
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`) — not re-checked this run; **404 on ten
  prior verifications**, still a sharing request to raise.
