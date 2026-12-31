---
id: trace-2026-12-31-nightly
type: reference
status: active
updated: 2026-12-31
watermark_used: 2026-12-28T22:00Z
external_watermark: 2026-12-31T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-31 nightly

**Watermark for the next `requirements-check` run: 2026-12-31T22:00Z, single value.**

**Watermark used: 2026-12-28T22:00Z**, the `external_watermark` stated by
[the 28/12 nightly trace](Source%20trace%202026-12-28%20nightly.md), selected by `updated:`
frontmatter. **Three days** — Tuesday 29, Wednesday 30 and Thursday 31 December.
Scheduled nightly run, executed 2026-12-31 ~21:35Z.

🔴 **The 29 and 30 December runs are both lost.** Both posted reports to `C0BQD34LLF4`
saying their commits (`e73addf`, `fa86ce3`) could not be pushed; neither exists on any
branch, `origin/DevMain` is still at `38ff03b`, and the newest trace note was still
28 December. **So this run re-swept 29 and 30 December and re-did their write-back**, and
the window is three days rather than one. Recorded as
[a risk of its own](../risks/Risk%20-%20the%20nightly%20write-back%20is%20lost%20when%20the%20push%20is%20refused.md).

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch` first.
**Same opening pattern, a third consecutive run.** Working tree **clean** at start.
⚠ **`MAP.md`'s first 120 lines are ~149 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis"
of `org-status-check`** for regenerating the Flows page and **no such step exists** in
that file — pre-existing documentation defect, reported for a **seventeenth** run.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/28 -in:draft`, 50 requested, summary view | **2 threads, one of them new** — 🔑 `Errore su Ordini`, `amministrazione@pienissimo.com` → Elena Spini and Aurel Mrruku, cc Fabrizio Paganelli, **31/12 09:56:10Z**. The other is the known `Codice Agente` thread, **still 3 messages, unchanged** |
| **Gmail** | `get_thread 1a2cb87512ffc82e`, `PLAIN_TEXT` | **Both messages read in full.** The client's one-line request and Aurel Mrruku's 11:54:03Z diagnosis. 🔒 An inline `image001.png` rides on both; **not opened** |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/28` | 🟢🔑 **Zero threads.** **Not one production exception notification in three days** — no `LeadConversionTrigger` ([OI-447](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)), no `Update_Lead_Consent` ([OI-423](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)), no `OrderItemTrigger` ([OI-459](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)). With 24–28 December that is **eight consecutive clear days** |
| **Gmail** | `(subject:exception OR subject:error OR subject:Apex OR subject:"flow error" OR from:salesforce.com) after:2026/12/28` | **9 threads, none Pienissimo.** A VISION sandbox flow error (`Vape_Account_SCR_LatestVisit`, Vision org), two VapeItalia site-publish notices, two Daze security notices, a Marketing Cloud install, two account-verification mails. Run as a second, differently-shaped check on the same silence |
| **Gmail** | 21-keyword query (`pienissimo.com`, `mexal`, `biglietti`, `san marino`, `academy`, `ordini`, `agente`, …) `after:2026/12/28` | **13 estimated, one Pienissimo** — the same `Errore su Ordini` thread. The rest are VISION Jira, LIFE365 Gemini notes and calendar invitations, and a Twentyfourseven contract thread; other clients |
| **Gmail** | `after:2026/12/28`, unfiltered, 50 requested | **49 threads, one Pienissimo.** VISION/VapeItalia Jira and GitHub traffic dominates, plus VFL1, LIFE365, Atlassian and Slack newsletters. 🟢 **The mailbox is busy and the project's quiet is genuine** |
| **Gmail** | `in:sent after:2026/12/28`, 30 requested | **3 threads, one Pienissimo** — the 11:54:03Z reply. 🔑 **The only outbound Pienissimo mail in three days, and it went out within two hours of the client's question** |
| **Drive** | `modifiedTime > '2026-12-28T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc`, rich metadata | **14 files, none Pienissimo.** VFL1 estimates and blueprint, VISION data dictionary and Mulesoft integration sheet, Magento mapping, two Gemini note docs and their folders, a price-list sheet on a shared drive. 🟢 **No Pienissimo meeting folder, recording or transcript was created in three days** |
| **Drive** | `get_file_metadata` on the requests sheet | 🔑 **`modifiedTime` still 28/12 14:30:09Z** — **unchanged for three days**, a sixth consecutive read. `viewedByMeTime` 30/12 13:29:40Z is the lost 30/12 run's own open |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🔴 **0 messages.** Silent for a **tenth** consecutive day |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | **0 new messages.** Newest is still Elena Spini at 13:16:27 CET on 23/12 — **eight days**, so [OI-467](../items/OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md) was never taken further |
| **Slack** | `slack_read_channel C0A43NQLZ24` (`#team-romi-tech`) | **2 messages in the window, neither Pienissimo** — Riccardo Singh asking about Account Engagement → MC Next tag migration (29/12 16:22), Davide Losco's _"no, mi spiace"_, and Riccardo Singh's 30/12 10:33 _"farò il trailblazer"_ |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), read back past the watermark | 🔑 **26 messages on 29/12, and the 17:04–17:22 exchange is finding 2.** 🟢 **Nothing at all on 30 or 31 December** — the thread's newest message is 29/12 17:15:58 CET. The 10:40 block on Lead→Account conversion is **LIFE365**, not ours |
| **Slack** | `slack_read_thread D0B5QHS2T7H 1798560923.019409` | **1 reply.** Elena Spini _"ma c'era Fabri?"_ → Aurel Mrruku **"no"**, 29/12 17:22:40 CET |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **4 messages in the window.** 30/12 15:42:25 CET `Davide da UAT a produzione.docx` (triaged by the lost 30/12 run as **VFL1's**, not ours); and 🔑 **three `image.png` files on 31/12 at 16:18:05, 16:19:46 and 16:22:43 CET, posted with no text at all** |
| **Slack** | `slack_read_file` on all three images | **Opened and classified: Clockify timesheet week views for 1–9 December**, three clients mixed. Finding 6 |
| **Slack** | `slack_read_channel C0BQD34LLF4` (the nightly report group) | **The 29/12 and 30/12 reports are both there.** They are the only surviving record of those two runs; **no human replied to either** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-28`, by timestamp | **3 hits — the two nightly reports and a Google Calendar bot line.** 🔴 **No human mentioned this project in any channel in three days** |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **133 days** |
| **Fathom** | `list_meetings created_after 2026-12-28T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a seventy-second consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all --prune`, `log --all --since 2026-12-28T22:00:00Z`, all branch tips | **1 commit: `38ff03b`, the PR #141 merge, 29/12 14:05:17 +0100.** 🔴 **Nothing on 30 or 31 December, on any branch.** `origin/DevMain` has stood at `38ff03b` for two days |
| **GitHub** | `pulls?state=all&sort=updated`, 10 most recent | 🔑 **#141 merged 29/12 14:05:18Z by `aureliii`.** **No pull request has been opened since.** #138–#141 all opened by `anitaaga`, all merged by `aureliii` |
| **Repo** | all 29 `customMetadata/Residenza_Fiscale.*.md-meta.xml`; `MexalCustomerCreateService.cls:174-217` | **All read.** This is what produced finding 1 and turned the client mail's open question into a settled one |
| **Repo** | `grep` for `Value Segment`, `Boutique`, `PIE_SFDC`, `RT-26-0` across `notes/`, `REQUIREMENTS.md`, `MAP.md` | **No hits for any of them.** This is what classified the timesheet screenshots |
| **Repo** | `notes/items` max id | Max existing id **468** at start; 🔑 **OI-469 re-created and OI-470, OI-471, OI-472 allocated this run. Next free is 473** |

## Found

1. 🔴🔑 **[Salesforce sends an e-invoicing value Mexal rejects for every foreign country](../items/OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)**
   — **new [OI-470](../items/OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md).**
   The client could not invoice order `00009387` because **Mexal refused the customer
   anagrafica update that runs immediately before the order send** — so the order never
   left Salesforce. Aurel Mrruku answered **in one hour fifty-eight minutes**: Salesforce
   sends `Fatturazione elettronica` = `N` for German customers and **Mexal accepts only
   `P` or `S`**. 🔑 **Source settles the scope his mail left open.** All 29
   `Residenza_Fiscale__mdt` records were read: `IT` is `S`, `SM` is `P`, and **the other
   27 — every foreign country plus the `Altri_Paesi` catch-all — carry `N`.** So this is
   not a German problem; Germany is simply the first foreign customer to be invoiced.
   🔴 No client reply by the time of this sweep.

2. 🔴 **[Two more orders were found stuck, for a different reason](../items/OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md)**
   — **new [OI-471](../items/OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md).**
   Found while investigating the first: `00009366` of **15/12** and `00009423` of
   **22/12**, both rejected with _"Codice di pagamento errato o non codificato"_.
   Salesforce does not send that field, so ROMI believes — _"pensiamo"_ — the fault is on
   the customer's Mexal card. 🔴 **Both failed silently and stayed failed for sixteen and
   nine days**, unnoticed until an unrelated third order was chased. **Nothing detects the
   condition**, so three is the number someone happened to look for, not the number that
   exists.

3. 🔴 **[Whether the 2027 accounting year is open on Mexal is unanswered](../items/OI-472%20Whether%20the%202027%20accounting%20year%20is%20open%20on%20Mexal%20is%20unanswered.md)**
   — **new [OI-472](../items/OI-472%20Whether%20the%202027%20accounting%20year%20is%20open%20on%20Mexal%20is%20unanswered.md).**
   Asked by Aurel Mrruku in the same mail: _"Da domani gli invii da Salesforce useranno
   il 2027: se non è ancora aperto, l'ordine potrebbe essere rifiutato di nuovo."_
   🔑 Mexal keeps a separate table per calendar year — already in the record from
   16 November — and **the read side was designed around the boundary while nothing in
   the record covers the send side.** 🔴 Asked with under twelve hours to go and
   unanswered, and it **gates the re-send of all three stuck orders**.

4. 🟢🔑 **[PR #141 was merged on its fifth day](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated**, with OI-435, OI-436, OI-437, OI-440, OI-443 and OI-458.
   `38ff03b`, 29/12 14:05:18Z, by `aureliii`. 32 files, **+885/-79**. It puts sheet rows
   10, 12, 15, 19 and 20 onto `DevMain`, so **the 28 December "the gap is widening" is
   discharged.** 🔴 **But it is the fourth consecutive unreviewed merge** — #138, #139,
   #140 (merged in 86 seconds) and #141, all opened by Anita Aga, all merged by Aurel
   Mrruku, **0 reviews, 0 comments and no description on any.** 🔴 And **merged is not
   deployed**: no run has verified that `DevMain` ever reached a UAT org.

5. 🔴🔑 **[The client UAT walkthrough has no date](../items/OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md)**
   — **[OI-469](../items/OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md)
   re-created.** Elena Spini, DM, 29/12 17:05:20 CET: _"mi dici solo quando vogliamo far
   vedere a Fabrizio il tutto in UAT?"_ — the first client walkthrough proposed anywhere
   in this record, raised three hours after the merge that makes it possible. **All six
   replies in the next four minutes are about the meeting, not the date**, and it was
   deferred to _"appena torniamo dalle vacanze"_ with no date attached. 🔴 The
   `[PIENISSIMO] - Follow-up Interno` slot **did not convene** — no invitation, no notes,
   no folder, no recording — while the same day's LIFE365 and VISION calls each produced
   all three. ⚠ Attribution to Fabrizio Paganelli is **inferred, not stated**; a second
   Fabrizio exists ROMI-side.

6. ⚠ **Three Clockify timesheet screenshots, posted with no text, and one of them is
   booked to Pienissimo.** Anita Aga → Aurel Mrruku, 31/12 16:18–16:22 CET. Opened and
   classified: week views covering **1–9 December** across three project codes —
   `[RT-26-0003 VFL1] … VIA FRATELLI LOMBARDI 1`, `[VISION_VAPE_ITALIA] … VISION SRL`,
   and on **Wed 9 December** one entry tagged
   **`[PIE_SFDC_MKTG] Pienissimo - Salesforce Core e Marketing Cloud (RT)`**. 🔑 **The
   work that entry describes — a monthly "Value Segment" calculation, a "Boutique" field
   on `User`, Customer Requests moving `Aperta` → `Arrivata` on product stock — matches
   nothing in this project.** `grep` finds **no `Value Segment`, no `Boutique`, no
   `PIE_SFDC`** anywhere in `notes/`, `REQUIREMENTS.md` or `MAP.md`, and the vocabulary is
   the VFL1/VISION retail domain. ⚠ **Whose timesheet it is was not established and no
   conclusion is drawn here** — the messages carry no text, and calling it a misbooking
   would be inventing one. **No OI was minted**: item ids are client-facing tracker
   numbers and an internal time-entry question is not one. Recorded for a human.

7. 🟢🔑 **Production has been silent for eight consecutive days.** **Zero** Salesforce
   exception notifications of any kind across 24–31 December, confirmed on each sweep by
   two differently-shaped queries. **Recorded as absence, not as a fix** — nothing was
   changed in OI-447, OI-423 or OI-459, and the two user ids OI-447 needs are now
   **fifteen days** owed.

8. 🔴 **30 and 31 December produced almost nothing.** No commit on any branch, no pull
   request, no Drive change, no meeting, no message in any project channel. The whole
   window's project activity is one merge on 29 December and one mail exchange on
   31 December.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🔴 **OI-470 terminates there**: whether
  production's `Residenza_Fiscale__mdt` carries the same 27 `N` rows as `force-app`
  cannot be answered from source, and [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)
  already establishes that **one row of this very table was edited live in production and
  never brought back**. So do the older questions: whether `DevMain` has ever been
  deployed to any UAT org (now the premise under OI-469 and ten sheet rows), whether an
  org-only Flow writes `Categoria_Provvigioni_Cliente__c` (OI-468/OI-248), who
  `005SW00000R9XWh` and `005SW00000R9lJV` are (OI-447), whether the
  `Nome_Contatto_Principale__c` backfill has been run (OI-440), and whether
  `Spread_Price__c` is net of discount (OI-444). `requirements-check` is read-only on the
  org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which
  **does not exist**, reported as a documentation defect for a **seventeenth** run.
- **The requirement register was not touched — stays v1.6. 🔴 Twenty-first consecutive
  run.** Nothing in this window changes a requirement. ⚠ Stated explicitly for OI-470,
  because it is the closest call this record has had: `grep` finds **no acceptance
  criterion anywhere** in the register or either prose document for which
  `Fatturazione elettronica` value Salesforce must send per country. The 27 wrong rows are
  therefore a **defect against an unwritten rule**, and the right value is the open
  question in OI-470 — writing one into the register from a mail that asks the client
  which value to use would be inventing the decision. 🔑 **It should be written once the
  client answers**, and that is the first register edit this record has had a reason to
  make in three weeks.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text
  changed, for the reason just given.
- **The `not_built` divergence found on 28/12 is still deliberately left.** The register's
  `INT-01` entry asserts both _"in the org"_ and _"in force-app"_ and only the second can
  be settled from here. Flagged again for `org-status-check`.
- **No attachment was opened.** 🔒 `image001.png` rides on both messages of the
  `Errore su Ordini` thread under the same name — the shape of an inline signature image.
  Not downloaded; its content is not in these records.
- **The VISION, VapeItalia, VFL1, LIFE365, Magento, Twentyfourseven and MeshMesh material
  was not opened.** Different clients. ⚠ The two VFL1/VISION timesheet columns in finding
  6 were read only far enough to classify the third.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged. ⚠ Recorded for the brief: the +885 lines merged in `38ff03b` carry no
  Apex test, and none was added in this window because **no code was written at all after
  the merge**.
- **`JOURNAL.md` was not archived.** It holds well over the protocol's _"twenty most
  recent"_ entries. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **133 days**
  stale.

## Still unreachable

- 🔴 **Which value Salesforce must send for `Fatturazione elettronica` outside Italy —
  `P` or `S` — and whether one value serves every foreign country** (OI-470). Only the
  client answers it, and **three stuck orders wait on it**.
- 🔴 **Whether the 2027 accounting year is open on Mexal** (OI-472). Asked with twelve
  hours to spare, unanswered, and the boundary is **tomorrow**.
- 🔴 **Whether production's `Residenza_Fiscale__mdt` matches the 29 rows in `force-app`**
  (OI-470/OI-404). Source cannot answer it and OI-404 proves the two have diverged before.
- 🔴 **How many other orders are sitting unsent to Mexal** (OI-471). Nothing reports the
  condition; three is the number that was looked for.
- 🔴 **Whether the payment code on the customer's Mexal card is the real cause** (OI-471)
  — only Fabrizio Paganelli can look.
- 🔴 **Whether `DevMain` has ever been deployed to a UAT org.** Ten sheet rows and the
  whole of OI-469 rest on it, and the only evidence is the sheet's own column.
- 🔴 **A date for the client UAT walkthrough, and what _"il tutto"_ covers** (OI-469).
  Earliest working answer is **Monday 4 January**.
- 🔴 **Whether anyone read any of the four merged pull requests** — GitHub records no
  review, no comment and no description on #138, #139, #140 or #141.
- 🔴 **Whose Clockify timesheet was posted on 31/12, and whether the 9 December entry
  booked to Pienissimo belongs there** — only Anita Aga and Aurel Mrruku can say.
- 🔴 **Whether Fabrizio Paganelli can still reproduce the `codice agente` lag** after
  clearing his cache (OI-468) — three days, no reply.
- 🔴 **Whether an org-only Flow writes `Categoria_Provvigioni_Cliente__c` or
  `Codice_Agente_Esterno__c`** (OI-468/OI-248). The repository holds **no Flow metadata**.
- 🔴 **What was built for requests-sheet row 16** — third sweep asking; only Anita Aga
  can say.
- 🔴 **Why the nightly push keeps being refused.** **Four losses, no diagnosis**, named
  under "needs a human" on three consecutive nights with no reply.
- 🔴 **Contact or Account for the Notes related list** (OI-435) — merged either way.
- 🔴 **Whether a read-only formula is acceptable where the call said lookup, whether the
  quote PDF needs the field, and who runs the `Nome_Contatto_Principale__c` backfill**
  (OI-440) — Elena Spini. Now merged with none of the three answered.
- 🔴 **Whether removing the duplicate-code guard breaks the bundle component logic or the
  tranche rollups** (OI-436), and **Fabrizio Paganelli's decision on blocking bundles on a
  Vendita Standard**, owed since 21/12 with no date.
- 🔴 **Who `005SW00000R9XWh` and `005SW00000R9lJV` are** (OI-447). **Fifteen days owed.**
- 🔴 **Whether the Academy duplicate messages were ever explained to the client and what
  remedy was chosen** (OI-467) — nothing in eight days; **19 days to the 19 January
  edition**.
- 🔴 **Whether any Academy 2027 referente generated two sets of real tickets** (OI-467).
- 🔴 **A date for the scadenziario deploy** (OI-463), a client-facing commitment of
  22 December, and **whether that scope contains OI-75's availability rule**.
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Fourteen days unanswered**, and the obligation lands tomorrow.
- 🔴 **Whether `Spread_Price__c` is net of discount, and of which discount** (OI-444).
- 🔴 **How many production Leads sit unconverted with both `Nome_Form_Origine__c` and
  `LeadSource` empty** since 18 December (OI-464).
- 🔴 **Whether a real WhatsApp message has ever reached a queue** (OI-465).
- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`** (OI-459) —
  🟢 ten clear days, and nothing in this window addresses it.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the 21/12 call,
  now a **sixteenth** day owed (OI-431).
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date
  (OI-460); sheet row 8 still blank.
- 🔴 **Which Fase 1 / maintenance / chargeable position each sheet row holds** (OI-434), a
  **sixth** read without the column, and **where requests arriving after the triage are
  recorded at all** — OI-466, OI-467, OI-468, OI-470, OI-471 and OI-472 are on none of
  its rows.
- 🔴 **The anomaly report**, asked for outright on 16/12 and unanswered for a
  **fifteenth** day (OI-446). It is the thing that would have caught all five known Mexal
  order failures.
- **A second recipient on the production notifications** — owed since 11 December, now
  **twenty days**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date (OI-455).
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali`
  filters on** (OI-451).
- 🔒 **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`**, modified 21/12
  17:51:46Z and still not opened by any run.
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`) — not re-checked this run; **404 on
  ten prior verifications**, still a sharing request to raise.
