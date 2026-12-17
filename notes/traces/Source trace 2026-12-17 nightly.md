---
id: trace-2026-12-17-nightly
type: reference
status: active
updated: 2026-12-17
watermark_used: 2026-12-16T22:00Z
external_watermark: 2026-12-17T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-17 nightly

**Watermark for the next `requirements-check` run: 2026-12-17T22:00Z, single value.**

**Watermark used: 2026-12-16T22:00Z**, the `external_watermark` stated by
[the 16/12 nightly trace](Source%20trace%202026-12-16%20nightly.md), selected by
`updated:` frontmatter. **One day.** Scheduled nightly run, executed 2026-12-17 ~21:35Z.

🔑 **The day ROMI finally sent the client something, and the worst news came from inside.**
One outbound client mail that closed three items, two production orders failing on what
looks like the San Marino obligation, a broken ticket send with an unowned cause, a
resignation, and ROMI building Fase 2 while Fase 1 waits.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch origin`
first. **Fifty-sixth run, same opening pattern.** Working tree **clean** at start,
`DevMain` at **`3f3cf67`** — the merge of PR #138, 🟢 **human work ahead of the record for
a second day**.

⚠ **`MAP.md`'s first 130 lines are ~141 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ **The `requirements-check` skill still cites "step 6a-bis"
of `org-status-check` for regenerating the Flows page, and no such step exists in that
file** — pre-existing documentation defect, reported for an **eighth** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/16 -in:draft`, 50 requested | **26 estimated, 26 threads.** 🔑 **Seven new 17/12 messages, all read in full**: `[ROMI-PIENISSIMO] - Modifiche disponibili in produzione` `1a284a5200701f23` **15:35:32Z** · `Errore Integrazione Mexal` `1a2836374f66bd93` **09:44:20Z** · `I: segnalazioni salesforce` `1a2831d15b37b8f2` **08:27:29Z** and Elena Spini's reply `1a284a950f2ac9b3` **15:40:06Z** · `Re: Creazione Lead` `1a28480c942bde7e` **14:55:50Z** · `Re: Account - Mandato Rid` `1a284adf2fdb4b4f` **15:45:10Z** and `R: Account - Mandato Rid` `1a284b3bd99e8938` **15:51:40Z** · `I: Mandato RID` `1a284b425f02d61d` **15:52:05Z**. Plus the `ContactTrigger` exception `1a28404593827801` **12:40:06Z** |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR mexal OR "san marino") after:2026/12/16`, summary view | **25 estimated, 0 further Pienissimo.** The non-Pienissimo hits are a **LIFE365** Google Meet records mail and invitation, a **Jira** weekly digest and a Vision/247 thread — **other clients, none opened** |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/16`, ids then summary | 🔑 **Nine threads, and the 16/12 count in the record was wrong.** The consent burst is **four threads, not one**: `1a27e7ff906dee0a` **8** (English, from 15:49:29Z), `1a27f9f297c2c82e` **100** (from 16:20:09Z), `1a27fa778391118c` **100**, `1a27fabf82b6d6bd` **45** (to 16:27:31Z) = **253 notifications**. One body read (`1a27f8b5ed4ba918`): **`Errors: 1`**, against the `Errori: 29` recorded on 16/12 — so the failed-record count is larger than 253 and unestablished. 🆕 `1a27ebafe901828f` **16/12 12:01:53Z**: _"**16.028 new members added to campaign 'Cmap'**"_ from report `New Contacts & Accounts Report` — ⚠ **the notification does not name the org**. 🟢 **Only one Salesforce notification on 17/12**: the `ContactTrigger` failure |
| **Gmail** | attachments, **two opened** — a first for this record | 🔑🔴 `image001.png` on `1a2836374f66bd93` and on `1a27fc1d3b997318`. **Both are Salesforce Order pages and both carry the same banner**: _"Errore integrazione Mexal — Creazione ordine Mexal fallita (HTTP 400): 6001 - errore gestionale [Codice di esenzione con Natura differente da quella prevista N4 (riga 1)]"_. Orders `00009377` (15/12 18:00, created by **Landing Page Site Guest User**, PPLUS Rinnovo quote, contract `00000108`, `RID FINE MESE DATA FATTURA`) and `00009396` (17/12 10:37, WooCommerce). Both `TEST PIENISSIMO SRL`, `Mexal Integration Status = Fallito`, `ID Ordine Mexal` empty, both `Ordinato`. 🔒 **No amount, agent code or customer identifier is copied into the record** |
| **Gmail** | `in:sent after:2026/12/16`, 30 requested | **2 threads, both other clients** — a `247 / SALESFORCE` alignment and a 247.it brand thread. ⚠ **Nothing Pienissimo was sent from this mailbox** — but 🟢 **Elena Spini sent the production-release mail from her own**, visible here in cc. **The 17/12 silence is broken even though this account sent nothing** |
| **Drive** | `modifiedTime > '2026-12-16T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **40+ files, two Pienissimo.** `New Requests 16.12` (`1nYEaMYsj9gd…`), modified **17:41:43Z**, **six rows → nineteen**, read in full. `Pienissimo_Offerta_Fase_2_V_4.1.pptx` (`1G8uQOTnfvLI…`), modified **08:55:47Z by Elena Spini**, read in full. The rest are other clients — LIFE365 Gemini transcript, Vision Mulesoft, Dazebox portal images, a ROMI holiday plan — **none opened beyond the listing** |
| **Drive** | `list_file_revisions` on the Fase 2 deck | **One revision, 17/12 08:55:50Z.** `lastModifyingUser` = **Elena Spini**. File size now **4.82 MB** against the 6.19 MB recorded on 20/11 |
| **Drive** | `(title contains 'Pienissimo'/'biglietti'/'referenti'/'Academy'/'preventiv'/'Richieste'/'Requests'/'omaggio'/'Mexal') and modifiedTime > 2026-12-16` | **2 hits, the same two.** 🔴 **Still no referenti file, no migration document, no training material, no omaggio specification, no list of the ~50 Academy customers, and no corrected contract** |
| **Drive** | `get_file_metadata 1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec` — the 03/12 end-to-end recording | 🔴 **404 again: _"Item not found"_.** **Ninth** verification; still a sharing request to raise |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group), two pages + three threads | 🔑🔴 **The decisive source of the run, after eleven days silent.** 32 messages 11:50:15-14:23:22 CET, all read: the client's _"grossa urgenza"_ on ticket sends, _"Non e entrato nulla nel flow"_, the `+39` prefix and its Zoho origin, _"sui prefissi non posso fare niente"_, the WhatsApp unblock with V57/V58, _"le mail vanno … ma whatsapp no"_, and 🔴 **Sabatino Rinaldi's resignation** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) + one thread | 🔑 **13 messages, 13:02:20-18:43:31 CET. Read in full.** Aurel Mrruku's _"io devo procedere con le implementazioni richieste da pienissimo?"_, the answer _"per ora andiamo avanti con Scadenziario e Nota di credito"_, the DocuSign-free edition change, the configuration guide, the pipeline request, and 🔴 _"ma e una lista brutta che dovrei rivedere pre-call … le priorita a parte quella della community non le so"_ |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **2 messages, 20:14-20:15 CET**, both **1Password vault links** with no accompanying text. 🔒 **Not followed and not recorded beyond their existence.** What they contain, and whether they are the long-owed Mexal WEBAPI credentials, is **not established** |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`) | 🔴 **0 messages.** ⚠ **Silent since 11/12** — six days — and still no weekly status |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | **The 16/12 nightly report, 22:57:41 CET, and nothing since.** 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-16`, by timestamp | **4 hits, 0 new** — three are the Elena Spini DM messages already read, one is another project's nightly report |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **119 days** |
| **Fathom** | `list_meetings created_after 2026-12-16T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-second consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-16T22:00:00Z`, three commit diffs read | 🟢 **4 commits.** `c567284` 14:43:15+01:00 · `e3c231d` 14:44:31 · `8c0b6fa` 14:45:56, all **Anita Aga**; `3f3cf67` 18:44:04 the merge, **Aurel Mrruku**. 🔑 The decisive reads were the two picklist diffs |
| **GitHub** | `pulls?state=all&sort=updated`, 8 rows | **PR #138 `Credit note`** opened 17:26:03Z, merged 17:44:05Z — **eighteen minutes**, 🔴 no review, no approval, no comment. 🔴 **No open PRs remain** |
| **Repo** | `notes/` for `updated: 2026-12-17`; `ls notes/items` max-id; `Residenza_Fiscale.SM.md-meta.xml`; `.forceignore`; the register's order and tranche states | 🔑 **Nothing in the repository was dated 17/12 before this run.** Max existing id **447**; **448-456 allocated here, next free is 457**. 🔴 **San Marino record unchanged** — `Fatturazione_Elettronica__c` = `P`, `Sezionale_IVA__c` = `1`, `customMetadata` still absent from `.forceignore`. 🔴 **The register has no `Annullato` order state and no `Stornata` tranche state** |

## Found

1. 🟢🔑 **[ROMI told the client, and three items closed](../items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)**
   — **OI-427, OI-431 and OI-432 resolved; OI-434 and OI-435 updated.** Elena Spini's
   `Modifiche disponibili in produzione` mail of **15:35:32Z** announces four things as in
   production and puts the deferral of the rest in writing: _"Le successive richieste le
   discuteremo nella call di lunedi 21 dicembre con Fabrizio."_ ⏱ Two to four days each.
   ⚠ **Nothing was verified against the org.** 🔴 The five users copied on the original
   Calendar report were not copied on the answer.

2. 🔴🔑 **[The Mexal order failure is identified, and the client named San Marino](../items/OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md)**
   — **OI-448, new; OI-404 and OI-446 updated.** Two orders, two days apart, same error:
   `6001 [Codice di esenzione con Natura differente da quella prevista N4]`. **N4 is the
   e-invoicing Natura code for exempt operations.** 🔑 **One was created by the public
   guest user**, so the failure is on a live path. ⚠ The San Marino link is the client's
   _"forse"_, not a verified finding — but it is the first thing outside this record ever
   to point at OI-404, and it points from production. **Fifteen days to the obligation.**
   🟢 Opening the screenshots also showed that the **per-record error surface already
   exists** (`Mexal Integration Status`, an error banner, a `Reinvia a Mexal` button,
   an Integration Logs tab) — what is missing is the notification, which is OI-446.

3. 🔴🔑 **[The ticket sends broke, and the cause is unowned](../items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)**
   — **OI-449, OI-450 and OI-456, new; OI-423 updated.** A client _"grossa urgenza"_ at
   11:50 CET. The contacts never entered the flow, and **the migrated numbers have no
   international prefix** because that is how Zoho held them — _"noi quello abbiamo
   importato"_. 🔴 Flow entry was fixed; **the prefixes were explicitly declined by the
   only person who looked**, and assigned to nobody. 🔴 At the end of the day email
   arrives and WhatsApp does not. 🔴 The definitive flow version is in **draft for the
   client to activate by pasting a URL**.

4. 🔴 **[Sabatino Rinaldi has resigned](../items/OI-455%20Sabatino%20Rinaldi%20has%20resigned%20and%20the%20client%20marketing%20side%20has%20no%20owner.md)**
   — **OI-455, new; his person note updated.** 🔴 He owns the **WooCommerce plugin pushing
   live orders into production** and three inputs owed since May. ⚠ One second-hand line
   in an internal group DM, as a postscript, with no date and no successor.

5. 🔴 **[Deleting a Contact fails on a mandatory Agente](../items/OI-452%20Deleting%20a%20Contact%20fails%20because%20Agente%20is%20mandatory%20on%20the%20Account.md)**
   — **OI-452, new.** A trigger and a validation rule in direct conflict. 🔑 **The third
   production fault in four days touching the agent concept**, after OI-442 and the
   `Codice Agente` visible on both failing orders.

6. 🔑 **[The Mexal RID fields were named by Kreosoft on 21 October](../items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)**
   — **OI-438 updated.** `nr_mandato_sepa`, `dt_mandato_sepa`, `dt_mandato_cli`,
   `stato_sepa_cli`, `stato_seq_sepa`, `tp_incasso_sepa`, `tp_mandato_sepa`. 🔑 **Aurel
   Mrruku and Elena Spini were both cc'd on that thread two months ago.** ROMI's first
   answer — _"viene popolato da Anticipay"_ — was wrong and the client corrected it in six
   minutes. 🔒 The example values are one real mandate and are not copied.

7. 🔑 **[ROMI is building Fase 2 while Fase 1 waits](../items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)**
   — **OI-434 and OI-425 updated; OI-453 and OI-454 new.** _"per ora andiamo avanti con
   Scadenziario e Nota di credito"_ — R1 (three days overdue) and R6 (April 2027) — plus a
   DocuSign-free edition change (R2). PR #138 merged in eighteen minutes with no review,
   adding **`OrderStatus.Annullato`** and **`Tranche__c.Stato__c.Stornata` labelled
   `Annullata`**, 🔴 **neither in the register**, and the label contradicting the API name.

8. 🔴 **[The triage sheet trebled and its author disowns it](../The%20New%20Requests%20tracker%20of%2016%20December.md)**
   — note updated. **19 rows**, fifteen owned by the technical lead and none finished, two
   duplicate pairs, **one `Priorita` value**, and _"una lista brutta che dovrei rivedere
   pre-call"_. Row 16 shows the cost of having no classification: it rewrites the client's
   rule change (OI-436) as _"possibilita togliere filtro se serve, ma e da capire meglio"_.

9. 🟡 **[A named tutor's second point went unanswered](../items/OI-451%20The%20Account%20Personali%20list%20view%20returns%20nothing%20for%20the%20tutors.md)**
   — **OI-451, new; the go-live users note updated.** `barbara@pienissimo.com` is
   **Barbara Giordani, Tutor** — the first of the five go-live mailboxes to be confirmed in
   a role. Her report that `Account Personali` _"e vuoto"_ is the only evidence this record
   holds about what the tutor-scoped view returns, and ROMI's reply does not mention it.

10. 🔴 **[The Fase 2 deck was edited and its residual-Fase-1 slide is three weeks stale](../The%20Fase%202%20offer.md)**
    — note updated; **OI-386 updated.** Elena Spini modified `V_4.1` at **08:55:47Z**. The
    `CRONOPROGRAMMA` slide is word for word what it was on 26 November — _"In produzione
    lunedi"_, _"settimana prossima"_ — while R1 is three days overdue and **R6, dated
    April 2027, was merged to `DevMain` twice in two days**. The total investment now reads
    **€ 40.000,00** against the **€35,000 + IVA** this record holds from V1; 🔒 the
    per-release figures are not transcribed.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Five of this run's findings terminate in the
  org**: whether the exemption code is the San Marino record (OI-448/OI-404), whether the
  announced permissions actually reached production and the users hold them (OI-427,
  OI-432), what `Account Personali` filters on (OI-451), which rule demands `Agente__c`
  (OI-452), and whether flow V58 was activated (OI-456). `requirements-check` is read-only
  on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it
  was not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`** and **no
  such step exists**, reported as a documentation defect for an **eighth** run.
