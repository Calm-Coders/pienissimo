---
id: trace-2026-12-23-nightly
type: reference
status: active
updated: 2026-12-23
watermark_used: 2026-12-22T22:00Z
external_watermark: 2026-12-23T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-23 nightly

**Watermark for the next `requirements-check` run: 2026-12-23T22:00Z, single value.**

**Watermark used: 2026-12-22T22:00Z**, the `external_watermark` stated by
[the 22/12 nightly trace](Source%20trace%202026-12-22%20nightly.md), selected by `updated:`
frontmatter. **One day** — Wednesday 23 December. Scheduled nightly run, executed
2026-12-23 ~21:35Z.

🟢🔑 **The best day this record has had in a month, with one new fault and one old one that
got worse.** The 21 December triage call produced delivered work for the first time — four
requests-sheet rows moved to `In UAT` and the repository matches them row for row — two items
were closed, and the only two recurring production faults stayed quiet. Underneath it, a new
duplicate-messaging fault the client has not been told about, and a fourth lead-conversion
failure that overturns a week-old reading.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch origin`
first. **Sixtieth run, same opening pattern.** Working tree **clean** at start, `DevMain`
at **`dfbfcd8`** — the merge of PR #140, so **human work landed on `DevMain` today**, the
first time in this record's recent runs that the branch was not left at a nightly commit.

⚠ **`MAP.md`'s first 130 lines are ~147 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis" of
`org-status-check`** for regenerating the Flows page and **no such step exists** in that
file — pre-existing documentation defect, reported for a **twelfth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/22 -in:draft`, 50 requested, summary view | **4 estimated, 4 threads. 🔑 Two new**: the `LeadConversionTrigger` exception of 14:25:29Z and the reply on `Visibilita Stato in visualizzazione kanban` (11:03:57Z). The Blu srl thread carries a new message (14:46:16Z); the fourth is the 22/12 consent error already held |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/22` | **6 threads, 1 new for this project** — the `LeadConversionTrigger` exception. 🟢 **No `Update_Lead_Consent` failure and no `OrderItemTrigger` failure on 23 December.** The rest are Zucchet verification-method notices and a Twentyfourseven `BrandAccessBatch` failure — other clients |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito" OR omaggio OR academy OR whatsapp OR fattura) after:2026/12/22` | **11 estimated, nothing new for this project.** Adds only other clients and noise: two Jira notifications (ViaFratelliLombardi, VISION-VAPEITALIA), a Jira weekly digest, a LIFE365 invitation for **Mon 28 Dec 16:00**, LIFE365 meeting records of 22/12, the VISION Gemini notes, a 247.it commercial thread and a delivery-failure bounce |
| **Gmail** | `in:sent after:2026/12/22`, 30 requested | **3 threads, none Pienissimo.** 🔴 **Not one outbound Pienissimo mail was sent by this account all day — a second consecutive day.** The day's two client-facing mails are Elena Spini's. The rest are polycode, ROMI-ZUCCHET and 247.it |
| **Gmail** | `get_thread`/`get_message` in full on `1a29e33cb720bb92`, `1a2a35e06b884819`, `1a2a34afc1d658d5` | **All three read in full.** The kanban thread carries Elena Spini's answer and confirms the object; the Blu srl message quotes the whole chain, including Elena Spini's 22/12 18:19 CET reply with _"gia lavorando in UAT"_. 🔒 Eleven `image00*`/`~WRD*` signature and screenshot artefacts across the two client threads — **not opened** |
| **Drive** | `modifiedTime > '2026-12-22T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc` | **14 files, 1 Pienissimo.** 🔑 **`New Requests 16.12`** (`1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8`), owner Elena Spini, **modified 16:38:54Z by Anita Aga**. Everything else is VISION, IUAD, ROMI-ZUCCHET (a 3CX transcript created 16:01Z) or ROMI internal (the Christmas leave plan). 🟢 **No Pienissimo meeting folder, recording or transcript was created today** |
| **Drive** | `read_file_content` on the requests sheet | **Read in full, 20 rows, `A1:E20`.** 🔑 **Four rows moved to `In UAT`** — 6, 7.1, 7.2, 11. Columns still `Id, Richiesta, Stato, Priorita, Note`; 🔴 **`Owner` still absent**, third read running |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🔴 **0 messages.** Silent for a second consecutive day |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | 🔑 **9 messages, 11:14–13:16 CET, all new** — the duplicate-message report, Fabrizio Mastracci's full analysis, and Elena Spini's reading of the cause → **new OI-467**, **OI-456 resolved**. No threads on any of them |
| **Slack** | `slack_read_channel C0A43NQLZ24` (`#team-romi-tech`) | **3 messages, none Pienissimo** — a Marketing Cloud Engagement question from Riccardo Singh with a 6-reply thread, and a name hand-off. ⚠ The thread was **not** opened: nothing in the parent names this project |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | **22 messages, 15:53–17:12 CET, none Pienissimo** — the ROMI-ZUCCHET 3CX integration fault and small talk. ⚠ **A plaintext password was posted at 17:10:30 CET** for another client's integration user. 🔒 Recorded as having happened; the value is **not** copied. **Second consecutive day a credential has appeared in a DM** |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **14 messages, mostly another client (`VFL1-45`) and a stand-up link.** The Pienissimo line is Anita Aga at 14:49:04 CET — _"a te vazhdoj me requstat qe kan tek pienissimo"_ — acknowledged _"po"_ at 15:16:36. 🔑 **That is the only recorded allocation of the day's sheet work, and it is in Albanian in a DM** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-22`, by timestamp | **1 hit**, the Anita Aga DM line above. Nothing in any channel this run had not read |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **125 days** |
| **Fathom** | `list_meetings created_after 2026-12-22T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-sixth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-22T22:00:00Z` | **5 commits.** Anita Aga: `8503335` (credit-note custom component, 15:04:38+01:00), `e8be74a` (_"new opportunity bug fix"_, 15:05:39), `25d39f1` (community-page event dates, 15:37:10), `0cd5015` (bundle component/tranche related lists, 17:06:00), `758322a` (Opportunity field on the custom component, 17:39:59). Two merge commits by `aureliii`: `37c764d` (PR #139, 15:10:58) and `dfbfcd8` (PR #140, 17:57:14) |
| **GitHub** | `pulls?state=all&sort=updated`, then `pulls/139`, `pulls/140`, their `reviews` and `issues/N/comments`, and `pulls/N/files` | 🔴🔑 **Both merged, both unreviewed.** **#139** `anitaaga`, `DevMain21/12` → `DevMain`, created 21/12 13:26:45Z, **merged 23/12 14:10:59Z by `aureliii`**, 6 commits, **27 files, +879/-82**, **0 reviews, 0 comments** — and it carries `Tranche__c.Stato__c`/`Stato_Scadenza__c` **`Stornata` → `Annullata`**. **#140** _"Requestsa after prod go live"_, `RequestsaAfterProdGoLive` → `DevMain`, created **16:55:48Z**, **merged 16:57:14Z** (**86 seconds**), 3 commits, **17 files, +453/-26**, **0 reviews, 0 comments** |
| **Repo** | `notes/items` max id; OI-434, OI-447, OI-456, OI-458, OI-463, OI-466 read | Max existing id **466** before this run; **one allocated, 467**. 🔑 **Next free is 468** |

## Found

1. 🟢🔑 **[The triage sheet produced delivered work, two days after the call](../The%20New%20Requests%20tracker%20of%2016%20December.md)**
   — **four rows moved to `In UAT` in one day**, and the repository matches them row for row:
   row **6** → [OI-430](../items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)
   (`participantRegistrationPage` + `ParticipantRegistrationController`), rows **7.1/7.2** →
   [OI-444](../items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)
   (`Spread_Price__c` with a 75-line trigger handler, and a new
   `Bundle_Tranch__c.Totale_Netto__c`), row **11** →
   [OI-441](../items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)
   (new `Opportunity.Iniziativa_Cliente__c`). All merged in **PR #140** at **16:57:14Z**,
   nineteen minutes after the sheet was updated. 🟢 **Three of the four are High.** 🔴 The three
   Highs that did not move are the three with an unanswered question in front of them
   (OI-440, OI-436, OI-458); 🔴 still no Fase 1 / maintenance / chargeable column.

2. 🔴🔑 **[Academy 2027 referenti with two orders receive duplicate ticket messages](../items/OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md)**
   — **new OI-467.** Reported through Elena Spini at **11:14:36 CET**, analysed by
   [Fabrizio Mastracci](../people/Fabrizio%20Mastracci%20-%20marketing%20automation%20ROMI.md)
   at **12:04:26** — fifty minutes. The flow sends **per event invitation**, one per order per
   edition, so two Academy 2027 orders mean two live invitations: _"non sono due copie dello
   stesso messaggio"_, each button points at its own order. **70 WhatsApp to 64 numbers,
   six doubled; fifteen referenti hold more than one invitation.** 🟢 **No defect.** 🔑 The cause
   is the client's refusal to create a dedicated product for the **Academy omaggio**, ⚠ a
   decision nowhere minuted. 🔴 **No mail, no remedy, no owner** — the edition is 19 January
   and the campaign is sending now.

3. 🔴🔑 **[LeadConversionTrigger failed a fourth time, under a second user](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)**
   — **OI-447 updated, and its week-old reading is overturned.** 14:25:29Z, user
   **`005SW00000R9XWh`** (not `005SW00000R9lJV`), Opportunity `006SW00000f46aHYAQ`, the same
   `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `copyConvertedFields` line 108. 🔑 **Three
   failures as one user could be one person's access; a fourth under a second user cannot be.**
   It is the code path. 🔴 Five days with nothing done between the third and the fourth; the
   naming query is **seven days owed**.

