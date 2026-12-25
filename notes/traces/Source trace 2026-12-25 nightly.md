---
id: trace-2026-12-25-nightly
type: reference
status: active
updated: 2026-12-25
watermark_used: 2026-12-23T22:00Z
external_watermark: 2026-12-25T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-25 nightly

**Watermark for the next `requirements-check` run: 2026-12-25T22:00Z, single value.**

**Watermark used: 2026-12-23T22:00Z**, the `external_watermark` stated by
[the 23/12 nightly trace](Source%20trace%202026-12-23%20nightly.md), selected by `updated:`
frontmatter. **Two days** — Thursday 24 and Friday 25 December. Scheduled nightly run,
executed 2026-12-25 ~21:35Z.

## 🔴🔑 The 24 December run happened and its commit was lost

**A nightly run executed on 24 December at ~22:47 CET and posted its report to
`C0BQD34LLF4`.** Its own report states the outcome: _"Commit `fd141d7` exists locally on
`DevMain` but is NOT pushed — the push was refused by this session's auto-mode approval
policy."_ The container was then reclaimed.

**Nothing of it reached the repository.** `fd141d7` is not a valid object in this clone,
`origin/DevMain` stands at `5cd22f5` (the **23/12** nightly commit), the newest trace note
is 23/12, and the next free item id is still **468**. The 24/12 run allocated no new ids,
so there is no renumbering risk.

🔑 **This run therefore re-swept 24 December from the sources and re-did its write-back**,
and swept 25 December as well. This is the second occurrence of this failure mode — the
**3 December** run was lost the same way, as [MAP.md](../../MAP.md) records under 2026-12-04.
The 24/12 Slack report is cited below as evidence of the lost run, not as a source of fact:
every finding here was independently re-verified against Gmail, Drive, Slack, git and GitHub.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch` first.
**Sixty-first run, same opening pattern.** Working tree **clean** at start.
⚠ **`MAP.md`'s first 130 lines are ~147 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis" of
`org-status-check`** for regenerating the Flows page and **no such step exists** in that
file — pre-existing documentation defect, reported for a **thirteenth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/23 -in:draft`, 50 requested, summary view | **3 estimated, 3 threads, all 23/12 and all already held** — the Blu srl reply, the kanban answer, the `LeadConversionTrigger` exception. 🟢 **Nothing on 24 or 25 December** |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/23` | **4 threads, newest 23/12 15:28:30Z.** 🟢🔑 **Not one production exception on either day**: no `LeadConversionTrigger` ([OI-447](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md), first clear day after the fourth failure), no `Update_Lead_Consent` ([OI-423](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md), second), no `OrderItemTrigger` ([OI-459](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md), fourth). The rest are Zucchet verification notices and a Twentyfourseven `BrandAccessBatch` failure — other clients |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito" OR omaggio OR academy OR whatsapp OR fattura) after:2026/12/23` | **6 estimated, nothing new for this project.** Only the two 23/12 client threads already held, plus other clients and noise — a polycode delivery-failure bounce, two Jira notifications, the Jira weekly digest and a 247.it commercial thread |
| **Gmail** | `after:2026/12/24`, unfiltered, 50 requested — run to confirm the silence was real and not a connector fault | **6 threads, none Pienissimo.** Two Slack invitations from Twentyfourseven, an Atlassian survey, a GitHub device verification, a VISION sandbox site-publish notice and a Salesforce marketing mail. 🟢 **The mailbox is live and the project's silence is genuine** |
| **Gmail** | `in:sent after:2026/12/23`, 30 requested | **2 threads, newest 23/12 17:20Z, neither Pienissimo.** 🔴 **Not one outbound mail of any kind from this account on 24 or 25 December**, and no Pienissimo mail for a fourth consecutive day |
| **Drive** | `modifiedTime > '2026-12-23T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc`, rich metadata | **1 file, and it is the Pienissimo one.** 🔑 **`New Requests 16.12`** (`1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8`), owner Elena Spini, **modified 24/12 16:33:39Z by Anita Aga**. 🟢 Nothing else in the whole Drive moved in two days. 🟢 **No Pienissimo meeting folder, recording or transcript was created** |
| **Drive** | `read_file_content` on the requests sheet | **Read in full, 20 rows, `A1:E20`.** 🔑 **Five rows moved to `In UAT`** — 10, 12, 15, 19, 20. Columns still `Id, Richiesta, Stato, Priorita, Note`; 🔴 **`Owner` still absent**, fourth read running |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🔴 **0 messages.** Silent for a **fourth** consecutive day; no weekly status |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | **0 messages.** Silent since 13:16:27 CET on 23/12 — so [OI-467](../items/OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md) was not taken further |
| **Slack** | `slack_read_channel C0A43NQLZ24` (`#team-romi-tech`) | **0 messages** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | **0 messages.** 🟢 The plaintext-credential posts of 22 and 23 December did not recur |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **0 messages.** 🔑 **So the day's five commits were never discussed with anyone**, where the 23/12 allocation at least appeared in this DM |
| **Slack** | `slack_read_channel C0BQD34LLF4` (the nightly report group) | **1 message — the lost 24/12 run's own report**, 24/12 22:47:37 CET. Read in full; it is the evidence for the section above |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-23`, by timestamp | **2 hits, both this account's own nightly reports** (`[PIENISSIMO]` 24/12 22:47:37, `[VFL1]` 24/12 23:33:56). **No human mentioned this project anywhere in Slack for two days** |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **127 days** |
| **Fathom** | `list_meetings created_after 2026-12-23T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-eighth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all --prune`, `log --all --since 2026-12-23T22:00:00Z` | **5 commits, all Anita Aga, all on `ModificationsRequiredByClient2`, all 24 December**: `4311e40` (10:17:33+01:00), `917efb5` (10:46:57), `a94b9f9` (11:59:09), `5cca29a` (17:05:52), `54833ea` (17:09:58). 🔴 **Nothing on 25 December. `DevMain` unchanged at `5cd22f5`** |
| **Git** | `git show` on all five commits, and the full diff of `ContactTriggerHandler.cls`, `QuoteManageProductsController.cls`, both `Sottocategoria__c` fields, both new `Nome_Contatto_Principale__c` fields, `Quote_Record_Page.flexipage`, `Contact_Record_Page_Three_Column.flexipage` and one dashboard | **All read.** This is what produced the four diagnoses in **Found** below |
| **GitHub** | `pulls?state=all&sort=updated`, then `pulls/141`, its `reviews`, `issues/141/comments`, `commits` and `files` | 🔴 **PR #141 open.** _"Modifications required by client2"_, `anitaaga`, created **24/12 16:59:32Z**, **not merged**, mergeable, **no description**, 5 commits, **32 files, +885/-79**, **0 reviews, 0 comments**. `updated_at` still 24/12 16:59:33Z — **no activity on it on 25 December** |
| **Repo** | `notes/items` max id; OI-425, OI-435, OI-436, OI-437, OI-440, OI-443, OI-458, OI-467 read | Max existing id **467**, 423 item notes. **None allocated this run.** 🔑 **Next free is still 468** |

