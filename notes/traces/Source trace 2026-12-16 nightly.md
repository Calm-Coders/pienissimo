---
id: trace-2026-12-16-nightly
type: reference
status: active
updated: 2026-12-16
watermark_used: 2026-12-15T22:00Z
external_watermark: 2026-12-16T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-16 nightly

**Watermark for the next `requirements-check` run: 2026-12-16T22:00Z, single value.**

**Watermark used: 2026-12-15T22:00Z**, the `external_watermark` stated by
[the 15/12 nightly trace](Source%20trace%202026-12-15%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-16 ~21:35Z.

🔑 **The day the client started asking for things again and ROMI started building them
again, in the same afternoon, without either side telling the other.** Twelve client
mails, seven commits, two merged PRs, three defects fixed in source — and zero outbound
mail to Pienissimo.

🟢 **Environment note.** The clone opened on **`main`** (config only, 17 tracked files)
with none of the knowledge layer present; `DevMain` did not exist locally and needed
`git fetch origin DevMain:DevMain` first. **Fifty-fifth run, same opening pattern.**
Working tree **clean** at start, `DevMain` at **`931528f`** — 🟢 **not the previous
nightly commit**, the first time in five days that human work was ahead of the record.

⚠ **`MAP.md`'s first 120 lines are ~134 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **The `requirements-check` skill still cites "step 6a-bis"
of `org-status-check` for regenerating the Flows page, and no such step exists in that
file** — pre-existing documentation defect, reported for a **seventh** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/15 -in:draft`, 50 requested | **24 estimated, 21 threads returned.** 🔑 **Twelve new client mails from Fabrizio Paganelli**, all **read in full**: `Richiesta Call` `1a27ea2e474d0ba2` 11:35:32Z · `Note e Tag` `1a27efc972d12c12` 13:13:30Z · `Gestione Preventivi` `1a27f08f3343a2fb` 13:27:00Z · `Pagina Iniziale` `1a27f0e10f53dddc` 13:32:35Z · `Account - Mandato Rid` `1a27f15de8ccaec3` 13:41:07Z · `Cambio Ragione Sociale` `1a27f1c8b5a864ea` 13:48:24Z · `Preventivi - Nome Referente` `1a27f20cadb81f4f` 13:53:03Z · `Tipo Record - Opportunita` `1a27f27050c4aefa` 13:59:51Z · `Creazione Lead` `1a27f486f9b90a9b` 14:36:20Z · `Finestre Gestione Prodotti` `1a27f4ed784913a4` 14:43:20Z · `Schermata Invia Per Accettazione` `1a27f521138ee94c` 14:46:51Z · `Configurazione Bundle` `1a27f7a5fd5245db` 15:30:53Z · `Ordine in Errore` `1a27fc1d3b997318` 16:48:57Z. Plus the **21/12 call invitation** `1a27eb1c1f4c0cc5` 11:51:48Z and **three ROMI-internal forwards to Anita Aga** at 10:31-10:33Z marked _"FYI >> ID 1 / ID 2 / ID 3"_ |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente) after:2026/12/15`, 50 requested, summary view | **24 estimated, 0 further Pienissimo.** The non-Pienissimo hits are a **LIFE365** invitation, a **Jira** weekly digest, **Gemini notes for a VISION call** and an **IUAD** web-to-lead thread — **other clients, none opened** |
| **Gmail** | notification threads, read in full | 🔑 **`LeadConversionTrigger` Apex exceptions ×2** — `1a27e7feb818f153` **10:57:21Z** and `1a27f8af3147bc84` **15:49:02Z**, both `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY`, user `005SW00000R9lJV`, records `006SW00000emGrTYAU` and `006SW00000emtw3YAA`. 🔴 **`Update_Lead_Consent` flow errors ×2** — thread `1a27e8039cb32854`, **10:57:41Z** and **15:49:12Z**, element `Opt_In`, v6 Active, Tech Romi, `$Record` null |
| **Gmail** | `ATTENZIONE` notification thread `1a27fa778391118c`, metadata enumeration + one body | 🔴🔑 **100 messages, 16:20:11Z to 16:25:04Z** — a five-minute burst. One body opened (`1a27fab426128704`, 16:24:19Z): **`Errori: 29`**, with a `consent_import_errors.csv`. 🔑 **So this is not 100 single failures but a bulk run.** ⚠ What ran was not established. 🔒 **No attachment was downloaded from the burst and no contact-point value is recorded** |
| **Gmail** | `in:sent after:2026/12/15`, 30 requested | **2 threads, both other clients** — a `247 / SALESFORCE` alignment and a `247.it` MacroPOS thread. 🔴 **No Pienissimo mail was sent from this account at all**, and the 16/12 inbound mails carry no ROMI reply on any thread — ⚠ unlike 15/12, when Elena Spini answered two from her own mailbox, **nothing went back to the client on 16/12 from anyone** |
| **Drive** | `modifiedTime > '2026-12-15T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **10 files. 🔑 One Pienissimo, and it matters.** `New Requests 16.12` (`1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8`), Elena Spini, created 10:13:17Z, modified 15:49:41Z — **six rows, read from the content snippet**, recorded as [a reference note](../The%20New%20Requests%20tracker%20of%2016%20December.md). The rest are other clients: BE MA BBP v1.1, Runtime Manager parameters, Vision CR-08/CR-12, Integrazioni Vision Mulesoft, a LIFE365 Gemini-notes folder and its document, a Vape price list — **none opened** |
| **Drive** | `(title contains 'Pienissimo'/'biglietti'/'referenti'/'Academy'/'preventiv'/'Richieste'/'Requests') and modifiedTime > 2026-12-15` | **1 hit, the same `New Requests 16.12`.** 🔴 **Still no referenti file, no migration document, no training material, no omaggio specification, no list of the ~50 Academy customers, and no corrected contract** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Requested entity was not found"_.** **Eighth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM), `oldest` 1797372000 | 🔑 **14 messages, 08:47-15:35 CET. Read in full.** The decisive internal source of the run: Aurel Mrruku's return (_"io sono operativo"_, 15:20:28), his triage (_"piccole evolutive o mantainance"_, 15:21:24), Elena Spini's deferral (_"prendiamo tempo … ne parliamo lunedi"_, 15:32:51), _"quelle 4 che ho detto ad Ana"_ (15:33:04), _"ok li stiamo portando in prod"_ (15:33:18), and the 17/12 status call asked for and not committed to (15:34:10-15:35:09) |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **11 messages, 09:08-14:55 CET.** 🔑 **Two Pienissimo**: the PR #136 link at 14:35:23 and the PR #137 link at 14:54:05, both posted by Anita Aga to get them merged (_"do e pranosh edhe pak pr please tek vf1 dhe pienissimo"_, 11:03:28). The rest is Cassa in Cloud / VFL1 |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) · `C0C38JJ9D1T` (marketing group) | 🔴 **0 messages each.** ⚠ **The project channel has now been silent since 11/12** — five days — and there is still no weekly status |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **The 15/12 nightly report, 22:48:07 CET, and nothing since.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-15`, by timestamp | **3 hits, 0 new** — all three are the Anita Aga DM messages already read |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **118 days**. ⚠ Nobody added the 11/12, 14/12 or any later record |
| **Fathom** | `list_meetings created_after 2026-12-15T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-first consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-15T22:00:00Z`, five commit diffs read | 🟢🔑 **7 commits, the silence broken.** `3ba0ee0` 12:24:37+01:00 · `1999831` (merge #136) 13:43:05Z · `2b83aff` 14:49:29+01:00 · `940143d` 14:50:30+01:00 · `8b425b2` 14:51:07+01:00 · `56208b8` (merge #137) 13:56:06Z · `931528f` 15:16:48+01:00. All five content commits by **Anita Aga**, both merges by **Aurel Mrruku** |
| **GitHub** | `pulls?state=all&sort=updated`, 10 rows | 🟢 **PR #136 merged 13:43:05Z** after five days. 🟢 **PR #137 opened 13:52:14Z and merged 13:56:06Z — four minutes.** 🔴 **No open PRs remain**, and neither PR carries a review, an approval or a comment |
| **Repo** | `notes/` for `updated: 2026-12-16`; `ls notes/items` max-id; the `Agente` permission set, `QuotePdfStandardContract`, the flexipages, `MexalIntegrationTest.cls`, `Residenza_Fiscale.SM.md-meta.xml` and `.forceignore` | 🔑 **Nothing in the repository was dated 16/12 before this run** — the day's commits are all build, no knowledge writes, no journal entries. Max existing id **433**; **434-447 allocated here, next free is 448**. 🔑 **The decisive reads of the run were in source, not in mail**: the two added `userPermissions`, the `/sig1/` anchor and the `documentDate` attribute, the `AttachedContentNotes` related lists, and 🔴 **the San Marino record still at `P` and `1` with `customMetadata` absent from `.forceignore`** |

## Found

1. 🔑 **[Twelve client requests in three and a half hours, deferred to 21 December](../items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)**
   — **OI-434, new**, with **OI-435 to OI-446** for the individual requests. 🔑 Every one
   from real tutor use; several written _"stando di fianco ai tutor"_, which no earlier
   report in this record was. 🟢 A call was booked sixteen minutes after it was asked
   for. 🔴 **ROMI then decided internally to answer none of them first**, and the client
   holds only the invitation. 🔴 **No triage classifies any of the twelve** as Fase 1,
   maintenance or chargeable change, with the Fase 1 perimeter closed on 14/12.
   ⚠ **"Ana" reads as Anita Aga** on three converging pieces of evidence — still not a
   confirmation.

2. 🟢🔑 **[Two permission refusals were fixed, and the record's own hypothesis was right](../items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)**
   — **OI-427 and OI-432 updated.** `8b425b2` adds **`EditEvent`** and
   **`CreateCustomizeFilters`** to the `Agente` permission set. 🔑 OI-432 named
   _"Create and Customize List Views"_ and the Agente population as a hypothesis on
   15/12, from the pattern alone; **both were correct**. 🔑 The scope was narrowed
   deliberately — private list views, **not** management of the public ones. ⏱ 26 hours
   and 2 days 22 hours respectively. 🔴 **The client was told neither**, after a written
   promise to update them.

3. 🟢🔑 **[All three CORSI contract defects were fixed](../items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)**
   — **OI-431 updated.** `2b83aff` adds a required `documentDate` attribute replacing
   two blank date rules, a bank-coordinates block under the payment method, and a
   signing line carrying a **`/sig1/` DocuSign anchor**. 🔑 **So the missing signature
   was a missing envelope anchor**, which answers the open question of whether the fault
   was template or DocuSign: it was the template, in what it offered DocuSign.
   🔒 **The bank identifiers are not copied into any note.** 🔴 The client was not told,
   and the PPLUS corrections are owed a second day.

4. 🔴🔑 **[LeadConversionTrigger failed twice in production](../items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)**
   — **OI-447, new.** `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` updating the
   converted Opportunity, at `copyConvertedFields` line 108, 10:57:21Z and 15:49:02Z.
   🔑 The trigger at the centre of the form-to-Lead design and the same class as the
   OI-412 guard. 🔴 Unhandled, no log, one unread inbox. ⚠ The failing user is
   unresolved and is **not** Tech Romi.

5. 🔴🔑 **[The consent failures became a bulk event](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
   — **OI-423 updated.** Two more flow errors, then **~100 notifications in five
   minutes** from 16:20:11Z, one reporting **`Errori: 29`**. 🔑 **A bulk operation, not
   form traffic** — a re-run of the consent import is the obvious candidate and
   ⚠ **nothing confirms it**. 🟢🔑 **The US Pacific display timezone is now settled** on
   two independent eight-hour samples; it should be applied, not re-derived.
   🔒 No value copied.

6. 🟢 **[The technical lead returned](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md)**
   — **OI-428 resolved.** _"io sono operativo"_, 15:20:28 CET, a day earlier than
   stated, and a return to the work: he read the client's mail, spoke to Anita Aga and
   merged both PRs. ⚠ The 15-18 December leave remains unexplained. ⚠ The 17/12 status
   call he asked for was **not** committed to. 🔑 **All three permission refusals of the
   week were raised while nobody was on the work, and two were fixed within hours of
   someone being on it again.**

7. 🟢 **[PR #136 merged, and credit notes were scoped away from the tutors](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated.** `3ba0ee0` removes 50 lines from the `Agente` permission set,
   withdrawing tutor read on both credit-note objects, four of their fields and the two
   reverse-payment flags. 🔑 **A deliberate scope decision**; ⚠ nobody recorded who made
   it or whether the client knows. 🔴 Still no review, approval or comment on either PR.

8. 🔴 **[San Marino went backwards](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)**
   — **OI-404 updated.** `931528f`, the day's only deployment-shaped commit, rewrote
   `MexalIntegrationTest.cls` to assert against `Residenza_Fiscale__mdt` instead of the
   literals `P` and `1` — **without back-porting the production values**. 🔴 The record
   in source is unchanged since `731c7ac`, `customMetadata` is **not** in `.forceignore`,
   and the literals were the only thing in the repository that stated the intended
   values. ⚠ **Whether a production deployment ran on 16/12 and what it contained is not
   established.** **Sixteen days to the obligation.**

9. 🔑 **[ROMI opened its own triage sheet, with its own numbering](../The%20New%20Requests%20tracker%20of%2016%20December.md)**
   — new reference note. Six rows, four `Deployed`, two unstarted and both owned by
   Aurel Mrruku. 🔴 **Its `Id` column runs 1-6 and is unrelated to the `OI-NN` numbers
   the client is cited against** — two numbering schemes now describe the same work.
   Row 6 is **OI-430**, reassigned and relocated to the community page →
   [OI-430 updated](../items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md).

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6
  of `org-status-check` was **not** run. 🔴 **Everything marked `Deployed` on ROMI's own
  sheet is unverified**, and four of this run's findings terminate in the org: whether
  the two permissions reached production and the users hold the permission set
  (OI-427, OI-432), who `005SW00000R9lJV` is and whether any Lead is half-converted
  (OI-447), what ran at 16:20 (OI-423), and **whether the 16/12 production deployment
  included the San Marino custom metadata** (OI-404) — which is now the sharpest
  unanswered question in this record. `requirements-check` is read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`** and
  **no such step exists**, reported as a documentation defect for a **seventh** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Eleventh consecutive
  run.** **Forty** items now sit in front of it, fourteen of them opened today. 🔴 **The
  twelve client requests are the register's sharpest test yet**: they are requirements,
  from the client, in writing, and none of them is classified as Fase 1, maintenance or
  change request. `AGENTS.md` forbids restructuring the register from a note.
- **Six attachments were deliberately not opened** — the screenshots on OI-437, OI-438,
  OI-439, OI-440, OI-443, OI-444, OI-446 and the WhatsApp photograph on OI-445. 🔴 **Four
  findings are incomplete because of it** and each note says so; the bodies carried the
  request in text and the images carry the detail.
- **The San Marino back-port was not made** — a sixth run. It is a change to the build,
  not a knowledge write, and it now needs a deployment decision rather than an edit.
- **No PR was reviewed or commented on.** Both of the day's PRs were merged before this
  run began.
- **No Apex test class was written or proposed.** Standing instruction. ⚠ **`931528f`
  modified `MexalIntegrationTest.cls`**, which is recorded here as evidence under OI-404
  and **not acted on**. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged.
- **`JOURNAL.md` was not archived.** It holds **113** session entries against the
  protocol's _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **118 days**
  stale.

## Still unreachable

- 🔴 **Whether the 16 December production deployment included `customMetadata`**, and
  therefore whether San Marino's statutory `S` and `5` are still in production (OI-404).
  **The single most consequential open question of this run**, sixteen days from the
  obligation.
- **Who `005SW00000R9lJV` is**, and whether any Lead converted on 16/12 is now
  half-converted with an Opportunity whose fields were never copied (OI-447).
- **What ran at 16:20:11Z** to produce ~100 consent notifications, and whether a refused
  consent loses the Lead or only the consent (OI-423).
- **Whether the `Agente` permission set actually reached production** and whether the
  affected users are assigned it (OI-427, OI-432) — ROMI's own sheet says `Deployed`
  and nothing verifies it.
- **What the twelve requests are classified as** — Fase 1, maintenance or chargeable
  change — and **whether Pienissimo has been told that eleven of the twelve wait until
  21 December** (OI-434).
- **The content of seven unopened screenshots and one WhatsApp photograph**, which hold
  the detail of OI-437, OI-438, OI-439, OI-440, OI-443, OI-444, OI-445 and OI-446.
- **What error the client actually hit** on the order (OI-446), and whether Integration
  Logs cover order failures and who can read them.
- **Where the one-line-per-product-code rule lives** (OI-436), and whether the tranche
  requirement has a different answer.
- **The Mexal field holding the RID mandate** and whether the WEBAPI exposes it (OI-438)
  — the WEBAPI credentials are still owed.
- **What `Azienda Obsoleta = SI` does to an Account**, and the handling for orders and
  referenti on a changed company name (OI-439).
- **Whether the corrected CORSI contract has been tested**, and **the PPLUS corrections**
  promised for 15/12 — a **second** day owed (OI-431).
- **A second recipient on the production notifications** — owed since 11 December, now
  **five days**, against four days of unread notifications and ~100 more today.
- **Whether the five-day quote transition and the two-day reminder task exist in
  production** (OI-433) — unanswerable from source, no flow metadata at all.
- **The roles of the five client mailboxes** — Valentina Veronesi, Martina Pizzoni,
  Barbara, Sara D., Carmen T. — and **Carmen T.'s surname**.
- **The API name of the skipped-edition flag, the rule that raises it, and a build date**
  (OI-429), and how a holder who skips twice is represented.
- **Whether `data fine evento` exists on the Campaign** (OI-430) — and now **which
  surface it is wanted on**, since ROMI's sheet says the community page — and **the four
  2027 editions' real dates** (OI-411), a sixth run of asking.
- **Whether the eleven WhatsApp templates are approved** (OI-426, OI-133) — ask Matteo
  Distaso.
- **Whether the ~50 Academy manual round has started, and which orders it created**
  (OI-400, OI-405). **The list of the ~50 customers**, a **ninth** ask.
- **Whether a ruling in contract terms on OI-418 will ever be given**, and what the
  revised Fase 2 perimeter contains.
- **Why the `Diretta` submission produced no record** (OI-421), and whether Salesforce
  retains a refused submission anywhere (OI-420).
- **Whether the client has been told the VAT guard is gone** (OI-419). **Whether the
  Contact match is email or email plus phone** (OI-414).
- **Whether anything the `amministrazione` or marketing user edited was saved** (OI-424).
- **The referenti file**, a load report for the locali list, and a verification that the
  article registry is in sync (OI-416) — **a seventh day, with the tutors live.**
- **The definitive `Categoria` / `Sottocategoria` list** (OI-422, OI-265 — fifty-third
  day).
- **The two cancelled orders still in production** (OI-407). **Which Mexal code is valid
  for each of the six duplicated customers** (OI-408) — ⚠ now doubly relevant, since
  OI-439 asks the same question for a changed company name.
- **Whether the twenty test companies were deleted** (OI-409) and an inventory of the 3
  December records (OI-403).
- **Which flows were switched off and which duplicate rules were lowered**, who did it,
  and when they come back (OI-413).
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`, 404 on an **eighth** check — ask
  Fabrizio Mastracci). **The PEC of 17 November and ROMI's reply** (26th day).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and the
  catalogue prices** — all promised by mail, all still owed.

## Deliberate omissions

🔒 Three values were seen and are **not** in this repository:

1. **The bank IBAN and BIC** added to the contract template by `2b83aff`. They are in
   `force-app/` because that is the build; they are not repeated in any note.
2. **Every failing contact-point value** behind the ~100 consent notifications. No
   attachment from the burst was downloaded.
3. **The personal reason behind OI-428**, which appears in Slack and in a preserved
   transcript and in no note.

No credentials, tokens, catalogue prices, article-code values or customer records were
copied.
