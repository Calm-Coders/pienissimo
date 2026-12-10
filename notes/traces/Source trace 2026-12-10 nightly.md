---
id: trace-2026-12-10-nightly
type: reference
status: active
updated: 2026-12-10
watermark_used: 2026-12-09T22:00Z
external_watermark: 2026-12-10T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-10 nightly

**Watermark for the next `requirements-check` run: 2026-12-10T22:00Z, single
value.**

**Watermark used: 2026-12-09T22:00Z**, the `external_watermark` stated by
[the 09/12 nightly trace](Source%20trace%202026-12-09%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-10 ~21:55Z.

🟢🔑 **The migration day.** The export the project had been chasing by telephone
arrived and **both the account and the order loads went into production the same
day**. 🟢 **Nineteen days of client silence ended** with four inbound mails before
09:00 and five questions answered in writing. 🔴 **The public form failure was traced
to ROMI's own Apex in this repository**, which the record had carried as a Salesforce
duplicate rule since 4 December. 🔴 **Two production controls were switched off to
make the load possible, with nobody owning their return.**

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer in the working tree; `DevMain` did not exist locally and needed
`git fetch` first. **Fifty-first run, same opening pattern.** Working tree **clean**
at start, `DevMain` at **`fba8d60`**.

⚠ **`MAP.md`'s first 120 lines are ~127 KB**, not the read the protocol assumes; a
byte-capped slice was used instead. ⚠ **`MAP.md` still carries two
`## Where the project stands` headings**; the new entry was inserted after the
**first** only. ⚠ **The `requirements-check` skill still cites "step 6a-bis" of
`org-status-check` for regenerating the Flows page, and no such step exists in that
file** — pre-existing documentation defect, reported for a third run, not fixed.
⚠ **`meetings/open-items.md` carries row `#163` twice in the Open table** (two
adjacent copies); both were bumped consistently. **Pre-existing, not introduced here.**

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/09 -in:draft`, 50 requested | **13 threads, 8 new in the window.** 🔑 **`Anagrafica ACCOUNT`** `1a25f0b0e65c5ef6`, 5 messages 08:21:25Z-16:56:42Z — **read in full**, the load report, the five open points and the client's inline answers. 🔑 **`Impor ORDINI`** `1a25f80d948d1692`, 6 messages 10:30:06Z-17:32:09Z — **read in full**, the rejected file, `rev_01`, and the 177-order load report. 🔑 **`Anagrafica REFERENTI`** `1a25f187a71a2ad1`, 08:36:07Z — **read in full; no attachment**. 🔑 **`LISTA LOCALI AGGIORNATA`** `1a25f2b30c951fb1`, 08:56:32Z, Elisa Migliano — read in full, `Lista_Locali_con_Mexal_10.12.xlsx` attached. **`Anagrafica ARTICOLI`** `1a25f0d57d24e95d`, 08:23:57Z — read in full. 🔑 **Salesforce flow error** `1a260708c9ad8d94`, 14:51:57Z — **read in full, the decisive source of this run**. 🔑 **Meeting records** `1a260f569312f907`, 17:17:05Z. **Two calendar invitations** `1a260b9aec28f1aa` (the 17:15 internal) and `1a260f40f91f7f95` (the **11/12 16:00 client session**, with two client addresses new to this record) |
| **Gmail** | participant and client-domain scan — `from:`/`to:`/`cc:` `pienissimo.com`, `pienissimo.pro`, Rinaldi, Morgese, Paganelli, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, Marmo, Distaso | **9 threads. 🟢 4 inbound client mails and 1 inbound from `amministrazione`** — the first inbound client traffic since 20 November. **The nineteen-day drought is over** |
| **Gmail** | `in:sent` within the same passes | **5** — the two load reports with their workbooks, the file rejection with a screenshot, and two short acknowledgements. All read in full |
| **Drive** | `modifiedTime > '2026-12-09T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **~40 files, 🟢 4 Pienissimo** — the **10/12 internal transcript** `1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4` (owner Elena Spini, shared 17:16:06Z), its shortcut, its session folder, and `Punti aperti import Ordini 10-12-2026.xlsx` created 17:32:09Z. ⚠ **No Gemini notes document and no recording for the 10/12 call.** The rest: Daze portal images, VFL1, Vision/Mulesoft, a ROMI estimate sheet — **other clients, not opened** |
| **Drive** | `read_file_content` on `1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4` | 🔑 **34 KB, participants and a complete 01:00:14 transcript.** **Read in full** and preserved verbatim at `meetings/2026-12-10-pienissimo-interno-transcript.it.md`, which ends on a proper sign-off |
| **Drive** | `(title contains 'Pienissimo'/'Ordini'/'Account'/'Referenti'/'Locali'/'Lead') and modifiedTime > 2026-12-05` | **12 files.** 🟢 The client's two export workbooks are in Drive as mail attachments (`Account Salesforce (rev agente).xlsx`, `Import Ordini (versione del 2026.12.10).xlsx`) alongside ROMI's two `Punti aperti` workbooks. 🔴 **Still no migration document, no training material and no omaggio specification** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** **Fourth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), `oldest` 1796853600 | 🔑 **22 messages, 10:40-18:03 CET — the richest internal source in this window after the transcript.** **Read in full.** Carries the dedup diagnosis, the Marketing Cloud form chain, _"la validation rule e standard"_, and `lead-web-to-lead (2).html` and `(3).html` posted at 18:00:32 and 18:03:33 |
| **Slack** | `slack_read_thread D0B5QHS2T7H 1796899385.811769` | **3 replies** — _"prima della migrazione mi servirebbero quelle due cose del marketing"_ → _"sto presentando"_ · _"devo consegnare sto beato progetto"_ |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **11 messages, 09:32-17:51 CET, 🔑 1 Pienissimo** — the 17:51:13 instruction in Albanian: remove the duplicate rules on account and contact, and convert the Lead by trigger into an Opportunity carrying the Account's agent and owner. The other ten are VFL1 |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) | 🔴 **0 messages.** The weekly status of 7/12 is still the only one in twelve days |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) · `D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages each** |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 09/12 nightly report, 23:14:30 CET.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-09`, by timestamp | **1 hit, 0 new** — from the Elena Spini DM already read |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **112 days**. ⚠ Nobody added the 9/12 notes or the 10/12 transcript |
| **Fathom** | `list_meetings created_after 2026-12-09T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-seventh consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-09T22:00:00Z`, branch tips, `status` | 🟢 **2 commits, both by Anita Aga** — `6c0dc3c` 16:07:43Z and `fe45c67` 16:37:24Z, on `ReversePaymentAutomation`, cut from `DevMain@fba8d60`. **The first human commits since 7 December.** Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, `pulls/134`, `pulls/134/reviews`, `events?per_page=100` | 🟢 **PR #134** _"Reverse payment automation"_, `anitaaga`, opened **16:47:56Z**, base `DevMain`, **2 commits, 18 files, +790/-2, body null, 0 reviews, 0 comments**, `mergeable_state: clean`, not draft. Branch **created 13:27:27Z** by `anitaaga` |
| **Repo** | `grep` for the flow error string; `force-app/main/default/duplicateRules/`; `LeadConversionTriggerHandler.cls`; `LeadConversionQueueable.cls`; `objects/Lead/{recordTypes,validationRules}`; `objects/Campaign/recordTypes`; the two new commits' metadata | 🔑 **The decisive checks of this run.** The error string is `LeadConversionTriggerHandler.cls:3`, raised at line 213 — **ROMI's own Apex, not a validation rule and not a duplicate rule**. Source holds **three** duplicate rules (one Lead, two Contact) and **no Account rule**. `LeadConversionQueueable` reuses a Contact keyed on **account + email + phone**, all three required. Lead record types are `Diretta` and `Standard`; the `Marketing` Campaign record type is already on `DevMain`; `Nome_Form_Origine__c` is **absent from `DevMain`** and present only on the branch |
| **Repo** | `ls notes/items` max-id; `notes/traces` by `updated:` | Max existing id **406**; **407-416 allocated here, next free is 417** |