## Found

1. 🔴🔑 **The 24 December nightly run was lost before it reached the repository** — see
   the section above. Its sweep was correct and its write-back is gone. This run
   re-did it. **Second occurrence; the 3 December run went the same way.**

2. 🟢🔑 **[Five more requests-sheet rows moved to `In UAT`, and all three blocked Highs moved](../The%20New%20Requests%20tracker%20of%2016%20December.md)**
   — rows **10** ([OI-443](../items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)),
   **12** ([OI-440](../items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)),
   **15** ([OI-437](../items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)),
   **19** ([OI-436](../items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)) and
   **20** ([OI-458](../items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)),
   sheet modified 24/12 16:33:39Z by Anita Aga. The sheet now reads **4 Deployed + 9 In
   UAT** of nineteen request rows. 🔑 **Rows 12, 19 and 20 are the exact three Highs the
   23/12 run recorded as stuck behind unanswered questions** — so that was a one-day lag,
   not a triage rule. 🔴 But `In UAT` is **less** true than yesterday: these five sit on a
   developer branch, not on `DevMain`.

3. 🔴🔑 **[A third consecutive unreviewed pull request, and this one is still open](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated.** PR **#141**, 32 files, **+885/-79**, **0 reviews, 0 comments, no
   description**, opened **17:59 CET on Christmas Eve** fifty minutes after the last
   commit. With #139 and #140 that is **76 files and +2,217 lines across three pull
   requests with no review between them**. 🔴 **Nothing of 24 December has reached
   `DevMain`.**

4. 🔑 **[OI-436 is diagnosed, and the cause was a Map key collision](../items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)**
   — **OI-436 updated, `uncertain:` answered.** The one-line-per-product-code rule was
   **not** a validation rule, a flow or standard behaviour: `QuoteManageProductsController`
   keyed the submitted rows into `Map<Id, ProductSelection> selectionByEntryId`, so a
   repeated product **overwrote the first row and vanished** before any line was inserted.
   `5cca29a` replaces it with a `Set<Id>` catalogue lookup and iterates the request,
   allowing a repeat only when `context.isStandardOpportunity` — exactly row 19's scope.
   🔴 **The duplicate-bundle hole Aurel Mrruku predicted on 21/12 is open, as predicted**,
   and the bundle/tranche-rollup impact is still unassessed by anyone.

5. 🟡🔑 **[OI-440 was built as a formula where the call said lookup](../items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)**
   — **OI-440 updated.** `4311e40` adds `Account.Nome_Contatto_Principale__c` maintained by
   `ContactTriggerHandler` (+72, mirroring the existing primary-contact-email pattern) and
   `Quote.Nome_Contatto_Principale__c` as a **formula** on
   `Opportunity.Account.Nome_Contatto_Principale__c`. 🔴 Four gaps: a formula is not the
   lookup Elena Spini named, **the quote PDF was not touched**, **`Record.ContactId` was
   removed from the quote record page** rather than supplemented, and **a backfill of
   existing Accounts is required with no owner and no date** — the method is `public`
   precisely so it can be run.

6. 🟢🔑 **[OI-458 is located, on different objects than the note inferred](../items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)**
   — **OI-458 updated, `uncertain:` corrected.** `Pienissimo Lab` went onto
   `Sottocategoria__c` of **Lead and Opportunity** with five record types, under the
   controlling values `Cassa Zucchetti` and `Corso` — **not** onto a product picklist.
   ⚠ The commit subject claims a `Categoria` change the diff does not contain.
   🔴 **It is not [OI-459](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)'s
   missing edition mapping**, which is untouched.

7. 🟡 **[OI-437 was answered with a dashboard filter, which is a view control](../items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)**
   — **OI-437 updated.** `a94b9f9` puts an owner filter on **five** home-page dashboards
   with a new `Fatture_per_Agente` report type. 🔴 The tutor still lands on company-wide
   figures and must select themselves; it restricts nothing. 🔴 The filter's options are
   **eleven individuals hard-coded into the metadata**, which goes stale on every staffing
   change — and one of them is
   [Sabatino Rinaldi](../people/Sabatino%20Rinaldi%20-%20Pienissimo%20project%20lead.md),
   whom [OI-455](../items/OI-455%20Sabatino%20Rinaldi%20has%20resigned%20and%20the%20client%20marketing%20side%20has%20no%20owner.md)
   records as having resigned. 🔒 The names are not reproduced in the records.

8. 🔴 **[A Notes related list was added to a page nobody asked for](../items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)**
   — **OI-435 updated.** `54833ea` is titled _"added note related list on account"_ and the
   **only** file it changes is `Contact_Record_Page_Three_Column.flexipage`, with
   `parentFieldApiName = Contact.Id`. ⚠ Which object was intended is **not established**.
   🔑 Elena Spini told the client on 17/12 that Account already had it, and the client
   confirmed on 21/12 — so either this is redundant and unrequested, or that statement was
   not true. Sheet row 17 is still blank.

9. 🟢🔑 **Production was completely quiet for two days.** **Zero** Salesforce exception
   notifications of any kind: `LeadConversionTrigger` clear for the first time since its
   fourth failure, the consent flow a second day, `OrderItemTrigger` a fourth.
   **Recorded as absence, not as a fix** — nothing was changed in any of the three.

10. 🟢 **25 December produced nothing at all.** No mail, no message, no Drive change, no
    commit, no pull-request activity, no meeting. Christmas Day.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Five of this run's questions terminate in the
  org**: whether any of the nine `In UAT` rows is deployed anywhere, who
  `005SW00000R9XWh` and `005SW00000R9lJV` are (OI-447), whether the
  `Nome_Contatto_Principale__c` backfill has been run (OI-440), whether the Contact-versus-
  Account Notes list was already there (OI-435), and whether `Spread_Price__c` is net of
  discount (OI-444). `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which
  **does not exist**, reported as a documentation defect for a **thirteenth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Seventeenth consecutive
  run.** Nothing in the 24 December work changes a requirement: five of the six commits
  implement sheet rows already carried as items, and the sixth is a layout. ⚠ The
  `Stornata` → `Annullata` divergence on `DevMain` stands; correcting `state_machines` from
  a commit subject would be inventing a decision and still needs whoever renamed it.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text
  changed. ⚠ Stated explicitly because OI-436 removes a deliberate design guard: the
  constraint was **never written into the register** in the first place, so there is nothing
  there to amend. That absence is itself the finding, and it belongs to OI-436, not to a
  register edit this run could make honestly.
- **`BundleComponentTriggerHandler` (+75/-0) was still not read** — the OI-444 net-price
  question is unchanged from 23/12 and no new source touched it.
- **No attachment was opened.** None arrived in the window.
- **The VISION, IUAD, ROMI-ZUCCHET, LIFE365, 247.it and Twentyfourseven material was not
  opened.** Different clients.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged. ⚠ Recorded for the brief: PR #141 adds **+95 lines of Apex** across
  `ContactTriggerHandler` and `QuoteManageProductsController` and **no Apex test**; its only
  test file is an LWC jest suite, which does not move the coverage gate.
- **`JOURNAL.md` was not archived.** It holds well over the protocol's _"twenty most
  recent"_ entries. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **127 days**
  stale.

## Still unreachable

- 🔴 **Whether any of the nine `In UAT` rows is deployed to any org.** The sheet says `In
  UAT`, the repository says five of them are on an unmerged branch, and only the org
  settles it.
- 🔴 **Whether PR #141 will be reviewed by anyone before it is merged** — three pull
  requests and +2,217 lines without a review between them.
- 🔴 **Contact or Account for the Notes related list** (OI-435) — only Anita Aga can say.
- 🔴 **Whether a read-only formula is acceptable where the call said lookup, and whether
  the quote PDF needs the field too** (OI-440) — Elena Spini.
- 🔴 **Who will run the `Nome_Contatto_Principale__c` backfill on existing Accounts**, and
  when (OI-440).
- 🔴 **Whether removing the duplicate-code guard breaks the bundle component logic or the
  tranche rollups** (OI-436), and **Fabrizio Paganelli's decision on blocking bundles on a
  Vendita Standard**, owed since 21/12 with no date.
- 🔴 **Who `005SW00000R9XWh` and `005SW00000R9lJV` are** (OI-447). **Nine days owed**, two
  ids, on the only production fault where class, line and users are all known.
- 🔴 **Whether the Academy duplicate messages were ever explained to the client and what
  remedy was chosen** (OI-467) — nothing on 24 or 25 December; **25 days to the 19 January
  edition**.
- 🔴 **Whether any Academy 2027 referente generated two sets of real tickets** (OI-467).
- 🔴 **A date for the scadenziario deploy** (OI-463), a client-facing commitment of 22
  December, and **whether that scope contains OI-75's availability rule**.
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Six days to the 1 January obligation**, and nobody has answered
  Fabrizio Paganelli since 17/12 09:44Z.
- 🔴 **Whether `Spread_Price__c` is net of discount, and of which discount** (OI-444).
- 🔴 **How many production Leads sit unconverted with both `Nome_Form_Origine__c` and
  `LeadSource` empty** since 18 December (OI-464).
- 🔴 **Whether a real WhatsApp message has ever reached a queue, and which components a
  `DevMain` deploy would overwrite** (OI-465).
- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`** (OI-459) —
  🟢 four clear days, and the 24/12 picklist work does **not** address it.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the 21/12 call, now
  a **tenth** day owed (OI-431).
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date (OI-460);
  sheet row 8 still blank.
- 🔴 **Which Fase 1 / maintenance / chargeable position each sheet row holds** (OI-434), a
  **fourth** read without the column, and **where requests arriving after the triage are
  recorded at all** (OI-466, OI-467 — neither is on the sheet).
- 🔴 **The anomaly report**, asked for outright on 16/12 and unanswered for a **ninth** day
  (OI-446).
- **A second recipient on the production notifications** — owed since 11 December, now
  **fourteen days**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date, and who
  maintains the WooCommerce plugin afterwards (OI-455) — sharpened this run, because his
  name is now hard-coded into five dashboard filters.
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali`
  filters on** (OI-451).
- 🔒 **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`**, modified 21/12
  17:51:46Z and still not opened by any run.
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`) — not re-checked this run; **404 on ten
  prior verifications**, still a sharing request to raise.
