---
id: trace-2026-12-11-nightly
type: reference
status: active
updated: 2026-12-11
watermark_used: 2026-12-10T22:00Z
external_watermark: 2026-12-11T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-11 nightly

**Watermark for the next `requirements-check` run: 2026-12-11T22:00Z, single
value.**

**Watermark used: 2026-12-10T22:00Z**, the `external_watermark` stated by
[the 10/12 nightly trace](Source%20trace%202026-12-10%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-11 ~21:35Z.

🟢🔑 **Go-live day minus three, and the project qualified itself.** The migration was
declared closed to the client in writing and **the tutors start Monday 14 December** —
the first unconditional go-live statement this record holds. 🔴 **And the client demo
booked for the forms produced three findings nobody booked it for**, one of which has
ROMI advising the client to defeat the match key its own design depends on. 🔴 **A
production flow errored at 20:27Z, after everyone had gone.**

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer in the working tree; `DevMain` did not exist locally and needed
`git fetch` first. **Fifty-second run, same opening pattern.** Working tree **clean** at
start, `DevMain` at **`89da79f`**.

🔑 **New this run: the repository already held today's production work.** Seven
`JOURNAL.md` entries by `claude-opus-5-5` working sessions and six notes carried
`updated: 2026-12-11` before this sweep began — OI-390, OI-395, OI-401, OI-412, OI-414,
OI-415. **MAP.md had not been touched and still read 2026-12-10.** This run therefore
did not re-derive the production work; it folded in **the external sources nobody had
written back** — the client session, the client's written answers, the new requirement,
the weekly status, the flow error and the git/GitHub state.

⚠ **`MAP.md`'s first 120 lines are ~127 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **`MAP.md` still carries two `## Where the project stands`
headings**; the new entry was inserted after the **first** only. ⚠ **The
`requirements-check` skill still cites "step 6a-bis" of `org-status-check` for
regenerating the Flows page, and no such step exists in that file** — pre-existing
documentation defect, reported for a **fourth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/10 -in:draft`, 50 requested | **18 threads, 9 new in the window.** 🔑 **`[ROMI-PIENISSIMO] - Utilizzo della piattaforma da lunedi 14/12`** `1a2661d4c416ee34`, 17:18:35Z — **read in full, the decisive source of this run**. 🔑 **`Impor ORDINI`** `1a25f80d948d1692`, **7 new messages** 08:56:30Z-16:29:05Z — **all read in full**: the client's answers in red, the invoice reconciliation report, the past-edition close-out report and the closing statement. 🔑 **`Fwd: PIENISSIMO - Richiesta appuntamento per invii e gestione biglietti`** `1a265f577f13bfe9`, 16:35:03Z — **read in full, Rebecca Marmo's new requirement**. 🔑 **Salesforce flow error `Update_Lead_Consent`** `1a266c9b986d9551`, 20:27:05Z — **read in full**. **Two invitations for the same ticket meeting** `1a265ee8ca5efde4` (15/12 10:00, issued 16:27:41Z) and `1a265fc8150fa063` (**moved to 14/12 11:00**, 16:42:56Z, ODG read in full). **Meeting records** `1a265f17446ab5e5`, 16:30:52Z. **The 15-minute delay notice** `1a2659f20d71f6c0`, 15:00:46Z. Two Salesforce CMS publication notices, 19:21/19:23Z |
| **Gmail** | participant and client-domain scan — `from:`/`to:`/`cc:` `pienissimo.com`, `pienissimo.pro`, Rinaldi, Morgese, Paganelli, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, Marmo, Distaso, Cevoli, Catalini | 🟢 **3 inbound client mails on the orders thread** (08:56:30Z, 14:02:17Z, 14:11:17Z) plus Rebecca Marmo's request relayed at 16:35:03Z. **A second consecutive day of client traffic** |
| **Gmail** | `in:sent` within the same passes | **5** — the four order-thread reports and the go-live mail. All read in full |
| **Drive** | `modifiedTime > '2026-12-10T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **~40 files, 🟢 4 Pienissimo** — the **11/12 client transcript** `1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk` (owner Elena Spini, shared 16:29:52Z), its shortcut, its session folder, and 🔑 **`lead-web-to-lead-PROD.html`** `15nXJ9XkMnp3xXf35xQye5Sx1spF5BJ3l`, 27,387 bytes, created by Aurel Mrruku 14:56:28Z. ⚠ **No Gemini notes and no recording for the 11/12 call.** The rest: Daze portal images, Vision/Mulesoft, `Transcodifiche F-02`, a `247.it`-owned sheet — **other clients, not opened** |
| **Drive** | `read_file_content` on `1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk` | 🔑 **64 KB, participants and a complete 01:07:17 transcript.** **Read in full** and preserved verbatim at `meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md`, which ends on a proper sign-off |
| **Drive** | `(title contains 'Pienissimo'/'ROMI-PIENISSIMO'/'Lead'/'biglietti'/'Ordini') and modifiedTime > 2026-12-08` | **13 files, 0 new beyond the above.** 🔴 **Still no migration document, no training material and no omaggio specification** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** **Fifth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), `oldest` 1796940000 | 🔑 **About 70 messages, 08:49-17:43 CET — the richest internal source after the transcript.** **Read in full.** Carries the written acceptance criteria at 09:26:35, the PROD form handover at 15:56:37 with its two picklist warnings, _"abbiamo problemi su 57 ordini che hanno messo la data in modo sbagliato"_, _"non c'e MARKETING in UAT"_, _"in uat sto provando e non si crea il contact"_, and **_"io settimana prossima ci soono solo lunedi"_** at 17:36:40 |
| **Slack** | `slack_read_thread D0B5QHS2T7H 1796975365.582009` | **2 replies** — the Campaign record type and the field were **not** in Prod at 09:52 (_"ancora no"_), and Elena Spini asked to be told when they were |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **4 messages, all Pienissimo.** 10:06 in Albanian — she asks him to take something to Prod for Pienissimo, he answers _"duro se do kaloj ca gjera ne prod"_; 15:18:43 she posts `lead-web-to-lead (9).html` |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) | 🟢🔑 **1 message — the weekly status, 18:15:00 CET, read in full.** The migration closed, the form chain, the ~50 Academy manual round with a **dedicated flow "proposto in Fase 2"**, **WhatsApp configured with a template at Meta**, the 14/12 next steps, the red flags, and **20 days** to finish. 🔑 **The first message in this channel in four days** |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) · `D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages each** |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **1 message — the 10/12 nightly report, 23:16:13 CET.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-10`, by timestamp | **5 hits, 0 new** — four already read, plus the sibling project's own nightly report, which ⚠ independently flags _"solo lunedi"_ as ambiguous in scope |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **113 days**. ⚠ Nobody added the 9/12, 10/12 or 11/12 records |
| **Fathom** | `list_meetings created_after 2026-12-10T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-eighth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-10T22:00:00Z`, branch tips, `status` | 🟢 **14 commits, the busiest day in the record.** Anita Aga: `e05bad9` (Lead automation) and six on `CreditNotes` 16:07-17:44+01:00. Aurel Mrruku: `3149d34` _"rilascio in prod 11/12/2026"_, `c8ce60d` (merge #134), `ff78a93`, `36dca80`, `f7874da` (release #135 to Prod), `f5bb94d` (merge #135), `89da79f` _"update biglietti"_. Tree clean at start |
| **GitHub** | `pulls?state=all&sort=updated`, 8 rows | 🟢 **#134 merged 14:01:47Z**, **#135 _"Lead automation"_ opened 14:17:08Z and merged 14:43:12Z — 26 minutes**, 🟢 **#136 _"Credit notes"_ opened 16:50:23Z, base `DevMain`, open** |
| **Repo** | `grep` for the guard string across `force-app/`; `LeadConversionTriggerHandler.cls` for `addError`; `notes/` for `updated: 2026-12-11`; `JOURNAL.md` headings; `ls notes/items` max-id | 🔑 **The decisive check of this run.** The guard message string is **absent from the repository** and the handler at `89da79f` contains **no `addError`** — so the constraint Aurel Mrruku gave the client at ~16:45 was already false. Six notes and seven journal entries already carried today's date. Max existing id **416**; **417-426 allocated here, next free is 427** |

## Found

1. 🟢🔑 **[The platform goes live for the tutors on 14 December](../items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)**
   — **OI-417, new.** _"tutta la migrazione e stata conclusa … da lunedi 14/12 i tutor
   potranno utilizzare la piattaforma"_, 17:18:35Z, **no fallback date** — the first
   unconditional go-live statement here. Asked for by Fabrizio Paganelli on the call.
   🔴 Goes live with the `Diretta` path untested, a consent flow erroring, two registries
   missing, and **Aurel Mrruku in on Monday only**.

2. 🔴🔑 **[The client was told to send a dynamic fake VAT in a hidden form field](../items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md)**
   — **OI-419, new.** 🔑 **Verified in source, not inferred**: the guard he cited was
   removed by `f7874da` at 15:51:52+01:00 and the handler has no `addError`. 🔴 A
   generated VAT can never match an Account, which is the whole point of the design —
   Elena Spini said so on the call and was not acted on. 🟢 The same exchange produced
   the first written **form field contract**.

3. 🔴 **[The Diretta form test failed at the client session](../items/OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md)**
   — **OI-421, new.** The one test the client ran themselves created nothing where a Lead
   was expected; a `Standard` Lead arrived in the same window. Parked on **go-live day**
   with Fabrizio Mastracci.

4. 🔴 **[A rejected form submission is discarded with no error path](../items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)**
   — **OI-420, new.** Recorded once before as an aside in OI-412; an item now because the
   client asked outright — _"c'e un posto dove vanno i record falliti?"_ — and was told
   _"No"_.

5. 🔴 **[Marketing hand-edited an Academy asset edition with the administration user](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md)**
   — **OI-424, new.** The realised form of
   [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md).
   🟢 Disclosed by the client rather than discovered.

6. 🔑 **[Marketing asked for differentiated ticket sends for the skipped academic year](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)**
   — **OI-418, new.** In writing at 16:49 CET, ninety minutes after go-live was announced.
   🔴 Adds asset states the machine lacks and collides with the close-out run hours
   earlier. ⚠ **Fase 1 or change request is openly undecided.**

7. 🔴 **[The Update Lead Consent flow fails in production on an invalid address](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
   — **OI-423, new.** 20:27:05Z, `Opt_In`, run as Tech Romi with a null record.
   🔴 **Untriaged; one mailbox is the whole alerting surface.**

8. 🔴 **[The Categoria and Sottocategoria picklist values are incomplete](../items/OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md)**
   — **OI-422, new.** And 🔴 **two values the generated forms offer exist in neither org**,
   mitigated only by a chat message.

9. 🟢 **[The credit note objects and the confirmation LWC sit in PR 136](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425, new**, closing the build half of
   [OI-389](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md).
   🟢 **[The WhatsApp template was sent to Meta](../items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md)**
   — **OI-426, new**, resolving the block in
   [OI-382](../items/OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md).

10. 🟢 **[A meeting was drilled](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md)**
    — the 11/12 client session, transcript preserved verbatim (~64 KB), meeting note and
    per-meeting recap in both languages. 🟢 **It resolved two names** —
    [Christian Catalini](../people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md)
    and [Roberto Cevoli](../people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md)
    — **corrected the past-edition state** the client had wrong, and **explained the
    `01/01/2021` tranche date** as a client convention.

11. 🟢 **[The order load is closed](../items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)**
    · 🔑 **[the nightly sync never revisits an imported invoice](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md)**
    · 🟡 **[the client left the 2027 dates alone](../items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)**
    · 🔴 **[the ~50 Academy tickets were closed with the rest](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)**
    · 🔴 **[the training did not land the form topic](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)**
    · 🔑 **[the ticket lifecycle gained a second reverse gear](../flows/The%20ticket%20lifecycle.md)**.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🟢 **Less of a gap than usual**: today's
  production facts were written back by the working sessions that performed them, with
  verification recorded in OI-390 and the journal. 🔴 **What remains unverified is what
  the external sources assert** — whether any asset carries an edition its order date
  cannot account for (OI-424), which record failed the consent flow (OI-423), and why the
  `Diretta` submission vanished (OI-421). `requirements-check` is read-only on the org.
- **The Flows page was not regenerated** although
  [a `notes/flows/` note changed](../flows/The%20ticket%20lifecycle.md). ⚠ The skill cites
  **step 6a-bis of `org-status-check`** and **no such step exists** — reported as a
  documentation defect for a **fourth** run rather than invented here.
- **The requirement register was not touched — stays v1.6.** 🔴 **Eighth consecutive
  run.** **Nineteen** items now sit in front of it, including a reverse-payment state
  machine **live in production** and a credit-note engine in review.
  🔴 **OI-418 is the new sharpest case**: a client requirement with named states and two
  message channels, arriving after go-live was announced, with nobody willing to say
  whether it is in scope. `AGENTS.md` forbids restructuring the register from a note.
- **The San Marino back-port of `Residenza_Fiscale.SM` was not made** — a third run. It
  is a change to the build, not a knowledge write, and nothing in this procedure covers
  editing `force-app/` during a sweep. 🔴 **Still owed in
  [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md),
  with a 1 January obligation inside the owner's leave, which starts in four days.**
- **PR #136 was not reviewed or commented on.** Commenting on GitHub is not this
  procedure's to do, and the PR is not this session's. 🔴 Reported instead.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ Worth noting only that PR #136 adds two objects
  and a ticket-cancelling action with no tests, which is the brief for that task growing,
  not a reason to start it.
- **`JOURNAL.md` was not archived.** It holds **110** session entries against the
  protocol's _"twenty most recent"_ and is ~590 KB. A standing drift, reported since
  mid-October and not introduced here.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone,
  _"Cannot find package 'prettier-plugin-apex'"_. `vault:check` is dependency-free and is
  the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **113 days**
  stale, with none of the 9/12, 10/12 or 11/12 records added by anyone.

## Still unreachable

- **Why the `Diretta` submission produced no record** (OI-421), and whether Salesforce
  retains a refused submission anywhere at all (OI-420).
- **Which record failed `Update_Lead_Consent`, what was wrong with the address, and
  whether it is one or a pattern** (OI-423). **Why `$Record` was null.**
- **Whether anything the `amministrazione` user hand-edited was saved**, and whether any
  asset in production carries an edition its order date cannot account for (OI-424).
- **Whether the client has been told the VAT guard is gone** (OI-419), and the decision
  on short forms that is not a fake VAT. **Whether the Contact match is email or email
  plus phone** (OI-414) — the written acceptance criteria and the code still disagree.
- **A ruling on whether the differentiated sends are Fase 1 or an extra** (OI-418), the
  mapping between the client's state words and the asset state machine, and what editing
  `Campagna` and `Stato` together actually triggers.
- **The referenti file**, a load report for the locali list, and a verification that the
  article registry really is in sync (OI-416) — **a second day, and go-live is Monday**.
- **The definitive `Categoria` / `Sottocategoria` list** (OI-422, OI-265 — forty-eighth
  day), and whether `Altri Servizi` and `Generica` are to be created or removed from the
  forms.
- **The two cancelled orders still in production** from the November load (OI-407), and an
  answer on the two 2024 orders with a zero-amount line against multi-line invoices.
- **Which Mexal code is valid for each of the six duplicated customers** (OI-408).
- **Whether the twenty test companies were actually deleted** (OI-409) and an inventory of
  the 3 December records against that list (OI-403).
- **The four 2027 editions' real dates** and **the behaviour with a null `Inizio evento`**
  (OI-411) — a third run of asking, and answerable from the repository.
- **Which flows were switched off and which duplicate rules were lowered**, who did it,
  and when they come back (OI-413). **Who _"Anna"_ is**, confirmed rather than inferred.
- **A named owner for the tutors from Tuesday**, when Aurel Mrruku is away (OI-417), and
  **a first-day plan**: who they call, and where a failure is recorded.
- **The client's acknowledgement of the 14 December go-live** — never given in writing for
  any date.
- **Who populates `Nome_Form_Origine__c`** — the client builds the forms and nobody has
  told them the hidden field exists.
- **The WhatsApp template and its copy, the sender identity and the number** (OI-426,
  OI-133), and Meta's answer.
- **The roles of Christian Catalini and Roberto Cevoli**, and whether either holds a
  Salesforce user. **Whether the _"Cristian"_ of 13/11 resolves to Christian Catalini.**
- **A meeting for Roberto Cevoli's marketing-flow questions**, which Elena Spini routed to
  Fabrizio Mastracci and nobody booked.
- **The two San Marino values as actually saved in production**, and a test that a San
  Marino customer reaches Mexal with the new sezionale (OI-404).
- **The 03/12 end-to-end recording** — `drive.google.com/file/d/1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`
  returns _"Requested entity was not found"_ for a **fifth** run. **Ask Fabrizio
  Mastracci to share it.**
- **A specification for the omaggio flow** (OI-405), **whether a `prodotto omaggio` exists
  in the catalogue**, **the list of the ~50 Academy customers** (OI-400, a **sixth** ask,
  and the population is now closed), and **whether anyone has used the referente-swap
  stopgap** (OI-406).
- **Why the client never adopted the platform** — a **fourteenth** day; they were in the
  mailbox and on a call all day and nobody asked.
- **The identity, email, scope and org of the marketing user** (OI-397), and the **user
  access matrix**.
- **The PEC of 17 November and ROMI's reply as sent** — a **twenty-first** day. Ask Angelo
  Pastorelli, Elena Spini or Gianpaolo Motta for the PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**; **what Elisa Migliano's new case
  is**; **an answer on `fatturato` vs `incassato`**, asked twice on 30/11; **the split of
  the 20-day estimate**, restated unchanged in the 11/12 weekly status.
- **ROMI's training record against the 20 contractual hours** (OI-378, now with two
  modules needing follow-up sessions); whether the 19/11 test pack was ever sent; an owner
  for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a twenty-first day.
  **Whether the Fase 2 deck gets corrected** (OI-386) — a **fifteenth** day.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230) — a
  twenty-fourth window. **The picklist workbook** (OI-265, **forty-eighth day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and the
  catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363); the six tutors' MFA/passkey enrolment (OI-300); the contract
  with the missing third signature (OI-336); whether `numero tranche` and `tipo biglietto`
  are defined per article (OI-329); the corrected mail replacing the 11/11 approval
  (OI-352).
- **The twelve `PLUS_B` values** · **whether the standing 30/07 marketing follow-up notes
  exist at all**.

## Written back

- **10 new item ids — OI-417 to OI-426. Next free is 427.**
- **13 existing notes updated** (`updated:` bumped to 2026-12-11): **OI-378**, **OI-382**
  (→ **resolved**), **OI-387** (→ **in-progress**), **OI-389** (→ **in-progress**),
  **OI-390**, **OI-397**, **OI-400**, **OI-407** (→ **resolved**), **OI-411**, **OI-412**,
  **OI-414**, **OI-415** (→ **resolved**), **OI-416**, plus
  [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md) and
  [the Mexal sync note](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md).
  **Five status changes.**
- 🟢 **A meeting was drilled properly**: the transcript is preserved verbatim at
  `meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md`, with
  [the meeting note](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md) and
  the per-meeting recap in **both languages**.
- **2 person notes renamed and rewritten** — `Christian C` → **Christian Catalini**,
  `Roberto C` → **Roberto Cevoli**, with the five inbound links fixed. The `id:` values
  are unchanged.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended. ⚠ It had not been touched by the day's working sessions
  and still read 2026-12-10.
- **INDEX.md** — 12 rows added (10 items, 1 meeting, 1 trace) plus the two renames. Note
  count **701 → 713**.
- **`meetings/open-items.md` and `.it.md`** — 13 rows bumped to 2026-12-11, **10 new rows
  each** (#417-#426), and **#382, #407 and #415 moved to Resolved** in both.
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — nineteen unregistered items.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Deliberate
  omissions: **every customer record value in the orders thread** — the Mexal customer
  codes, the ragioni sociali and the amounts of the two cancelled orders and the four 2024
  orders, and the customer code Aurel Mrruku read out on the call; **the address that
  failed the consent flow** is not in the notification and would not be copied if it were;
  **the client attendees' email addresses**; and ⚠ **the last ~20 lines of the preserved
  transcript, a private telephone call of Fabrizio Paganelli's picked up after the
  sign-off** — the transcript is a raw record and is never edited, and nothing from that
  passage is carried into any note. ⚠ The Salesforce org id, flow API name, Drive file
  ids, Slack ids and commit SHAs recorded here are **identifiers from notifications, from
  Drive and from git**, not credentials. Order numbers are kept because order identifiers
  are already in this record.