## Found

1. 🟢🔑 **[The 10 December account and order load ran in production](../items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)**
   — **OI-407, new.** 48 new companies, 10 updated, **177 orders** with lines,
   tranches and tickets, keyed on the Mexal customer code, **nothing sent to Mexal and
   no mail to customers**; the November rules reapplied. 🔴 The first order file was
   rejected with numbers — 188 rows with no tranche date — and `rev_01` came back in
   25 minutes. 🔑 **The 05:00 Mexal sync does the rest by itself**, and the paid-order
   analysis is owed and unassigned.

2. 🔴🔑 **[The form Lead block is ROMI's own Apex guard, not a standard duplicate rule](../items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)**
   — **OI-412, new; corrects [OI-399](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md).**
   A fourth public form failed at 14:51:57Z with a `FIELD_CUSTOM_VALIDATION_EXCEPTION`
   whose message is **in this repository**. 🔑 **Verified in source, not inferred**:
   it blocks on open unconverted Leads matching on VAT, or on email **and** phone.
   🔴 So the remedy agreed hours later — lowering the standard duplicate rules — **does
   not clear it**, and Aurel Mrruku's written diagnosis is wrong on the mechanism.

3. 🔑 **[The form-to-Lead and Opportunity behaviour is undemonstrated before a client demo](../items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)**
   — **OI-414, new; supersedes [OI-163](../items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
   and reverses [OI-100](../items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md).**
   Sabatino Rinaldi escalated; **neither ROMI participant could say what happens**; the
   work was Rexhina Hysi's and she was not present. 🔑 Elena Spini found the commitment
   in Blueprint §6.1.1 after _"Non ce l'hai per scritto"_. ⚠ The source check shows the
   Contact match needs **email and phone**, not email. 🔴 To be built and tested **in
   production** on 11/12 for a **16:00 CET** client demo.

4. 🔴 **[Account, Lead and Contact creation flows were switched off in production](../items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)**
   — **OI-413, new.** And the standard duplicate rules were ordered lowered, to
   _"Anna"_ — inferred as Anita Aga from the 17:51:13 DM. 🔴 **The realised form of the
   [OI-307](../items/OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md)
   risk**, with no restoration owner, four days before go-live.

5. 🔴 **[Six client accounts arrived with a new Mexal code for an existing VAT number](../items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md)**
   — **OI-408, new.** Six customers now exist twice in production, deliberately; the
   old records hold the invoices, the scadenziario and the orders, and the client ruled
   _"No lo storico non va spostato"_ without saying which code is valid.

6. 🟢 **[The twenty production test companies may be deleted](../items/OI-409%20The%20client%20authorised%20deleting%20the%20twenty%20production%20test%20companies.md)**
   — **OI-409, new.** The first written cleanup authorisation this project has had;
   supersedes the missing permission in
   [OI-403](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md).
   ⚠ Not executed, and not the same list.

7. 🟢 **[The 457 companies without a VAT number will not be imported](../items/OI-410%20The%20457%20companies%20without%20a%20VAT%20number%20will%20not%20be%20imported.md)**
   — **OI-410, new, resolved** on the day it was raised, by the client's own written
   decision.

8. 🔴 **[The 2027 editions have no event dates and Sold Out 2027 sends after its event](../items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)**
   — **OI-411, new.** 🟢 The dispatch condition is on the record at last and nothing
   fires tonight; 🔴 the safety is accidental and three 2027 editions have no dates.

9. 🟢 **[The payment reversal automation and the marketing metadata sit unmerged in PR #134](../items/OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md)**
   — **OI-415, new.** The build for
   [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md),
   plus **`Nome_Form_Origine__c`** closing the API-name question in
   [OI-401](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md).
   🔑 The first code in the project that reverses a ticket.

10. 🔴 **[The referenti export was announced with no file and the locali list is unloaded](../items/OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md)**
    — **OI-416, new.** Two of the four registries did not land, one day before the
    freeze, and nobody has asked for the missing file.

11. 🟢 **[A meeting was drilled](../meetings/2026-12-10%20INTERNA%20PIENISSIMO%20Interno.md)**
    — the 10/12 internal call, transcript preserved verbatim (~34 KB), meeting note and
    per-meeting recap in both languages. 🟢 It also answered a standing question: what
    Fabrizio Paganelli said on the telephone — _"non iniziare con gli ordini perché sto
    facendo una bonifica"_.

12. 🟢 **[The client is engaging again](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)**
    · 🟡 **[two new client-side attendees appear](../people/Christian%20C%20-%20Pienissimo%20attendee%20role%20unknown.md)**
    · 🔑 **[the ticket lifecycle gained a reverse gear in source](../flows/The%20ticket%20lifecycle.md)**
    · 🟡 **[Anita Aga is still writing Pienissimo code](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)**.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🔴 **This window holds more unverified
  production facts than any before it**: the 48 + 10 + 177 record counts, the 22 agent
  updates, which flows were switched off, which duplicate rules were lowered, the four
  2027 editions' field values, and whether the marketing record type and field reached
  production. `requirements-check` is read-only on the org and nothing here authorises
  a production query. 🟢 **Two facts were verified from the repository instead** — the
  Apex guard behind OI-412 and the Contact match key behind OI-414 — which is why both
  are stated as known rather than suspected.
- **The Flows page was not regenerated** although
  [a `notes/flows/` note changed](../flows/The%20ticket%20lifecycle.md). ⚠ The skill
  cites **step 6a-bis of `org-status-check`** and **no such step exists** — reported as
  a documentation defect for a third run rather than invented here.
- **The requirement register was not touched — stays v1.6.** 🔴 **Seventh consecutive
  run.** **Eighteen** items now sit in front of a client-committed go-live with no
  requirement id. 🔴 **OI-415 is the sharpest new case**: a reverse-payment state
  machine that moves tickets backwards, written and ready to merge with no acceptance
  criteria. `AGENTS.md` forbids restructuring the register from a note, so this needs a
  person.
- **The San Marino back-port of `Residenza_Fiscale.SM` was not made** — a second run.
  It is a change to the build, not a knowledge write, and nothing in this procedure or
  the standing authorisations covers editing `force-app/` during a sweep. 🔴 **Still
  owed in [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md),
  with a 1 January obligation inside the owner's leave.**
- **PR #134 was not reviewed or commented on.** Commenting on GitHub is not this
  procedure's to do, and the PR is not this session's. 🔴 Reported instead.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ Worth noting that PR #134 adds **310 lines of
  new Apex** with no tests, which is the brief for that task growing, not a reason to
  start it.
- **`JOURNAL.md` was not archived.** It holds **103** session entries against the
  protocol's _"twenty most recent"_ and is ~577 KB. A standing drift, reported since
  mid-October and not introduced here.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone,
  _"Cannot find package 'prettier-plugin-apex'"_. `vault:check` is dependency-free and
  is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **112 days**
  stale, with neither the 9/12 notes nor the 10/12 transcript added by anyone.

## Still unreachable

- **Everything the load did, as actually saved in production** — the 48 + 10 + 177
  counts, the 22 agent updates, and whether the tickets created carry the right edition
  (OI-407).
- **Which Mexal code is valid for each of the six duplicated customers**, and whether
  the split history will be reconciled (OI-408).
- **Whether the twenty test companies were actually deleted** (OI-409), and an inventory
  of the 3 December records against that list (OI-403).
- **An answer on the four 2024 orders** whose customers are not in Salesforce (OI-407).
- **The four 2027 editions' real dates**, the behaviour with a null `Inizio evento`, and
  a verified answer on whether campaign deactivation suppresses the ticket send (OI-411).
- **The referenti file**, a load report for the locali list, and a verification that the
  article registry really is in sync (OI-416).
- **Which flows were switched off and which duplicate rules were lowered**, who did it,
  and when they come back (OI-413). **Who _"Anna"_ is**, confirmed rather than inferred.
- **A decision on the Apex duplicate guard** — keep it, scope it to non-form entry, or
  remove it (OI-412). **Whether the Contact match is email or email plus phone** (OI-414).
- **The UAT and production Web-to-Lead form HTML**, which only Rexhina Hysi has, and
  which Lead record type each of the `lead-web-to-lead` files belongs to (OI-414,
  OI-176).
- **Whether the marketing record type and `Nome_Form_Origine__c` reached production on
  10 December** outside PR #134 (OI-395, OI-401, OI-415).
- **Who populates `Nome_Form_Origine__c`** — the client builds the forms, and nobody has
  told them the hidden field exists.
- **The full names and roles of the two new client attendees**, and whether either is the
  _"Cristian"_ of 13/11 or the _"Claudio"_ of 9/12.
- **The two San Marino values as actually saved in production**, and a test that a San
  Marino customer reaches Mexal with the new sezionale (OI-404).
- **The client's acceptance in writing of 14-15 December** — the dates are still only
  spoken.
- **The 03/12 end-to-end recording** — `drive.google.com/file/d/1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`
  returns _"Requested entity was not found"_ for a **fourth** run. **Ask Fabrizio
  Mastracci to share it.**
- **A specification for the omaggio flow** (OI-405), **whether a `prodotto omaggio`
  exists in the catalogue**, **the list of the ~50 Academy customers** (OI-400, a fifth
  run of asking), and **whether anyone has used the referente-swap stopgap** (OI-406).
- **A count and a day for OI-390's mass update**, between the 11th and Aurel Mrruku's
  leave on the 15th. **The Academy's actual dates** (OI-391).
- **Why the client never adopted the platform** — a **thirteenth** day; they were in the
  mailbox all day and nobody asked.
- **The identity, email, scope and org of the marketing user** (OI-397), and the **user
  access matrix**.
- **The PEC of 17 November and ROMI's reply as sent** — a **twentieth** day. Ask Angelo
  Pastorelli, Elena Spini or Gianpaolo Motta for the PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's new
  case is**; **an answer on `fatturato` vs `incassato`**, asked twice on 30/11; **the
  split of the 20-day estimate** (OI-388).
- **ROMI's training record against the 20 contractual hours**; whether the 19/11 test
  pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a twentieth day.
  **Whether the Fase 2 deck gets corrected** (OI-386) — a **fourteenth** day.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230) — a
  twenty-third window. **The picklist workbook** (OI-265, **forty-seventh day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and the
  catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363); Mexal's nightly maintenance window (OI-334); the six tutors'
  MFA/passkey enrolment (OI-300); the contract with the missing third signature (OI-336);
  whether `numero tranche` and `tipo biglietto` are defined per article (OI-329); the
  corrected mail replacing the 11/11 approval (OI-352).
- **The twelve `PLUS_B` values** · **whether the standing 30/07 marketing follow-up notes
  exist at all**.

## Written back

- **10 new item ids — OI-407 to OI-416. Next free is 417.** One of them, **OI-410**, is
  **resolved on arrival** by the client's own written decision.
- **17 existing notes updated** (`updated:` bumped to 2026-12-10): **OI-100**, **OI-163**,
  **OI-307**, **OI-384**, **OI-387**, **OI-388** (→ **in-progress**), **OI-390**,
  **OI-391**, **OI-392**, **OI-395**, **OI-399**, **OI-401**, **OI-403**,
  [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md), and the **Rexhina Hysi**,
  **Sabatino Rinaldi**, **Fabrizio Paganelli** and **Anita Aga** person notes. **One
  status change (OI-388).**
- 🟢 **A meeting was drilled properly**: the transcript is preserved verbatim at
  `meetings/2026-12-10-pienissimo-interno-transcript.it.md`, with
  [the meeting note](../meetings/2026-12-10%20INTERNA%20PIENISSIMO%20Interno.md) and the
  per-meeting recap in **both languages**.
- **2 new person notes** — the two client attendees new to this record, with inferred
  details marked.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — 13 rows added (10 items, 1 meeting, 2 people) plus this trace. Note
  count **687 → 701**.
- **`meetings/open-items.md` and `.it.md`** — 14 rows bumped to 2026-12-10, **10 new
  rows each** (#407-#416), and **#410 moved to Resolved** in both.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — eighteen unregistered items,
  including a new reverse-payment state machine.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Deliberate
  omissions: **every customer record value in the two import mails** — the Mexal customer
  codes, the VAT numbers, the ragioni sociali, the addresses and the PEC addresses of the
  six duplicated, twenty test, twenty-two reassigned and 457 excluded companies, and the
  customer codes on the four orphan 2024 orders; **the agent names** paired to customer
  records (the agents' own names appear only as a count of changes); **the two new client
  attendees' email addresses** and those of every client recipient; the **order numbers of
  the four 2024 orders** are kept because order identifiers are already in this record,
  while the customer codes beside them are not. ⚠ The Salesforce org id, flow API name,
  Drive file ids and commit SHAs recorded here are **identifiers from notifications and
  from git**, not credentials. ⚠ **The preserved transcript is a raw record** and is
  handled as one under `AGENTS.md`: it contains ordinary meeting speech, some of it
  profane and some of it critical of named people, and it is never edited.