- **The requirement register was not touched — stays v1.6.** 🔴 **Twelfth consecutive run.**
  **Forty-nine** items now sit in front of it. 🔴 **This run is the sharpest case yet**: the
  build added an order state (`Annullato`) and a tranche state (`Stornata`) that the
  register's state machines do not contain, and `AGENTS.md` forbids restructuring the
  register from a note.
- **The 1Password links were not followed.** 🔒 Two vault URLs were posted with no context;
  their existence is recorded and nothing else.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged.
- **`JOURNAL.md` was not archived.** It holds **114** session entries against the
  protocol's _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **119 days**
  stale.

## Still unreachable

- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence**, and therefore whether OI-404 is live in production (OI-448). **The single
  most consequential open question of this run**, fifteen days from the obligation.
- **Whether any non-test order has failed to reach Mexal the same way** since 9 December.
- **How many contacts have no dialling prefix**, and who owns normalising them (OI-450).
- **Why WhatsApp reaches a ROMI number and not the client's recipients** — template
  approval, sender identity or the prefix — and **whether the eleven templates are
  approved**, which Matteo Distaso still owns (OI-426, OI-449).
- **Whether flow version 58 was ever activated** in production, and by whom (OI-456).
- **Confirmation of Sabatino Rinaldi's resignation from Pienissimo**, with an effective
  date, and **who maintains the WooCommerce plugin afterwards** (OI-455).
- **Which validation rule demands `Agente__c`**, and whether the 17/12 Contact delete
  rolled back (OI-452).
- **What `Account Personali` filters on**, and whether any Account satisfies it (OI-451).
- **Who `005SW00000PV5Ja` and `005SW00000R9lJV` are** in the production user list
  (OI-452, OI-447).
- ⚠ **Whether the 16,028-member `Cmap` campaign add was this org**, and what ran at
  16:20 on 16/12 to produce 253 consent notifications (OI-423).
- **Which Salesforce Account field should receive the RID mandate** (OI-438).
- **The corrected CORSI contract retested**, and **the PPLUS corrections** — now a
  **third** day owed (OI-431).
- **A second recipient on the production notifications** — owed since 11 December, now
  **six days**, against three distinct unhandled fault classes.