4. 🟢 **[The kanban question was answered the next morning](../items/OI-466%20The%20kanban%20view%20does%20not%20show%20the%20Chiusa%20and%20Persa%20stages.md)**
   — **OI-466 resolved.** Elena Spini, 11:03:57Z: standard Salesforce behaviour, with three
   workarounds. 🟢 **The object is Opportunity**, confirmed by the answer; the screenshot never
   needed opening. ⚠ Resolved on ROMI's answer, not the client's acceptance.

5. 🟢 **[Flow version 58 is active, and it was reported in passing](../items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)**
   — **OI-456 resolved**, as a side effect of OI-467's investigation: _"nel flow e attiva solo
   la versione 58 e non risultano altri flow che inviano gli stessi messaggi"_. ⚠ Who activated
   it and when is still recorded nowhere, and the flow is still not in source.

6. 🔴🔑 **[Two pull requests merged unreviewed, and the register divergence reached DevMain](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated.** PR #139 after two days, PR #140 after **86 seconds**, **0 reviews and
   0 comments between them**, 44 files and +1,332 lines into `DevMain` in one day. 🔴🔑 **The
   `Stornata` → `Annullata` tranche-state rename is now on the integration branch** while the
   register stays **v1.6** — a **sixteenth** consecutive run.

7. 🟢 **[The client closed the Blu srl thread and still has no date](../items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)**
   — **OI-463 updated.** _"Sisi avevo capito, era solo per farvi vedere concretamente a cosa
   portava questa situazione"_, 14:46:16Z. 🟢 Elena Spini's 22/12 reply states the scadenziario
   work is **in UAT** to the 30/11 specifications — the first such statement in this record.
   🔴 No date, and ROMI is off 24, 30 and 31 December. 🔒 The invoice and amount are not recorded.

8. 🟢 **Two recurring production faults stayed quiet.** No `Update_Lead_Consent` failure
   ([OI-423](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md),
   first clear day after two consecutive ones) and no `OrderItemTrigger` failure
   ([OI-459](../items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md),
   third clear day). **Recorded as absence, not as a fix** — nothing was changed in either.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Four of this run's questions terminate in the org**:
  who `005SW00000R9XWh` and `005SW00000R9lJV` are (OI-447), whether any referente generated two
  sets of tickets (OI-467), whether the four `In UAT` rows are actually deployed anywhere, and
  whether the `Spread_Price__c` calculation is net of discount (OI-444).
  `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it was
  not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which **does
  not exist**, reported as a documentation defect for a **twelfth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Sixteenth consecutive run**,
  and today it got worse rather than merely older: the `Stornata` → `Annullata` tranche state
  it does not contain is now on `DevMain`. ⚠ Correcting `state_machines` from a commit subject
  would be inventing a decision; it needs the person who renamed it.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text changed.
  ⚠ Stated explicitly because OI-467 touches agreed marketing behaviour: the flow does what it
  was specified to do, and the problem is the product data behind it. That is an item, not a
  requirement edit.
- **The `BundleComponentTriggerHandler` diff was not read.** Only its size (+75/-0) and the
  fields it touches were taken from the pull request. ⚠ So the net-price calculation of OI-444
  is still unverified.
- **The `#team-romi-tech` Marketing Cloud thread (6 replies) was not opened.** Nothing in the
  parent message names this project.
- **Eleven attachments were not opened** — signature and screenshot artefacts on the two client
  threads, including the kanban screenshot, which was no longer needed once the answer named
  the object.
- ⚠ **A plaintext password was seen in the Elena Spini DM** at 17:10:30 CET, for another
  client's integration user. 🔒 **Recorded as having happened and nothing else.** Not Pienissimo
  material and not acted on. **Second consecutive day.**
- **The VISION, IUAD, ROMI-ZUCCHET, LIFE365, 247.it and Twentyfourseven material was not
  opened.** Different clients.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged. ⚠ Note that both of today's pull requests add **LWC jest** tests, which are not
  Apex tests and do not move the coverage gate.
- **`JOURNAL.md` was not archived.** It holds **118** session entries against the protocol's
  _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **125 days** stale.

## Still unreachable

- 🔴 **Who `005SW00000R9XWh` and `005SW00000R9lJV` are** (OI-447). Two queries now, not one,
  **seven days owed**, on the only production fault where class, line and users are all known.
- 🔴 **Whether the Academy duplicate messages were ever explained to the client**, and **what
  remedy was chosen** (OI-467). Nothing was decided and no mail was sent on the day.
- 🔴 **Whether any Academy 2027 referente generated two sets of real tickets** (OI-467).
- 🔴 **A date for the scadenziario deploy** (OI-463), a client-facing commitment of 22 December,
  and **whether that scope contains OI-75's availability rule**.
- 🔴 **What set the Blu srl tickets available** — the availability automation or the migration
  (OI-463, OI-390).
- 🔴 **Whether the four `In UAT` rows are deployed anywhere**, or only merged to `DevMain`.
- 🔴 **Whether `Spread_Price__c` is net of discount, and of which discount** (OI-444) — 75 lines
  of Apex that were not read.
- 🔴 **How many production Leads sit unconverted with both `Nome_Form_Origine__c` and
  `LeadSource` empty** since 18 December (OI-464), and **whether the Academy form can be
  changed to send the hidden field, and by whom**.
- 🔴 **Whether a real WhatsApp message has ever reached a queue, whether agent capacity is
  configured, and which components a `DevMain` deploy would overwrite** (OI-465).
- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`** (OI-459), 🟢 which
  did **not** fail again on 23 December — third day clear. ⚠ Sheet row 20
  ([OI-458](../items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md))
  is still blank at **High**.
- 🔴 **What the `Nome referente` lookup actually breaks** (OI-440), still never asked, and now a
  **High that the delivery day stepped over**.
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Eight days to the 1 January obligation**, and nobody has answered
  Fabrizio Paganelli since 17/12 09:44Z.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the 21/12 call, now an
  **eighth** day owed (OI-431) — and the corrected CORSI contract retested.
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date (OI-460);
  sheet row 8 still carries the same Note.
- 🔴 **Which Fase 1 / maintenance / chargeable position each sheet row holds** (OI-434), and
  **where requests arriving after the triage are recorded at all** (OI-466, OI-467 — neither was
  added to the sheet).
- 🔴 **Why the consent notifications come and go** (OI-423), and **whether the 16,028-member
  `Cmap` campaign add was this org**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date, and who maintains
  the WooCommerce plugin afterwards (OI-455).
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali`
  filters on** (OI-451).
- **The anomaly report**, asked for outright on 16/12 and unanswered for a **seventh** day
  (OI-446).
- **A second recipient on the production notifications** — owed since 11 December, now
  **twelve days**.
- 🔒 **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`**, modified 21/12
  17:51:46Z and still not opened by any run.
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`) — not re-checked this run; **404 on ten
  prior verifications**, still a sharing request to raise.
