# MAP - Pienissimo

Entry point. Keep under 5 KB; if it grows, move detail into a note and link it.

Last updated: 2026-12-31 (nightly sweep, three days - two of them this record's own, because the 29 and 30 December runs both failed to push and are gone. 🔴🔑 THREE production orders are stuck unsent to Mexal, found on 31/12 when the client chased one of them: order 00009387 was refused because Salesforce sends `Fatturazione elettronica` = N for German customers and Mexal accepts only P or S - new OI-470. 🔑 Source settles what the mail left open: all 29 `Residenza_Fiscale__mdt` records were read and 27 of them carry N - every foreign country plus the `Altri_Paesi` catch-all. Germany is simply the first foreign customer to be invoiced. 🔴 Two more orders, 00009366 of 15/12 and 00009423 of 22/12, failed silently for sixteen and nine days on a different error nobody noticed - new OI-471. 🔴 And Aurel Mrruku asked, with twelve hours to spare, whether the 2027 accounting year is open on Mexal, because from 1 January every send uses it - new OI-472, unanswered, and it gates all three re-sends. 🟢 He answered the client in one hour fifty-eight minutes. 🟢🔑 PR #141 merged 29/12 14:05:18Z, `38ff03b`, putting sheet rows 10, 12, 15, 19 and 20 onto DevMain, so the 28/12 'the gap is widening' is discharged - but it is the FOURTH consecutive unreviewed merge, 0 reviews and 0 comments across #138-#141, and merged is not deployed. 🔴 OI-469 re-created: Elena Spini asked on 29/12 when the client is shown UAT and nobody answered; the internal follow-up did not convene. 🟢🔑 Production silent EIGHT consecutive days. ⚠ Three Clockify screenshots arrived with no text and one 9 December entry is booked to Pienissimo for work that matches nothing in this project - recorded, no OI minted, no conclusion drawn. Next free id is 473.) · previously 2026-12-28 (nightly sweep, three days - a near-dead weekend, one working Monday, and the fastest client answer of the month. 🟡🔑 A NEW client defect report: Fabrizio Paganelli, 28/12 10:33:53Z, the `Categoria provvigioni cliente` updates at once on an agent change and the `codice agente` does not - new OI-468. 🟢 Aurel Mrruku forwarded it to Anita Aga and answered the client in FOUR HOURS having tried UAT and production with Fabrizio Paganelli's own user; he cannot reproduce it and asked for a browser-cache clear. 🔑 But the source CANNOT produce that asymmetry - `AccountTriggerHandler.copySelectedAgentFields()` writes both fields in one loop from one `User` query - and the repository holds NO Flow metadata, so the one open explanation needs the org. 🔑 It is the second life of OI-248, same person, same two fields, 15 October: that remedy SHIPPED on 19/10 in `10fa31e` and this record never said so for seventy-four days; two of its three fields are covered and `zona` cannot be, because no `User.Zona__c` exists. 🟡 The requests sheet moved twice - row 14 (OI-438, RID mandate) to `Deployed` seven days after delivery, row 16 `TBD` to `In UAT` with NO OI mapping and no commit, PR or message anywhere naming it. 🔑 Anita Aga summarised the sheet to Aurel Mrruku in a DM at 13:40:20Z - "most are in UAT except 4, 8, 13, 14 and 17" - naming row 14 as unclear fifty minutes before marking it Deployed. 🔴 PR #141 is FOUR DAYS open with `updated_at` one second after creation, 0 reviews, 0 comments, and NO commit reached any branch on 26, 27 or 28 December - ten rows now say `In UAT` against an integration branch untouched since 24/12. 🟢🔑 Production silent FIVE consecutive days, zero exception notifications of any kind. 🔑 The register's `not_built` entry for the agent fields is false in source and was deliberately left for `org-status-check`. Next free id is 469.) | previous: Last updated: 2026-12-25 (nightly sweep, two days - a lost run, five more sheet rows, and a completely silent production. 🔴🔑 The 24/12 nightly run executed and its commit `fd141d7` was NEVER PUSHED - the push was refused and the container reclaimed - so this run re-swept 24/12 from the sources and re-did its write-back; second occurrence, the 3/12 run went the same way. 🟢🔑 FIVE more requests-sheet rows moved to `In UAT` on 24/12 - rows 10 (OI-443), 12 (OI-440), 15 (OI-437), 19 (OI-436), 20 (OI-458) - and they are the exact three blocked Highs plus two Lows, so the 23/12 reading of a triage pattern was a one-day lag. 🔴 But `In UAT` is LESS true than yesterday: all five sit on `ModificationsRequiredByClient2` in PR #141, open since 24/12 16:59:32Z with 0 reviews and 0 comments, and NOTHING of 24 December reached `DevMain`. 🔑 OI-436 is diagnosed and the cause was never a validation rule: a `Map<Id, ProductSelection>` keyed on PricebookEntryId silently overwrote the repeated row. 🟡 OI-440 was built as a formula where the call said lookup, the quote PDF was untouched, `Record.ContactId` was removed from the page and an Account backfill is owed with no owner. 🟢 OI-458 landed on Lead/Opportunity `Sottocategoria__c`, not on a product picklist, and is NOT OI-459's missing edition mapping. 🔴 `54833ea` says "note related list on account" and changes only the CONTACT page. 🟢🔑 Zero production exceptions for two days - LeadConversionTrigger, the consent flow and OrderItemTrigger all clear. 🔴 25 December produced nothing at all. Next free id is 468.) | previous: 2026-12-23 (nightly sweep, one day - the best day this record has had in a month, with one new fault and one old one that got worse. 🟢🔑 The 21/12 triage call turned into delivered work: FOUR requests-sheet rows moved to `In UAT` in a single day - row 6 the community page event dates (OI-430), rows 7.1/7.2 the bundle component net price and tranche net total (OI-444), row 11 the `Iniziativa_Cliente__c` checkbox (OI-441) - all merged to `DevMain` in PR #140, and the repository matches the sheet row for row. 🟢 OI-466 was answered the next morning in one sentence (Opportunity kanban cannot show Chiusa/Persa; use a list view or a report) and 🟢 OI-456 is resolved as a side effect - flow version 58 IS active and is the only active version. 🔴🔑 But Academy 2027 referenti with two orders on one edition get two ticket emails and two WhatsApps: 70 WhatsApp to 64 numbers on 23/12, six doubled, fifteen referenti exposed, no flow defect, the cause is the client's refusal to create a dedicated product for the Academy omaggio, and the client has NOT been told (new OI-467). 🔴🔑 LeadConversionTrigger failed a FOURTH time at 14:25:29Z under a SECOND user `005SW00000R9XWh` - three failures as one user could be one person's access, four under two users cannot; it is the code path, and the query is seven days owed (OI-447). 🔴 PR #139 was merged unreviewed after two days and PR #140 after 86 seconds - 44 files, +1,332 lines, 0 reviews between them - and the `Stornata` -> `Annullata` tranche rename is now on `DevMain` while the register stays v1.6, a sixteenth run (OI-425). 🟢 The client closed the Blu srl thread without pressing, and still has no date (OI-463). 🟢 No consent-flow failure, no `OrderItemTrigger` failure. Next free id is 468.) | previous: 2026-12-22 (nightly sweep, one day - a good day with two bad findings under it. 🟢🔑 The WhatsApp question two ROMI people could not answer was answered and built in ONE afternoon by a third who is not on the project: Davide Bocchieri named `Digital Engagement` at 08:46:27 and by 13:05 had Omni-Channel, Messaging, the `Operatori WhatsApp` permission set on Messaging Unlimited, the `WhatsApp Assistenza`/`WhatsApp Fallback` queues, the `WhatsApp - Instradamento` flow and the Service Console live - OI-462 RESOLVED, the licence dispute settled in the client's favour, and 🔑 it was configuration, not the "sviluppo a parte" it was called. 🔴 But all of it is in PROD only and the mitigation is a chat message - Elena Spini: "ricordiamoci di non sovrascrivere con i prossimi deploy" - untested, client told nothing, capacity unknown because the question was closed on schedule grounds (new OI-465). 🔑 And the client had already been using the channel without being able to read the replies. 🔴🔑 A rule the client's own administration wrote is broken in production and a TUTOR found it: Barbara Giordani, 14:29 CET, Mastery tickets available on an invoice only partially paid with one rata insoluta - the exact inverse of OI-75, settled 06/08 and NEVER verified against the build in four and a half months (new OI-463). Elena Spini promised the scadenziario deploy will fix it, with no date, no established cause, and no source saying that scope contains the rule. 🔴🔑 The Academy form has been losing leads SILENTLY since 18/12: the lead conversion gate opens only on `Nome_Form_Origine__c` or `LeadSource` Web/Website, the form sends neither, `Web` arrives only in `UTM_Source__c` which the code does not read - verified in this repository at `LeadConversionTriggerHandler.cls:12-14`, raises no error of any kind, nobody counts the losses, no fix chosen (new OI-464). 🔴 Consent flow failed a second consecutive day (14:23Z, OI-423, eleven days open). 🟡 New OI-466: `Chiusa/Persa` missing from a kanban view, unanswered, the second request this week arriving outside the triage sheet. 🔴 CORRECTION: PR #139 was open all along - created 21/12 13:26:45Z, eight hours before the 21/12 sweep reported "0 new pull requests and none open"; now a full day open with 0 reviews. ⚠ One commit, Anita Aga's `33875f1`, narrows the payment-reversal rollback to available tickets only - adjacent to OI-463, not its remedy. Next free id is 467.) | previous: 2026-12-21 (nightly sweep, three days - the triage call happened and it worked. 🟢 The 21/12 `Richieste Tutor/Fabrizio` call ran 01:33:03 with Gemini notes AND a full transcript, and the requests sheet now carries seven High, three Low and two TBD across twenty rows against one priority in nineteen; OI-434 resolved, sheet shared 17:51:06Z. 🔑 Contract text changes are definitively ROMI's - Apex+HTML, 75% coverage, a release for one comma - the client accepted it, and Elena Spini committed ROMI to training their IT at project close over Aurel Mrruku's twice-stated objection (new OI-457). 🔑 Bundles ARE sellable on a Vendita Standard and the client did not know, so OI-436's approval opens a duplicate-bundle hole knowingly, half a day's work. 🔑 OI-441's record type was dropped for a non-mandatory `Iniziativa cliente` checkbox, default false = marketing, data quality resting on the tutor remembering. 🟢 OI-438 shipped the same day: 575 RID mandates + 251 statistical categories loaded, nightly sync deployed to Prod, numbers mailed to the client 17:32:52Z, and Kreosoft named `cod_cat_sta` seven minutes after being asked - the first substantive ROMI->client mail since 17/12. 🟢 #tproj-pienissimo broke a ten-day silence with a weekly status: 16 days to finish, Academy funnel live since 18/12, red flag "richieste che continuano ad arrivare". 🔴 But the Fase 1 / maintenance / chargeable classification was never made, the sheet's Owner column was DELETED (fifteen rows unowned), OI-440 - the batch's top-priority defect - got 38 seconds, and OI-439 was deferred a third time at `Low`. 🔴 New production fault: OrderItemTrigger failed 14:10:02Z, "Nessuna mappatura edizione trovata per il prodotto PIENISSIMO LAB (2GG-2PAX)" - ROMI's own guard, no fallback, nobody told (new OI-459); the edition mapping table has been rowless since August. 🔴 OI-423 consent flow back at 17:12:33Z after three clear days - the silence was not a fix, ten days open. 🔴 New OI-458 (a High sheet row never discussed), OI-461 (an unused Performance Plus production user, the cheapest open item there is), OI-462 (customer WhatsApp replies have nowhere to go and two ROMI people disagree about the licence). ⚠ Anita Aga renamed the Tranche `Stornata` state to `Annullata` on DevMain21/12 - the exact register divergence carried since 17/12, renamed again without the register moving. Next free id is 463.) | previous: 2026-12-18 (nightly sweep, one day - a near-silent Friday with one production failure, one defect the client closed without explaining, and one correction to yesterday's record. 🔴 LeadConversionTrigger failed a THIRD time at 10:58:41Z, same user 005SW00000R9lJV, Opportunity 006SW00000esYLpYAM, same line 108 - three failures in three days with nothing done between the second and the third, and the one query that would name the user is two days owed. 🟡 The blocked Lead save stopped, and the client closed it themselves: "Dovremmo aver risolto", 11:42:42Z, answering neither of Elena Spini's two questions - no tutor, no record type, no cause, no remedy, and no ROMI commit or deploy stands between the report and the claim, so OI-442 is not closed but unexplained. 🟢🔑 And the 17/12 record was wrong on its headline: the ticket sends DID recover the same afternoon - the marketing channel continues five messages past the 14:23:22 point that sweep stopped at, and ends 14:31:22 "email+whatspp arrivano" / 14:46:30 "arrivato tutto". OI-449 was fixed inside one working day, the fastest remedy this month; the V58 activation instruction was given at 14:34:46 with its condition met and nothing says it was carried out; 🔴 the missing dialling prefixes were never addressed, so OI-450 is invisible rather than fixed, and nothing was ever sent to the client saying the sends work. 🔴 Otherwise: no commit, no PR, no client mail, #tproj-pienissimo silent a seventh day, Drive and Fathom empty. No new items, next free is still 457.) | previous: 2026-12-17 (nightly sweep, one day - the day ROMI finally sent the client something, and the worst news came from inside. 🟢 Elena Spini's 15:35:32Z production-release mail announced the Agente list views, the Calendar events, the three CORSI contract defects and the Notes related list on Lead, Account and Opportunity, and put the deferral of the rest in writing for the first time - OI-427, OI-431 and OI-432 resolved, two to four days each. 🔴 But the client reported the Mexal order error a second time and this time named the cause: the two screenshots were opened at last and both orders carry `HTTP 400 6001 [Codice di esenzione con Natura differente da quella prevista N4]`, one of them created by the public guest user, and Fabrizio Paganelli's reading is that the account is a San Marino customer - which would make it OI-404's first live failure, fifteen days from the obligation. 🔴 The ticket sends broke in production on a client urgency at 11:50 CET, two causes were found and only one was fixed: the migrated contacts have no international dialling prefix because that is how they came out of Zoho, and nobody owns it [corrected 2026-12-18: the sends recovered at 14:31-14:46 CET the same afternoon - "arrivato tutto" - and the prefix defect was simply bypassed]. 🔴 Sabatino Rinaldi has resigned - the man who wrote the WooCommerce plugin that is pushing live orders into production. 🔴 A third class of production failure: deleting a Contact throws because a validation rule demands `Agente__c`. 🔑 And ROMI's own build order, asked for outright and answered in four minutes, is the scadenziario and the credit notes - both Fase 2 - while twelve Fase 1 tutor requests wait for Monday. The triage sheet grew 6 rows to 19 and its author calls it _"una lista brutta"_ with no priorities. OI-448 to OI-456 opened, next free is 457.) | previous: 2026-12-16 (nightly sweep, one day - the day the client started asking for things again and ROMI started building them again, in the same afternoon, without either side telling the other. 🔑 Twelve separate client mails in three and a half hours, every one of them from tutors using the platform on real work and several written with a named person sitting beside them; Fabrizio Paganelli asked for a call, Elena Spini booked Monday 21 December sixteen minutes later, and then decided internally to answer none of the twelve first - "prendiamo tempo". 🟢 The five-day repository silence broke: seven commits, PR #136 merged after five days, PR #137 opened and merged in four minutes, and three of the week's open defects fixed in source - EditEvent and CreateCustomizeFilters added to the Agente permission set, closing the go-live calendar refusal and the blocked quote filters with exactly the permission the record had guessed, and the three CORSI contract defects corrected, where the missing signature turned out to be a missing /sig1/ DocuSign anchor. 🟢 The technical lead returned a day early and did both merges. 🔴 But nothing went to the client: not one Pienissimo mail was sent all day, so all three fixes, two of them promised in writing, are unannounced. 🔴 Production failed twice unseen - LeadConversionTrigger threw insufficient access on the converted Opportunity at 10:57:21Z and 15:49:02Z, and the consent flow sent roughly a hundred notifications in five minutes, one of them reporting 29 errors, which is a bulk operation and not form traffic; those same notifications settle the US Pacific display-timezone question on two independent eight-hour samples. 🔴 The client asked outright for the anomaly report this project keeps being told it needs. 🔴 And San Marino went backwards: the day's deployment commit rewrote the test to read the metadata instead of asserting P and 1, without back-porting the production values, sixteen days before the obligation. OI-434 to OI-447 opened, next free is 448.) | previous: 2026-12-15 (nightly sweep, one day - the first ordinary working day of the live platform, and it reads like one: the client is using the system and reporting what it finds, three mails in four hours, and ROMI answered two of the three inside ninety minutes. 🟢 The calendar refusal of go-live day is diagnosed and it is the Agente profile, common to every tutor; 🔴 a second refusal on the same population - the quote list filters are blocked - went unanswered for ten hours because it needs the org and nobody has it. The client ran a real signed-contract test and came back with three defects on three pages of the CORSI contract, all accepted in writing with no date and no owner, and the PPLUS corrections promised the same day never arrived. The quote state machine was questioned and answered from the BBP - five days validity from the Opportunity, automatic expiry to 'In Attesa di Accettazione', a two-day reminder task - and not one of those rules can be verified, because the repository holds no Flow metadata at all. The consent flow failed a third day on a third well-formed Italian mobile, so it is not a migration artefact but the public form losing real consents in ordinary use, and all thirteen notifications across three dates are still unread in one unattended inbox. 🟡 The technical lead states a return for the evening of 16 December. Nothing was committed by anyone for a fourth day and PR #136, which holds half of what closes Fase 1, is four days unreviewed; OI-431 to OI-433 opened, next free is 434.) | previous: 2026-12-14 (nightly sweep, three days - go-live day, and the project both arrived and started failing on the same morning: Pienissimo confirmed out loud that they have started using Salesforce, which is the first adoption statement this record holds, and in the same meeting withdrew the differentiated-send requirement they had raised three days earlier, taking a skipped-edition flag and a template change instead; meanwhile the technical lead became unavailable at 09:12 with no stated return on the Monday that was meant to be the handover, production sent eleven consent-flow notifications between 15:43 and 15:52Z which an unopened error report finally diagnoses as malformed telephone numbers reaching the consent action unnormalised - one submission retried ten times, not ten people - and at 16:01 the client reported a named user refused permission to create a calendar event, copying four mailboxes this project had never seen; nothing was answered, because the one recipient of every production notification is away. Elena Spini also stated what closes Fase 1 - scadenziario and nota di credito - and named the rest Fase 2.) | previous: 2026-12-10 (nightly sweep, one day - the migration day: the client's full export arrived and both the account and the order loads went into production, 48 new companies and 10 updated and 177 orders with their lines, tranches and tickets, with nothing sent to Mexal and no mail to customers, and nineteen days of client silence ended with four inbound mails and five questions answered in writing; two of the four registries did not land, the referenti mail carrying no attachment at all; six customers now exist twice in production by the client's own ruling because their Mexal codes were re-minted for VAT numbers Salesforce already held; the client authorised deleting the twenty production test companies and ruled 457 VAT-less companies out of the import; the public form failure was traced to ROMI's own Apex guard in this repository and not to a Salesforce duplicate rule, so the remedy agreed hours later does not clear it; the form-to-Lead design was finally settled under a client escalation, seventy-nine days after it was first asked, and is to be built and tested directly in production on 11 December for a 16:00 client demo; the Account, Lead and Contact creation flows were switched off in production and the standard duplicate rules ordered lowered with nobody owning either restoration; the scadenziario reverse flow was built at last and sits unmerged in PR #134 with the marketing metadata; the ticket send will not fire tonight, by accident rather than design; OI-407 to OI-416 opened, next free is 417) | previous: 2026-12-09 (nightly sweep, two days - 8 December was the Immacolata holiday and produced nothing; the 9 December client call is the richest window since the PEC and the first Pienissimo session since 2/12 to leave any text at all, with Gemini notes AND a full transcript: a San Marino e-invoicing obligation starting 1 January 2027 was brought to ROMI by the client and configured live in production, and the repository still holds the two values it replaced, so source and production are now known to disagree on a statutory field; the complimentary-ticket remedy for the ~50 Academy 2026 customers was decided by the client and then found to have no path through the system - DocuSign gates the order and a zero invoice is impossible - so what went to the client is a seven-step manual procedure plus a stopgap that swaps the main referente on live records; go-live is 14/12 falling back to 15/12, said by Fabrizio Paganelli himself, with an 11/12 check-in, and Aurel Mrruku stated his 15-18 absence on the call; the derivation of "circa 50" is answered and it is one edition; past-edition tickets carry no participants and that history stays in Zoho on a master licence the client will keep; OI-394 is RESOLVED, by Aurel Mrruku and not by the person assigned it; the marketing record type and field are claimed built in UAT and pushed to a branch and there are zero commits anywhere; a third public form was published as a copy while the lead flows still fail; no inbound client mail a nineteenth day; OI-404 to OI-406 opened, next free is 407) | previous: 2026-12-07 (nightly sweep, three days - the 3 and 4 December sessions did happen, were recorded and reached the client in one recap mail on 7/12, so the 04/12 "no trace at all" finding was a pipeline artefact and not a project failure: the 3/12 "Flusso Finale MKT" session ran the ticket chain end to end in production "con esito positivo", which supersedes the risk this record has carried since 3 August, and the marketing training was delivered in two modules with an operational guide attached; the end-to-end recording is the one link that 404s for this account and no transcript exists for any of the three sessions; the 3/12 migration meeting is named at last - Fabrizio Paganelli and Elisa Migliano - and the full export is a client capability limit, not a choice; Elena Spini covers the 15/12 fallback, which is presence cover and not capability cover; the ticket flow sender was changed in production to Pienissimo Eventi with no source copy because the repository holds no Flow metadata at all; "Nome Form Origine" is now a written client commitment and unbuilt; PR #133 merged unreviewed and two constraints on it arrived after the merge; the remaining estimate rose from 15 to 20 days; no inbound client mail a seventeenth day; OI-402 and OI-403 opened, next free is 404) | previous: 2026-12-04 (nightly sweep, two days - the project has a go-live date again and it is in writing to the client: exports 10/12, migration 11/12, LIVE 14/12 with a 15/12 fallback that falls inside Aurel Mrruku's leave and was flagged as void before the mail went out; ROMI's 8-11/12 plan was rejected on 3/12 ("bocciato") by a meeting that left no record; OI-390 is now a written commitment and its 2 December sequencing was corrected; a new ~50-ticket scenario got a 9/12 client meeting; mid-January is client-facing text; OI-395 was answered by the client and built in PR #133, the first human commit since 27/11; the client's marketing team had no user and was given admin over a written objection; a public marketing stack was published to production and both its lead flows fail on DUPLICATES_DETECTED; the 3/12 demo and training left no trace at all; the 3 December nightly run's commit was never pushed and was re-done here; OI-399 to OI-401 opened, next free is 402) | previous: 2026-12-02 (nightly sweep, one day - the 2 December internal pre-flow call happened and it is the richest window since the 30 November call: the client side CONFIRMED mid-January for the scadenziario work (Angelo Pastorelli after speaking with Daniela Morgese, reported second-hand - and it loosens the "entro il 10 di gennaio" of 30/11), ROMI proposed its first concrete migration window (data ready 8 Dec, freeze 9-10, live from the 11th) and Fabrizio Paganelli asked for a 3 December meeting about it, OI-390 got its answer from memory (the remedy was always a script setting past-edition assets to Utilizzato, due after the event, never run because go-live was blocked), the test edition was built in production but only after the edition mapping refused it three times and a live product was unmapped and still has to be restored, and the 3/12 and 4/12 training invitations are STILL unsent a third day; Aurel Mrruku is on leave 15-18 December; OI-393 to OI-396 opened, next free is 397) | previous: 2026-12-01 (nightly sweep, one day - the first of the fifteen estimated days produced no record of itself: 0 commits, 0 PRs, 0 Pienissimo files in Drive, 0 messages in the project channel and no client reply to the 30/11 recap mail; the single finding is a cancelled ROMI-internal slot folded into the 2/12 pre-flow session, and the 3/12 and 4/12 training invitations are still unsent a second day; no new item ids, next free is still 393) | previous: 2026-11-30 (nightly sweep, three days - the 30 November call happened and settled both residual scenarios: the client validated the scadenziario reverse flow and the credit-note design, ruled the already-sent-ticket case and check-in verification out of scope, and said outright that neither blocks adoption - "dobbiamo cominciare a usare lo strumento"; 15 days of work dated "entro il 10 di gennaio"; the migration is a repeat of the order load and waits on client windows; still no new start date; a production defect found in migrated past-edition assets; OI-388 to OI-392 opened, next free is 393) · previously Last updated: 2026-11-27 (nightly sweep, one day - the client is not using the platform at all and has asked for a new import and a new start date, and ROMI's own weekly status names the scadenziario and the credit notes as the only residual Fase 1 items, reversing the deck slide written the day before; Anita Aga starts on another project on 1 December; OI-387 opened, next free is 388) · previously Last updated: 2026-11-26 (nightly sweep, one day - the perimeter for the 30 November call is already drafted inside the contested Fase 2 offer and it omits the scadenziario and the credit notes, the pre-call check left no record, and the client said nothing at all; OI-386 opened, next free is 387) · previously 2026-11-25 (nightly sweep, one day - Gmail came back after four blind nights, the deploy consent exists, the training has dates, and a new migration is on the client's calendar; OI-385 opened, next free is 386) · previously 2026-11-25 (reporting release deployed and verified in production; OI-381) ? previously 2026-11-24 (nightly sweep, one day - direction ordered the reports and dashboards live and the training proposals sent to the client, the deploy is set for 25/11 by 12:00 and is waiting on a written consent Angelo Pastorelli has not given, the briefing promised for 24/11 was delivered as an unrecorded call, and Anita Aga is being reallocated off Pienissimo on the premise that Fase 2 will not start; Gmail unreachable a second night; OI-384 opened, next free is 385) · previously 2026-11-23 (nightly sweep, three days - the 23 November holiday release did not happen, nothing was merged or committed, and the decision the project is waiting on was taken privately between Angelo Pastorelli and the client's direction on the evening of 23/11 with the plan promised for 24/11; one Pienissimo message in three days and Gmail was unreachable; no new ids, next free is still 384) · previously 2026-11-20 (nightly sweep, one day - ROMI answered the PEC on 19 November contesting it in full, the client meeting of 20 November produced a demand for the scadenziario and the credit notes ASAP, the report and dashboard remediation is built and unmerged with a holiday production release planned, and WhatsApp turns out to be blocked by Meta on the client's number; OI-379 to OI-383 opened, Angelo Pastorelli and Giuliano Lanzetti named at last) · previously 2026-11-19 (nightly sweep, one day - the client sent a PEC on 17 November contesting the whole implementation, suspending the 16 November go-live and contesting Fase 2; Fase 2 is stopped, every other thread is frozen, the project manager is barred from client contact, and nobody from Pienissimo came to the final marketing test; OI-375 to OI-378 opened) · previously 2026-11-18 (nightly sweep, one day - the 18 November release went to production in three quick deploys, the client got its first written release note, and the note claims a date format the delta does not contain; OI-374 opened) · previously 2026-11-17 (nightly sweep, one day - the 18 November release was assembled on DevMain in three merged PRs and carries six rows of the client change list, but not the quote-PDF date format the client escalated; the manual-steps tracker grew two production gaps and the client said nothing at all; OI-373 opened) · previously 2026-11-16 (nightly sweep, four days - the users went live, the Opportunity rule was rewritten mid-release and cannot go back, most products are inactive so WooCommerce orders fail, and lead conversion threw again; OI-365 to OI-372 opened) · previously 2026-11-16 (Mexal syncs re-run after a Mexal 500 and moved to 05:00 and 13:00, client-approved; OI-334 resolved) · previously 2026-11-12 (nightly sweep, three days - the client's commercial lead resigned, the migration goes in on 13/11 with thirteen real orders to delete first, the fifty thousand referenti load with fake company and VAT values by the client's own approval, Anticipay works in production at last, and the org was never set to Italian; OI-351 to OI-364 opened, of which 351-356 recover an unpushed run of 10/11) · previously 2026-11-09 (nightly sweep - the Fase 2 roadmap grew to seven releases ending 12 April 2027, the scadenziario reverse gear is release R1 on 14 December, maintenance is priced at last, and the only developer said he cannot do December; OI-346 to OI-350 opened) · previously 2026-11-06 (nightly sweep - the client approved the stage sale contract specification and rejected its Fase 2 premise, sent sixteen untriaged Sales flow changes, and lead qualification broke in UAT for want of agent codes; OI-343 to OI-345 opened) · previously 2026-11-06 (historical Mexal orders loaded into Prod: 8,162 orders, no Mexal call; marketing flows switched off for the load) · previously 2026-11-05 (nightly sweep - the migration exception lists went back to the client, the client was locked out of Prod until Monday, lead conversion threw in production, and the Fase 2 offer grew a second version that contradicts itself; OI-337 to OI-342 opened) · previously 2026-11-05 (DevMain delta deployed to Prod: tranche-before-PDF guard, Gestisci Prodotti UI, Agente and Full_Permission permission sets) · previously 2026-11-04 (nightly sweep - the production chain ran again and ran further: partial invoicing moves one asset at a time, the quote number is on the Mexal document, and nothing can go backwards; OI-329 to OI-336 opened) · previously 2026-11-04 (Prod aligned with UAT: 29 components deployed, the quote number sent to Mexal as `nota`) · previously 2026-11-03 (nightly sweep - the first end-to-end production test ran the whole chain successfully in 02:49:39, and almost everything around it failed: Anticipay times out in production, the UAT mappings cannot be migrated, production test orders cannot be deleted, and a ticket email went to the client for assets still in ordinato; the R0 contract flow is specified in writing a day early, with three pieces of its scope deliberately left out; OI-312 to OI-328 opened) · Source of record: [notes/](notes/)

## Where the project stands

- 🔴🔑 **2026-12-31 - three orders cannot reach Mexal, the configuration behind one of them is wrong for every foreign country, and two nights of this record were lost.** Nightly sweep, watermark **2026-12-28T22:00Z**, **three days** (Tue 29, Wed 30, Thu 31 December). 🔴🔑 **[Salesforce sends an e-invoicing value Mexal rejects for every foreign country](notes/items/OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)** - **new OI-470.** The client could not invoice order `00009387`: Mexal refused the customer anagrafica update that runs immediately before the order send, because Salesforce sends `Fatturazione elettronica` = `N` and **Mexal accepts only `P` or `S`**. 🔑 **Source settles the scope the mail left open** - all 29 `Residenza_Fiscale__mdt` records read: `IT` is `S`, `SM` is `P`, **the other 27 carry `N`**, including the `Altri_Paesi` catch-all. 🔴 **[Two more orders were found stuck for a different reason](notes/items/OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md)** - **new OI-471**: `00009366` of 15/12 and `00009423` of 22/12, _"Codice di pagamento errato o non codificato"_, **failed silently for sixteen and nine days** and found only because an unrelated order was chased. **Nothing detects the condition.** 🔴 **[Whether the 2027 accounting year is open on Mexal is unanswered](notes/items/OI-472%20Whether%20the%202027%20accounting%20year%20is%20open%20on%20Mexal%20is%20unanswered.md)** - **new OI-472**, asked at 11:54Z on 31 December and **gating all three re-sends**. 🟢 Aurel Mrruku diagnosed and answered all of it **in one hour fifty-eight minutes**. 🟢🔑 **[PR #141 merged on its fifth day](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)** - `38ff03b`, 29/12 14:05:18Z, 32 files, +885/-79, putting sheet rows 10, 12, 15, 19 and 20 onto `DevMain`, so the 28 December _"the gap is widening"_ is **discharged**. 🔴 **But it is the fourth consecutive unreviewed merge** - #138, #139, #140 (86 seconds) and #141, **0 reviews, 0 comments, no description on any** - and **merged is not deployed**. 🔴 **[The client UAT walkthrough has no date](notes/items/OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md)** - **OI-469 re-created**: Elena Spini, 29/12 17:05:20 CET, _"quando vogliamo far vedere a Fabrizio il tutto in UAT?"_, deferred to _"appena torniamo dalle vacanze"_ with no date; the internal follow-up **did not convene**. 🔴 **[The 29 and 30 December write-backs were both lost](notes/risks/Risk%20-%20the%20nightly%20write-back%20is%20lost%20when%20the%20push%20is%20refused.md)** - a new risk note: four losses now, no diagnosis, and only the Slack reports survive. 🟢🔑 **Production silent eight consecutive days**, zero exception notifications. ⚠ Three Clockify timesheet screenshots arrived in a DM with no text; one 9 December entry is booked to the Pienissimo project code for work matching nothing in this record. **No OI minted and no conclusion drawn.** Register untouched, still v1.6, 21st run. Next free id is **473**.
- 🔴🔑 **2026-12-25 - the night's work was lost, the sheet ran ahead of the branch, and production said nothing for two days.** Nightly sweep, watermark **2026-12-23T22:00Z**, **two days** (Thu 24, Fri 25 December). 🔴🔑 **[The 24 December run executed and never reached the repository](notes/traces/Source%20trace%202026-12-25%20nightly.md)** — its own Slack report states it: commit **`fd141d7` was made on `DevMain` and the push was refused**, then the container was reclaimed. `fd141d7` is not a valid object here, `origin/DevMain` stands at the **23/12** nightly commit and the newest trace was 23/12. **No ids were allocated by it, so nothing is renumbered.** This run **re-swept 24 December from the sources and re-did the write-back**. 🔑 **Second occurrence — the 3 December run was lost the same way.**
  🟢🔑 **[Five more requests-sheet rows moved to `In UAT`, and all three blocked Highs moved](notes/The%20New%20Requests%20tracker%20of%2016%20December.md)** — sheet modified 24/12 **16:33:39Z** by Anita Aga: rows **10** ([OI-443](notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)), **12** ([OI-440](notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)), **15** ([OI-437](notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)), **19** ([OI-436](notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)), **20** ([OI-458](notes/items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)). Now **4 Deployed + 9 In UAT** of nineteen rows. 🔑 Rows 12, 19 and 20 are **exactly the three Highs the 23/12 run called stuck behind unanswered questions** — so that was a one-day lag, not a rule. 🔴 Five commits, 10:17→17:09 CET on **Christmas Eve**, one person, no DM, no discussion anywhere.
  🔴🔑 **[A third unreviewed pull request, and `In UAT` is further from true than yesterday](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)** — **OI-425 updated.** **PR #141** opened **16:59:32Z**, **still open**, **32 files, +885/-79, 0 reviews, 0 comments, no description**. With #139 and #140 that is **76 files and +2,217 lines across three pull requests with no review between them**. 🔴 **Nothing of 24 December is on `DevMain`**: yesterday's four rows at least sat on the integration branch; these five sit on a developer branch, and the sheet was marked `In UAT` **before the work was even offered for review**.
  🔑 **[OI-436 is diagnosed, and it was a Map key collision](notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)** — **the `uncertain:` is answered and it was none of the three guesses.** Not a validation rule, not a flow, not standard behaviour: `QuoteManageProductsController` collected the submitted rows into `Map<Id, ProductSelection> selectionByEntryId` keyed on `PricebookEntryId`, so **a repeated product overwrote the first row and was gone before any line was inserted**. Now a `Set<Id>` catalogue lookup iterating the request, repeats allowed only when `isStandardOpportunity` — exactly row 19's scope. 🔴 **The duplicate-bundle hole Aurel Mrruku predicted on 21/12 is open, as predicted**, and the rollup impact is still unassessed.
  🟡 **[OI-440 was built as a formula where the call said lookup](notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)** — `Account.Nome_Contatto_Principale__c` maintained by `ContactTriggerHandler` (+72) and a **formula** on the Quote. 🔴 Four gaps: a formula is not a lookup, **the quote PDF was not touched**, **`Record.ContactId` was removed from the quote page** rather than supplemented, and **a backfill of existing Accounts is owed with no owner and no date**. 🟢 **[OI-458 is located](notes/items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)** — `Pienissimo Lab` went onto **Lead and Opportunity `Sottocategoria__c`** with five record types, not onto a product picklist as the note inferred, and 🔴 **it is not [OI-459](notes/items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)'s missing edition mapping**. 🟡 **[OI-437 got a dashboard filter](notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)** on five home-page dashboards — a **view control, not a sharing control**, with **eleven individuals hard-coded** into the options, [Sabatino Rinaldi](notes/people/Sabatino%20Rinaldi%20-%20Pienissimo%20project%20lead.md) among them.
  🔴 **[A Notes related list landed on a page nobody asked for](notes/items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)** — `54833ea` is titled _"added note related list on account"_ and the **only** file it touches is `Contact_Record_Page_Three_Column.flexipage`, `parentFieldApiName = Contact.Id`. 🔑 ROMI told the client on 17/12 that Account already had it and the client confirmed on 21/12 — so either this is redundant and unrequested, or that statement was not true. ⚠ **Not established.**
  🟢🔑 **Production said nothing for two days** — **zero** Salesforce exception notifications of any kind: `LeadConversionTrigger` clear for the first time since its fourth failure ([OI-447](notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)), the consent flow a second day ([OI-423](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)), `OrderItemTrigger` a fourth ([OI-459](notes/items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)). **Absence, not a fix.** 🔴 **25 December produced nothing at all**: no mail, no message, no file, no commit, no meeting. Fathom empty a sixty-eighth run, `#tproj-pienissimo` silent a fourth day, the canvas **127 days** stale, **no outbound mail of any kind from this account in two days**. 🔒 No credentials, prices or personal data entered the records. **Register untouched — stays v1.6**, a seventeenth run. Next free id is **468**.
  — [trace](notes/traces/Source%20trace%202026-12-25%20nightly.md)

- 🟢🔑 **2026-12-23 - the triage call produced work, and a fourth failure proved it is the code and not the user.** Nightly sweep, watermark **2026-12-22T22:00Z**, one day. 🟢🔑 **[Four requests-sheet rows moved to `In UAT` in one day](notes/The%20New%20Requests%20tracker%20of%2016%20December.md)** — against _"four Deployed out of twenty and they are the same four as on 16 December"_, [OI-430](notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md) (community page event dates), [OI-444](notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md) (`Spread_Price__c` plus the new `Bundle_Tranch__c.Totale_Netto__c`) and [OI-441](notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md) (new `Opportunity.Iniziativa_Cliente__c`) all landed, merged to `DevMain` in **PR #140** at **16:57:14Z**, nineteen minutes after the sheet was updated. 🔑 **The repository matches the sheet row for row.** 🔴 The three Highs that did not move are the three with an unanswered question in front of them (OI-440, OI-436, OI-458), and **no classification column appeared** — a third read without one.
  🔴🔑 **[Academy 2027 referenti with two orders receive duplicate ticket messages](notes/items/OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md)** — **OI-467, new.** The administration mailbox reported doubled email and WhatsApp at **11:14:36 CET**; [Fabrizio Mastracci](notes/people/Fabrizio%20Mastracci%20-%20marketing%20automation%20ROMI.md) answered in **fifty minutes** with a clean analysis: the flow sends **per event invitation**, one invitation per order per edition, so a company with two Academy 2027 orders gets two — _"non sono due copie dello stesso messaggio"_, each button points at its own order. **70 WhatsApp to 64 numbers on 23/12, six doubled, fifteen referenti hold more than one invitation.** 🟢 **No defect.** 🔑 The cause is a product-data decision: Elena Spini, _"non hanno voluto creare un prodotto dedicato per sti … omaggio"_, ⚠ which no source in this record minutes. 🔴 **The client has not been answered** — _"dopo preparo una mail"_, and no such mail exists at day's end — and **no remedy was chosen**. The edition is **19 January** and the campaign is sending now.
  🔴🔑 **[LeadConversionTrigger failed a fourth time, under a second user](notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)** — **OI-447 updated, and the previous reading is overturned.** 23/12 **14:25:29Z**, user **`005SW00000R9XWh`** (not `005SW00000R9lJV`), Opportunity `006SW00000f46aHYAQ`, the same `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `copyConvertedFields` **line 108**. 🔑 **Three failures as one user could be one person's missing access; a fourth under a second user cannot be.** It is the code path — the handler does not run `without sharing` and at least two production users cannot update the Opportunity the conversion creates. 🔴 **Five days passed between the third and the fourth with nothing done**, and the one query that would name either user is **seven days owed**.
  🟢 **[The kanban question was answered the next morning](notes/items/OI-466%20The%20kanban%20view%20does%20not%20show%20the%20Chiusa%20and%20Persa%20stages.md)** — **OI-466 resolved.** Elena Spini, 11:03:57Z: _"e il comportamento standard di Salesforce: la vista **Kanban** non mostra le **opportunita** in Chiusa/Persa"_, with three workarounds. 🟢 **The object is Opportunity**, confirmed; the screenshot never needed opening. 🟢 **[And OI-456 is resolved as a side effect](notes/items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)** — _"nel flow e attiva **solo la versione 58**"_, so the version left in draft for the client to activate on 17/12 is live and is the only live version; ⚠ who activated it and when is still unrecorded.
  🔴🔑 **[Two pull requests, 44 files, +1,332 lines, 0 reviews](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)** — **OI-425 updated.** **PR #139** merged at **14:10:59Z** after two days (27 files, +879/-82) and **PR #140** after **86 seconds** (17 files, +453/-26), both by `aureliii`, **0 reviews and 0 comments between them**. 🔴🔑 **The `Stornata` → `Annullata` tranche-state rename is now on `DevMain`**, not on a developer branch: the register divergence carried since 17/12 has become the integration branch's truth, and **the register stays v1.6 for a sixteenth consecutive run**.
  🟢 **[The client closed the Blu srl thread and still has no date](notes/items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)** — **OI-463 updated.** The administration mailbox, 14:46:16Z: _"Sisi avevo capito, era solo per farvi vedere **concretamente a cosa portava questa situazione**"_. 🟢 ROMI is _"gia lavorando **in UAT** su questi temi"_ to the 30/11 specifications — the first statement in this record that the scadenziario work is in UAT. 🔴 **No date, and ROMI is off 24, 30 and 31 December.** 🔒 The invoice number and open amount are in the thread and are not recorded.
  🟢 **Quiet where it matters:** no consent-flow failure ([OI-423](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md), first clear day), no `OrderItemTrigger` failure ([OI-459](notes/items/OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md), third clear day), Fathom empty for a sixty-sixth run, `#tproj-pienissimo` silent a second day, and **not one outbound Pienissimo mail from this account for a second day** — the day's two client mails are Elena Spini's. 🔒 A plaintext password for another client's integration user was posted in a DM for the second consecutive day; recorded, never copied. Next free id is **468**.

- 🔑 **2026-12-22 - a channel fixed by a stranger, a rule the client wrote broken in production, and a form losing leads in silence.** Nightly sweep, watermark **2026-12-21T22:00Z**, one day. 🟢🔑 **[Inbound WhatsApp was built in one afternoon and OI-462 is resolved](notes/items/OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)** — [Davide Bocchieri](notes/people/Davide%20Bocchieri%20-%20Salesforce%20specialist%20ROMI.md), ROMI but not on this project, answered the licence question at **08:46:27** (_"con **Digital Engagement** puoi vedere le risposte"_) and by **13:05** had Omni-Channel and Messaging on, two presence statuses, the **`Operatori WhatsApp`** permission set on **Messaging Unlimited**, the **`WhatsApp Assistenza`** and **`WhatsApp Fallback`** queues, the **`WhatsApp - Instradamento`** flow bound to the number and the Service Console ready, with a written operating procedure. 🔑 The licence dispute is settled **in Elena Spini's favour** and it was **configuration, not the _"sviluppo a parte"_ it was called**.
  🔴 **[But the whole configuration exists only in production](notes/items/OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md)** — **OI-465, new.** Elena Spini, 14:17:20: _"ricordiamoci di **non sovrascrivere con i prossimi deploy** questi setting che ha fatto Davide **direttamente in PROD** ok?"_ 🔑 The only thing standing between the next `DevMain` deploy and the loss of a working customer channel is that two people remember a chat message. 🔴 **Untested** (_"Manca ancora il test con un messaggio reale"_), **the client has been told nothing**, and **agent capacity is unknown** because Aurel Mrruku's question was closed on schedule grounds — _"dobbiamo chiudere sto progetto indipendentemente da tutto ora"_. 🔑 Elena Spini at 08:53:41: **the client had already been using the channel and could not see the replies.**
  🔴🔑 **[Tickets are available on a partially paid invoice in production](notes/items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)** — **OI-463, new**, and it is the **exact inverse of [OI-75](notes/items/OI-75%20Ticket%20availability%20rule.md)**. [Barbara Giordani](notes/people/Barbara%20Giordani%20-%20Pienissimo%20tutor.md), a Pienissimo **tutor**, 14:29 CET: _"come mai i biglietti mastery … sono **disponibili anche se la rata non e stata saldata totalmente ma solo parzialmente pagata**"_; administration forwarded it at 16:20Z — one instalment came back **insoluto** and the invoice is open. 🔑 **The rule and the breach come from the same place**: administration settled _"paid in full; partial payment releases nothing"_ on 06/08, and **nothing ever verified it against the build in the four and a half months since**. Elena Spini, 17:18:44Z: the **scadenziario** deploy will correct it, per the 30/11 specifications — 🔴 **no date**, 🔴 **no established cause**, ⚠ **and no source says that scope contains this rule**.
  🔴🔑 **[The Academy form does not send Nome Form Origine, so the lead never converts](notes/items/OI-464%20The%20Academy%20marketing%20form%20does%20not%20send%20Nome%20Form%20Origine%20so%20the%20lead%20never%20converts.md)** — **OI-464, new.** A production submission against a VAT number already on file created a Lead and nothing else. Aurel Mrruku, 16:28:17: _"il form non ha inviato il campo nascosto **Nome Form Origine** … la conversione automatica non e mai partita. **Non e andata in errore**"_; _"`Web` e arrivato solo in `UTM_Source__c`, **che il codice non guarda**"_. 🟢 **Verified in this repository** — `LeadConversionTriggerHandler.cls` lines 12-14 are the gate. 🔴 **It raises nothing at all**, so no alerting path this project has can see it; the funnel has been **live since 18/12**; **nothing counts the losses**; no fix was chosen and no owner taken.
  🔴 **[The consent flow failed a second consecutive day](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)** at 14:23:02Z/14:23:11Z — **eleven days open**, and 🔑 **two failures of the public-form chain in one afternoon, one loud and one silent**. 🟡 **[New OI-466](notes/items/OI-466%20The%20kanban%20view%20does%20not%20show%20the%20Chiusa%20and%20Persa%20stages.md)**: Fabrizio Paganelli asked at 14:42:02Z why `Chiusa/Persa` is missing from a kanban view — unanswered on the day, **second request this week to arrive outside the triage sheet**.
  🔴 **[Correction: PR #139 was open all along](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)** — created **21/12 13:26:45Z**, about **eight hours before** the 21/12 sweep reported _"0 new pull requests and none open"_. Now a full day open with **0 reviews and 0 comments**, still carrying the `Stornata` → `Annullata` tranche rename the register does not reflect. ⚠ One commit: Anita Aga's `33875f1` narrows `PaymentReversalService` so only **available** tickets roll back — **adjacent to OI-463, not its remedy**. ⚠ **Register untouched — stays v1.6**, fifteenth run. Next free id is **467**.
  — [trace](notes/traces/Source%20trace%202026-12-22%20nightly.md)

- 🔑 **2026-12-21 - the triage call happened and it worked.** Nightly sweep, watermark **2026-12-18T22:00Z**, three days. ⚠ **Backfilled on 2026-12-22**: the 21/12 run updated this file's header and never added its body entry. The full account is in **[the 21/12 trace](notes/traces/Source%20trace%202026-12-21%20nightly.md)** and in the recap; in short — the `Richieste Tutor/Fabrizio` call ran **01:33:03** with Gemini notes and a full transcript and put **seven High, three Low and two TBD** on the twenty-row sheet (**OI-434 resolved**), 🔑 contract text changes are definitively ROMI's and Elena Spini committed ROMI to **training the client's IT** over Aurel Mrruku's twice-stated objection (**OI-457**), 🟢 **OI-438 shipped and was reported to the client** (575 RID mandates, 251 statistical categories), and 🔴 **OI-459** (`OrderItemTrigger` failed on a missing `PIENISSIMO LAB` edition mapping), **OI-458**, **OI-461** and **OI-462** opened. 🔴 The Fase 1 / maintenance / chargeable classification was never made and the sheet's `Owner` column was deleted.
  — [trace](notes/traces/Source%20trace%202026-12-21%20nightly.md)

- 🔑 **2026-12-18 - a quiet Friday, a third production failure, and yesterday's headline was wrong.** Nightly sweep, watermark **2026-12-17T22:00Z**, one day. 🔴 **[LeadConversionTrigger failed a third time](notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)** — **18/12 10:58:41Z**, the **same user** `005SW00000R9lJV` as both 16/12 failures, Opportunity `006SW00000esYLpYAM`, the same `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `copyConvertedFields` line 108. 🔴 **Two days passed between the second and the third with nothing done**; the one query that names the user is still owed. 🔑 Three failures, three days, three records, one user, one line, **no action** — the only recurring production fault here with class, line and user all known.
  🟡 **[The client closed the blocked Lead save themselves](notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)** — `amministrazione@pienissimo.com`, **11:42:42Z**, in full: _"Dovremmo aver risolto"_. 🟢 No tutor is stopped today, 1d 23h after the report. 🔴 **Neither of Elena Spini's two questions was answered** and _"dovremmo"_ is conditional; ⚠ **no ROMI commit, deploy or permission change stands between the report and the claim**, and a client admin cannot change a validation rule, a layout or FLS without one. **OI-442 is not closed — it is unexplained**, and the cause that would separate the three agent-shaped faults of this week (**OI-448**, **OI-452**) is still unknown.
  🟢🔑 **[A correction: the ticket sends did recover on 17/12](notes/items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)** — the 17/12 sweep read the ROMI marketing DM to **14:23:22 CET** and recorded _"email arrives and WhatsApp does not"_. The channel continues five messages and ends **14:31:22 _"email+whatspp arrivano"_** → 14:34:46 _"Se il test e ok fai attivare la V 58"_ → **14:46:30 _"arrivato tutto"_**. 🟢 **Fixed in two hours fifty-six minutes**, the fastest remedy this month, silent since. ⚠ The note title still records the superseded state; kept because the id and links are cited throughout. 🔴 **Three things survive**: _"perche esce spam mo?"_ (14:31:11) never followed up, **[the missing prefixes](notes/items/OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md)** never addressed — invisible rather than fixed, still unowned — and **nothing was ever sent to the client** saying the sends work. 🔑 **[The V58 activation instruction was given at 14:34:46 with its condition met](notes/items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)** and **nothing says it was carried out** — a one-question item.
  🔴 **What the day did not produce**: no commit, no PR (the repository still at the 17/12 18:44 CET merge of PR #138), **no outbound ROMI mail to the client** the day after the first release note in eleven days, so the **anomaly report question is unanswered a third day**; `#tproj-pienissimo` **silent a seventh day** with no weekly status; no Pienissimo file touched in Drive; **0 Fathom meetings a sixty-first day**; the canvas **120 days** stale. ⚠ The twelve tutor requests and the 19-row triage sheet all wait for the **21 December call — the next working day**. 🔒 No credentials, prices, article codes or personal data entered the record. **No new item ids; next free is still 457.**

- 🔑 **2026-12-17 - ROMI told the client at last, and the day's worst news came from inside.** Nightly sweep, watermark **2026-12-16T22:00Z**, one day. 🟢 **[The production-release mail went out at 15:35:32Z](notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)** — Agente list views with the narrowing stated, Calendar events, the three CORSI contract defects, the Notes related list on **Lead, Account and Opportunity**, and _"Le successive richieste le discuteremo nella call di lunedi 21 dicembre"_. **[OI-427](notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)**, **[OI-431](notes/items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)** and **[OI-432](notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)** resolved; half of **[OI-435](notes/items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)** shipped; the standing uncertainty on **[OI-434](notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)** closed.
  🔴🔑 **[The Mexal order failure has a name and it is San Marino shaped](notes/items/OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md)** — **OI-448, new.** Both screenshots opened for the first time: `HTTP 400 6001 - errore gestionale [Codice di esenzione con Natura differente da quella prevista N4 (riga 1)]` on orders `00009377` (15/12, **Landing Page Site Guest User**) and `00009396` (17/12, WooCommerce), both `Fallito`, both still `Ordinato`. 🔑 **The client named San Marino himself** — which would make it **[OI-404](notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)**'s first live failure, **fifteen days to the obligation**, repository still at `P` and `1`.
  🔴 **[Ticket sending broke in production](notes/items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)** — **OI-449, new** — on a client _"grossa urgenza"_ at 11:50 CET. Two causes, one fixed: **[the migrated contacts have no international dialling prefix](notes/items/OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md)** (**OI-450**, _"loro su Zoho li avevano cosi e noi quello abbiamo importato"_, **unowned**), and the flow entry, which was. 🟢 **Corrected 18/12: the sends recovered the same afternoon** — the channel runs five messages past where that sweep stopped and ends **14:31:22 _"email+whatspp arrivano"_ / 14:46:30 _"arrivato tutto"_**, so OI-449 was fixed inside one working day. 🔴 But **[the definitive flow version is in draft for the client to activate](notes/items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)** (**OI-456**) and nothing says V58 was ever activated, 🔴 and **the prefix defect was never addressed** — the sends recovered around it. ⚠ The 16/12 consent burst turns out to be **253 notifications, not 100**, and the prefix is the obvious candidate cause — **stated by nobody**.
  🔴 **[Sabatino Rinaldi has resigned](notes/items/OI-455%20Sabatino%20Rinaldi%20has%20resigned%20and%20the%20client%20marketing%20side%20has%20no%20owner.md)** — **OI-455, new.** He wrote and maintains the **WooCommerce plugin pushing live orders into production**, and still owes the Zoho form links, the key-user list and the 3CX report since May. ⚠ One second-hand line, no date, no successor.
  🔴 **[Deleting a Contact fails because Agente is mandatory](notes/items/OI-452%20Deleting%20a%20Contact%20fails%20because%20Agente%20is%20mandatory%20on%20the%20Account.md)** — **OI-452, new**, 12:40:06Z. 🔑 **The third production fault in four days touching the agent concept.**
  🔑 **ROMI's build order was asked for outright and answered in four minutes**: _"per ora andiamo avanti con **Scadenziario e Nota di credito**"_ — Fase 2 **R1** (three days overdue) and **R6** (April 2027) — plus **[an edition-change flow without DocuSign](notes/items/OI-453%20An%20edition%20change%20flow%20without%20DocuSign%20is%20wanted.md)** (**OI-453**), Fase 2 **R2**. PR **#138** merged the second credit-note tranche in eighteen minutes with no review, adding **`OrderStatus.Annullato`** and **`Tranche__c.Stato__c.Stornata` labelled `Annullata`** — neither in the register. 🟢 **[A configuration guide was asked for and accepted the same evening](notes/items/OI-454%20The%20client%20wants%20a%20configuration%20guide%20for%20the%20ticket%20cycle.md)** (**OI-454**), unbudgeted.
  🔴 **[The triage sheet grew 6 rows to 19](notes/The%20New%20Requests%20tracker%20of%2016%20December.md)** and its author calls it _"una **lista brutta** che dovrei rivedere pre-call"_ with _"le priorita a parte quella della community non le so"_ — fifteen rows owned by the technical lead, none finished, two duplicate pairs, one priority, still no Fase 1 / maintenance / chargeable column. ⚠ **`SAL-12` uncited a fourteenth session** · ⚠ **Item ids OI-189-OI-193 remain reserved**; the next free id is **457**. **Register untouched — stays v1.6**, a twelfth run.
  — [trace](notes/traces/Source%20trace%202026-12-17%20nightly.md)

- 🔑 **2026-12-16 - the client asked for twelve things, ROMI fixed three others, and neither told the other.** Nightly sweep, watermark **2026-12-15T22:00Z**, one day. 🔑 **[Twelve separate client requests arrived in three and a half hours and were deferred to a 21 December call](notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)** — every one of them from tutors using the platform on real work, several written _"stando di fianco ai tutor"_, and Elena Spini held the batch internally: _"prendiamo tempo … ne parliamo lunedi"_. **[OI-435](notes/items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)** notes and tags with a Lead-to-Account transfer · **[OI-436](notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)** repeated product lines for tranches, the only rule change among them · **[OI-437](notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)** a per-user home page · **[OI-438](notes/items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)** the RID mandate, an integration gap · **[OI-439](notes/items/OI-439%20There%20is%20no%20agreed%20handling%20for%20a%20change%20of%20ragione%20sociale.md)** company-name changes, two cases already in production · **[OI-440](notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)** the referente name on the quote · **[OI-441](notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)** a new Opportunity record type, with a cheaper alternative invited · **[OI-442](notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)** 🔴 a blocked Lead save, the one that stops work today · **[OI-443](notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)** a product window that hides its own rows · **[OI-444](notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)** 🔑 the first evidence of stage-sale bundles being tested in production · **[OI-445](notes/items/OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md)** a wording change · **[OI-446](notes/items/OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)** 🔴 an order error, and the client asking outright for an anomaly report.
  🟢🔑 **[Three of the week's defects were fixed in source](notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)** — `8b425b2` adds `EditEvent` and `CreateCustomizeFilters` to the **`Agente` permission set**, closing OI-427 and **[OI-432](notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)** with exactly the permission OI-432 had named as a hypothesis, scope narrowed to private list views only; and `2b83aff` corrects all three **[OI-431](notes/items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)** contract defects, the missing signature proving to be a missing **`/sig1/` DocuSign anchor**. 🔴 **And nobody told the client any of it** — no Pienissimo mail was sent all day.
  🟢 **[The technical lead returned a day early](notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md)** — _"io sono operativo"_, 15:20:28 CET — read the client's mail and merged both PRs. **Resolved.** 🔑 All three permission refusals of the week were raised while nobody was on the work and two were fixed within hours of someone being on it again.
  🟢 **[PR #136 merged after five days](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)** — and `3ba0ee0` withdrew tutor read access to the credit-note objects and the reverse-payment flags, so 🔑 **credit notes are deliberately not tutor-facing**.
  🔴🔑 **[LeadConversionTrigger failed twice in production](notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)** — `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` on the converted Opportunity at 10:57:21Z and 15:49:02Z, unhandled, into one unread inbox.
  🔴 **[The consent flow sent roughly a hundred notifications in five minutes](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)** from 16:20:11Z, one reporting `Errori: 29` — 🔑 a **bulk operation, not form traffic**, and no source says what ran. 🟢🔑 Two independent eight-hour samples **confirm the US Pacific display timezone**; apply it, do not re-derive it.
  🔴 **[San Marino went backwards](notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)** — `931528f` rewrote the test to read `Residenza_Fiscale__mdt` instead of asserting `P` and `1`, **without back-porting the production values**, so nothing in source now states what San Marino must send. **Sixteen days to the obligation.**
  — [trace](notes/traces/Source%20trace%202026-12-16%20nightly.md)

- 🔑 **2026-12-15 - the first ordinary day of a live platform: the client reports, ROMI answers two of three, and the one that needs the org waits.** Nightly sweep, watermark **2026-12-14T22:00Z**, one day. 🟢 **The go-live calendar refusal is diagnosed**: Elena Spini to Fabrizio Paganelli at 09:02:10Z, _"si e un problema del **profilo Agente**, quindi **comune per tutti**"_ - so it is every tutor, not one user, and it confirms the profile-level create permission read off the screenshot the day before; 🔴 **not fixed, no date, no named owner** -> [OI-427](notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md). 🔴 **A second refusal on the same population arrived at 11:35:58Z and was never answered**: the tutors see every customer - _"questo non sarebbe un problema"_, the client's first written acceptance of the sharing model - but _"i filtri sono bloccati"_, so the workaround for that design is unavailable; ⚠ plausibly the same profile, unverified -> [OI-432](notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md). 🔴 **A real signed-contract test produced three defects on three pages of the CORSI contract** - no date on pages 4 and 8, a missing signature on page 8, bank coordinates owed under the payment method on page 9 - reported at 13:14:45Z with the signed test PDF attached, **all three accepted by ROMI in ninety minutes with no date and no owner**, and the PPLUS corrections promised _"in giornata"_ never arrived; 🔒 the bank identifiers the client supplied are **not** in this repository -> [OI-431](notes/items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md). 🔑 **The quote state machine was questioned and answered from the BBP** - validity five days counted from the **Opportunity** entering _In Trattativa_, automatic transition to _In Attesa di Accettazione_ on expiry (so that state means _expired_, not _awaiting the customer_), the deadline deliberately left to the tutor, and an automatic task two days after sending with a reminder mail to the customer; 🔴 **none of it is verifiable** - there is no `force-app/main/default/flows` directory at all, `In Attesa di Accettazione` appears nowhere in source, and the register still carries no Quote state machine -> [OI-433](notes/items/OI-433%20The%20quote%20validity%20state%20machine%20was%20restated%20to%20the%20client%20from%20the%20BBP.md). 🔴 **The consent flow failed a third day**, 10:24Z, one submission this time, the failing contact point again a bare ten-digit Italian mobile - 🔑 **so it is not a migration artefact; the public form is losing real consents in ordinary use** - and all thirteen notifications across 11, 14 and 15 December are **still unread** in the one inbox, the second recipient owed four days -> [OI-423](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md). 🟡 **The technical lead states a return**, _"da domani sera sono operativo"_, the evening of 16 December; 🔒 the reason stays out of this record -> [OI-428](notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md). 🔴 **Fourth day with no commit from anyone and PR #136 four days unreviewed**, against the credit note the project manager named on 14/12 as one of the two things that close Fase 1 -> [OI-425](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md). **OI-431 to OI-433 opened, next free is 434.**

- 🔑 **2026-12-14 - go-live day: the client started using it, withdrew a requirement, and three things broke.** Nightly sweep, watermark **2026-12-11T22:00Z**, **three days** - no run on 12/12 or 13/12. 🟢 **Pienissimo have actually started using Salesforce**, said out loud for the first time in this record: Rebecca Marmo at the 11:00 session, _"la domanda e pericolosa, non ti rispondo neanche si per scaramanzia, pero si, hanno iniziato a utilizzarlo"_, with Elena Spini answering _"Mi devo aspettare un'altra PEC?"_ - which resolves [OI-417](notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md) and answers the question [OI-387](notes/items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md) has carried since 30 November; ⚠ second-hand, from marketing reporting on the commercial office, and **the client's written acknowledgement of the go-live was never given for any date**. 🟢 **The client also withdrew its own new requirement**: the meeting booked to settle the differentiated ticket sends ran at 11:01 without the developer, Elena Spini argued the timing rather than the merit - _"c'e veramente cosi tanta urgenza a neanche un mese da questo invio?"_ - and Rebecca Marmo agreed, _"facciamo un invio unico. Amen. E poi dopo sistemeremo la cosa"_, deferring the parallel funnel to "the next events" with a further send already planned for early February; ROMI conceded a [skipped-edition boolean on the ticket](notes/items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md) - four candidate names and none chosen, when it is raised deferred, a second skip unrepresentable because a boolean cannot carry a count - and [start and end event dates in the ticket mail](notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md), where ROMI changes the first template and the client propagates it to the other ten, ⚠ against four 2027 editions that have no dates at all. 🔴 **And the first day broke three times**: at 09:12:12 CET [the technical lead became unavailable](notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md), unplanned and with no stated return, on the Monday that was supposed to be the handover - the reason is personal and is not in this record, the availability is; between 15:43 and 15:52Z Prod sent **eleven** consent-flow notifications; and at 16:01:21Z Fabrizio Paganelli reported [a named client user refused permission to create a calendar event](notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md), copying four mailboxes this project had never seen - the first evidence of who is actually in the org, against a project that went live with no user list. 🔑 **[The consent failure is now diagnosed](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**: every notification carries a `consent_import_errors.csv` - including the 11/12 one, which the previous sweep did not open - and the failing contact point is a **telephone number**, not an email: on 11/12 an international-prefixed number with too many digits to be real, on 14/12 an ordinary Italian mobile in national format with no prefix, so the consent action is refusing malformed phones, most likely because nothing normalises the number before it is called (⚠ inferred from the value shapes, not verified in the org); the ten 14/12 reports carry **the same value**, so it is one submission retried ten times in nine minutes, not ten people. 🔴 **Nothing was answered** - every notification and the client's mail were still unread hours later, because the one recipient is away. 🔑 **Elena Spini also stated what closes Fase 1** - _"il nostro obiettivo adesso e lavorare su scadenziario e nota di credito. Questi, detti da Daniela, sono i punti che mancavano per chiudere la fase uno"_ - naming the infopoint/check-in theme, multiedizione/multiingresso and the differentiated-send funnel as Fase 2, while the Fase 2 deck was being revised the same afternoon. 🔴 Also on the record: the marketing user can edit asset status, edition **and** campaign because it holds admin, and the cost was finally stated - _"se tu mi modifichi un record esistente perdi lo storico"_, with no ticket generated; the WhatsApp ticket templates are **eleven**, not one, and neither ROMI person on the call knew whether Meta had approved any; and [the DocuSign-bypass omaggio round](notes/risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md) runs **this week**, about five client people creating ten manual orders each with an internal contact substituted as the quote's signatory, with nothing recording which orders were made that way. 🔴 **No git or GitHub activity in three days** - PR #136, which holds half of what closes Fase 1, has been open and unreviewed since 11/12. 🔴 Register untouched at **v1.6**, a ninth run, now twenty-three items in front of it.

- 🔑 **2026-12-11 - the migration closed, go-live was declared, and the demo produced three things it was not booked for.** Nightly sweep, watermark **2026-12-10T22:00Z**, one day. 🟢 **Elena Spini told the client in writing that the whole migration is concluded and the tutors start Monday 14 December** — the first unconditional go-live statement here, no fallback → [OI-417](notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md). It rests on verified production work: the 177 orders' invoices and due dates linked by re-reading Mexal from **1 October**, because 🔑 **the nightly sync never revisits an invoice it has already imported** — which had also stranded **99** November orders → [OI-407](notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md), [the sync note](notes/The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md); **18,582** past-edition tickets closed to `Utilizzato` with 9,076 invitations `Completed` → [OI-390](notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md); the Lead automation and the marketing metadata in Prod; PR #134 merged and the credit-note objects built in PR #136 → [OI-425](notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md). 🟢 The client answered every open question on the load and ruled the four 2024 orders out; 🟡 and chose to leave the 2027 editions dateless — _"le date invio biglietto sono tutte da aggiornare"_ → [OI-411](notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md). 🟢 **The form demo ran 01:07:17 with six Pienissimo attendees** and demonstrated the Account path with written acceptance criteria at last → [OI-414](notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md), [the meeting](notes/meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md). 🔴 **And then: ROMI told the client to hide `Azienda` and `Partita IVA` and send a dynamic fake VAT, citing an Apex guard its own release had removed twenty-five minutes earlier — which defeats the only Account match key** → [OI-419](notes/items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md); 🔴 **the client's own `Diretta` form test created no record at all**, and cannot be diagnosed because a refused submission leaves no trace anywhere → [OI-421](notes/items/OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md), [OI-420](notes/items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md); 🔴 **marketing disclosed they had been hand-editing a paid Academy ticket's edition in production with the admin user** → [OI-424](notes/items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md). 🔑 **Ninety minutes after go-live was announced, Rebecca Marmo asked in writing for a parallel dispatch funnel** with its own email and WhatsApp copy and an `EDIZIONE SALTATA` tag; the 14 December call exists to decide whether it is an extra → [OI-418](notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md). 🔴 A production consent flow errored at **20:27Z**, after everyone had gone → [OI-423](notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md). 🔴 **The referenti file is still missing on a second day and the tutors go live without it** → [OI-416](notes/items/OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md). 🔴 The `Categoria` picklists are short and two values the forms offer exist in neither org → [OI-422](notes/items/OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md). 🟢 WhatsApp is unblocked with a template at Meta → [OI-426](notes/items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md). 🟢 The two new client attendees are **[Christian Catalini](notes/people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md)** and **[Roberto Cevoli](notes/people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md)**. 🔴 **Aurel Mrruku is in on Monday only.** OI-417 to OI-426 opened, **next free is 427**.

- 🔑 **2026-12-11 - the form-entry Lead automation is live in production.** PR #135 went to Prod at 14:49Z: **[the open-Lead Apex guard that blocked the public forms is removed](notes/items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)**, for every Lead. A web Lead whose VAT matches an Azienda with an agent converts on insert, taking the Account's owner and agent. 🔴 **[The Contact rule is still email + phone, and it has not been tried on a real submission](notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)**.

- 🔑 **2026-12-10 - the data finally went in, and the public forms turned out to be blocked by our own Apex.** Nightly sweep, watermark **2026-12-09T22:00Z**, **one day**. 🟢🔑 **[The 10 December export arrived and was loaded into production the same day](notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)** — **48 new companies, 10 updated, 177 orders** with their lines, tranches and tickets, keyed on the Mexal customer code, **nothing sent to Mexal and no mail to customers**, the November rules reapplied (payment code 4 → 12 on 29 orders, tranche date 01/01/2021 left on 75). 🟢 **Four inbound client mails before 09:00 and five questions answered in writing at 16:29:00Z end nineteen days of client silence**, and the 10/12 leg of the client's own 10-11-14 December plan was met. 🔴 The first order file was rejected with numbers — **188 rows with no tranche date** and the order amount written into the tranche-date column — and `rev_01` came back in 25 minutes. 🔑 **The rest happens by itself at 05:00**: the nightly Mexal sync links the invoices, paid orders go to `Incassato` and their tickets to `Disponibile`; ⚠ the analysis of which loaded orders are already paid is **owed and unassigned**, and switching the dispatch flows off was raised and left undecided.
  🔴🔑 **[The public form failure is ROMI's own Apex, not a Salesforce duplicate rule](notes/items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)** — a fourth public form failed at 14:51:57Z with `FIELD_CUSTOM_VALIDATION_EXCEPTION: Esiste gia un Lead aperto con la stessa Partita IVA oppure con la stessa email e lo stesso telefono`, and **that string is in this repository**, in `LeadConversionTriggerHandler`, raised by `addError` on open unconverted Leads matching on VAT or on email **and** phone. 🔴 So it is **Lead-versus-Lead**, _"la validation rule e standard, non abbiamo creato noi nada"_ is wrong, and **lowering the standard duplicate rules does not clear it** (OI-412, new; corrects OI-399).
  🔑 **[The form-to-Lead design was settled, seventy-nine days after it was first asked](notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)** — Sabatino Rinaldi escalated that his marketing team _"non hanno idea"_ how a form becomes a Lead and _"lo vuole vedere ora"_; 🔴 **neither ROMI participant could say either** (_"non lo sapevamo neanche noi"_) and the work was Rexhina Hysi's, who was not on the call. 🔑 Elena Spini then read the commitment out of the Blueprint §6.1.1 after Aurel Mrruku said _"Non ce l'hai per scritto"_. Agreed: let every Lead in, a trigger matches Account-by-VAT plus Contact-by-email and converts to **Opportunity only**, record type `Standard`, owner and agent from the Account — answering [OI-163](notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md) and reversing [OI-100](notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md). ⚠ **Checked against source**: the Contact match needs account **+ email + phone**, so a form without a phone creates a second Contact. 🔴 **To be built and tested directly in production on 11 December** for a **16:00 CET** client demo, with two client attendees new to this record.
  🔴 **[Two production controls were switched off to make the load possible](notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)** — the Account, Lead and Contact creation flows, and the standard duplicate rules _"abbassate"_ — **with nobody owning either restoration**, four days before go-live and five before the technical lead's leave. 🔴 This is the realised form of the risk [OI-307](notes/items/OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md) has carried since 30 October, and the public forms are live while the flows are off (OI-413, new).
  🔴 **[Six customers now exist twice in production, deliberately](notes/items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md)** — the client re-minted Mexal codes for VAT numbers Salesforce already held, the old records hold the invoices, the scadenziario and the orders, and the ruling is _"No lo storico non va spostato"_. 🔴 Which code is valid was asked and **not** answered (OI-408, new). 🟢 **[The twenty production test companies may be deleted](notes/items/OI-409%20The%20client%20authorised%20deleting%20the%20twenty%20production%20test%20companies.md)** — the first written cleanup authorisation this project has had, not yet executed (OI-409, new). 🟢 **[457 VAT-less companies are out of the import](notes/items/OI-410%20The%20457%20companies%20without%20a%20VAT%20number%20will%20not%20be%20imported.md)** by the client's own decision (OI-410, new, resolved).
  🔴 **[Two of the four registries did not land](notes/items/OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md)** — `Anagrafica REFERENTI` says _"vi giro i referenti"_ and **carries no attachment**, the locali list arrived and nothing was done with it, and the article registry was declared in sync **from memory**. 🔴 **177 orders with their tickets are loaded ahead of their referenti**, and the freeze is 11 December (OI-416, new).
  🟢 **[The scadenziario reverse flow is built at last, and unmerged](notes/items/OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md)** — **PR #134**, the first human commits since 7 December, carries a reversal flag on the order line, a roll-up suspension flag on the Order under a `FOR UPDATE` lock, a custom notification and **tickets moved backwards across the whole tranche** — 🔑 the first code in this project that reverses a ticket, which [OI-331](notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md) records as impossible. 🟢 It also carries **`Nome_Form_Origine__c`**, Text(255), populated through a hidden form field — closing the API-name question in OI-401 — and the marketing record-type layout. 🔴 One unreviewed PR, two unrelated changes, no requirement id (OI-415, new).
  🟢 **[The ticket send will not fire tonight](notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)** — the dispatch condition is on the record at last (`Data invio biglietto` earlier than `Inizio evento`) and Academy 2027 carries 31/12/2027. 🔴 **The safety is accidental**: the client is expected to move that date, and three further 2027 editions have no dates at all (OI-411, new). 🔴 **The register is untouched at v1.6 a seventh run**, now **eighteen** unregistered items. 🔴 **The San Marino back-port of OI-404 was not made and is still owed.**
  — [trace](notes/traces/Source%20trace%202026-12-10%20nightly.md)

- 🔑 **2026-12-09 - a statutory change went into production off-book, and the complimentary ticket turned out to have no path through the system.** Nightly sweep, watermark **2026-12-07T22:00Z**, **two days** (8/12 was the Immacolata holiday and produced nothing). 🔑 **[The 9 December client call](notes/meetings/2026-12-09%20Temi%20aperti%20biglietti.md)** — `[ROMI-PIENISSIMO] - Temi aperti biglietti`, 11:01 CET, **70 minutes**, **Elena Spini, Aurel Mrruku, Fabrizio Paganelli and Rebecca Marmo** — is the richest window since the PEC and **the first Pienissimo session since 2/12 to leave any text artefact at all**: Gemini notes _and_ a full transcript, [preserved](meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md) and drilled. 🔴🔑 **[San Marino e-invoicing becomes mandatory on 1 January 2027, the client brought it, and it was configured live in production](notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)** — `Sezionale_IVA__c` 1→5 and `Fatturazione_Elettronica__c` P→S on the `Residenza_Fiscale` row, after _"non si può fare il deploy in ogni caso"_ → _"allora la facciamo direttamente in produzione"_. 🔴 **At `52f9b95` the repository still holds `P` and `1`**, so unlike the Flow gap this is a file that _is_ in source and is now wrong — **the first known source-vs-production divergence on a statutory field**, and the next deploy reverts it (OI-404, new). 🟢🔑 **The ~50 Academy case is decided and its number is finally derived** — one edition, the **Academy 2026**, and the client's own ruling is complimentary tickets for 2027, which drops the credit-note dependency and sits outside the 10-11/12 load ([OI-400](notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)). 🔴 **And then the mechanism failed under test**: _"obiettivamente non si crea sto cavolo di ordine"_ — DocuSign is the only entry point and a zero invoice is impossible — so the client got a **seven-step manual procedure** whose step 5 has their administration forcing order lines to `pagato` by hand ([OI-405](notes/items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md), new), 🔴 plus a stopgap telling them to **swap the main referente** on live records with _"il rischio è lasciare il database sporco"_ stated and no control ([OI-406](notes/items/OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md), new). 🔑 **ROMI's scope position is in writing at last** — _"altrimenti questo progetto non finisce mai"_, _"prima voglio un documento"_ — and the Fase 1 boundary held. 🟢 **Go-live came from the client's own mouth**: _"se riusciamo lunedì 14 siamo live, sennò martedì 15"_, with an **11/12 check-in**; 🔴 Aurel Mrruku stated his **15-18 absence on the call** and the group accepted cover to the 14th ([OI-392](notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)). 🟢 **[OI-394 is resolved](notes/items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)** — restored 14:22 CET by **Aurel Mrruku**, seven days late and not by Anita Aga, who never acknowledged it in five sweeps; six minutes once someone asked by name. 🔴 **The marketing record type and field are claimed built in UAT and "portato sul branch" and there are zero commits on any branch** since `52f9b95` ([OI-395](notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md), [OI-401](notes/items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)), and _visibile solo da app Marketing_ is **not implementable as stated**. 🔴 **A third public form was published as a copy** eight minutes before the dedup root-cause question was asked for the first time and deferred ([OI-398](notes/items/OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md), [OI-399](notes/items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)). 🔑 **Past-edition tickets carry no participants** and that history stays in the old system on a paid master licence the client will keep — which closes a migration question, while 🔴 the `Utilizzato` mass update it depends on went into the list **unassigned** and its failure mode is now named: on 1 January the send reaches everyone who ever bought an Academy ticket ([OI-390](notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)). 🔴 **Six of fourteen actions have no owner and they are all the engineering ones**; 🔴 **no inbound client mail a nineteenth day**, with the 10/12 export chased **by telephone**; 🔴 the register stays **v1.6** a sixth run, now **eleven** unregistered items in front of a committed go-live. ⚠ **Gemini dates the whole call in January**; the transcript names no month and the days match December — the transcript governs.
  — [trace](notes/traces/Source%20trace%202026-12-09%20nightly.md)

- 🔑 **2026-12-07 - the lifecycle ran end to end in production and passed, and the record that said it never had is superseded.** Nightly sweep, watermark **2026-12-04T22:00Z**, **three days**. 🔑 **[Fabrizio Mastracci's recap mail](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)** to six Pienissimo recipients, **7/12 17:18:05Z**, documents three sessions nobody could find for four days: the **3/12 _Flusso Finale MKT_** ran opportunity → DocuSign-signed quote → order → invoice payment → asset `Ordinato`→`Disponibile` → event registration mail **in production, _"con esito positivo"_** — the exact chain [the lifecycle risk](notes/risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md) has tracked since 3 August, and the thing Fabrizio Mastracci said on 2/12 had never been watched; severity drops to **medium**, not closed, because 🔴 **the one recording that would prove it 404s for this account** while both _training_ recordings are shared, and **no transcript or Gemini notes exist for any of the three**. 🟢 **The marketing training was delivered** in two modules (3/12 segments and newsletters, 4/12 forms and landing pages) plus a Q&A, with `ROMI_Guida-Marketing-Cloud-Next_2026-12.pdf` attached — the first training artefact this record has ever had — so **OI-378 is resolved** and the 04/12 “no trace” reading was a pipeline artefact, not a project failure. 🔴 **But the run left production records nobody owns** three days before a full data load (OI-403, new). 🔑 **The 3/12 migration meeting is named**: _"piano deciso il 3/12 con Fabrizio P. ed Elisa"_ — so the _"bocciato"_ was ROMI's plan being replaced with the client's own two people, answering five runs of asking; 🟢 the full export is a client capability limit (_"il delta non riescono a farlo"_), not a preference; 🟢 **the 15/12 fallback has a cover at last** — _"se slitta si va al 15 e Aurel non c'è … ci sarei io"_ — ⚠ which is presence cover, not capability cover, since the import is Aurel Mrruku's named task (OI-392). 🔴 **The ticket flow sender was changed in production** from the client's resigned commercial lead to _Pienissimo Eventi_ — right in substance, and **`force-app/` holds no Flow metadata at all**, so there is no diff, reviewer or rollback (OI-402, new). 🟢 **`Nome Form Origine` is now a written client commitment** with a purpose and a mechanism, 🔴 still unbuilt and owned by Aurel Mrruku with no date (OI-401); 🟢 **PR #133 merged** 7/12 11:09:07Z as `0376c61`, 🔴 **with zero reviews**, and 🔴 two constraints on the record type (_no required fields, visible only from the Marketing app_) arrived **after** the merge (OI-395). 🟡 WhatsApp is restated as a pending **Meta Business Manager verification** with **Matteo Distaso** sourcing a new number — which undercuts the reason the marketing admin grant was given (OI-382, OI-397). 🟡 The Academy send _"può partire da Salesforce se ci confermano quanto fatto finora"_, a condition nobody has defined (OI-391). 🟡 The remaining estimate rose **15 → 20 days** (OI-388). 🔴 **No inbound client mail a seventeenth day** — neither the 4/12 migration plan nor the 7/12 recap has an answer, so every go-live date is still ROMI's assertion; 🔴 OI-394 unconfirmed a **fifth** day with only 9 December left before the load; 🔴 register still **v1.6**, a **fifth** run, now eight unregistered items in front of a client-committed go-live. OI-402 and OI-403 opened, next free is **404**.
  — [trace](notes/traces/Source%20trace%202026-12-07%20nightly.md)

- 🔑 **2026-12-04 - the project has a go-live date again, and it is in writing: Monday 14 December.** Nightly sweep, watermark **2026-12-02T22:00Z**, **two days** — and ⚠ **the 3 December run's work was lost**: it committed `b6158f5` locally, the push to `DevMain` was blocked, and the container was reclaimed, so nothing of it reached the repository and this run re-swept 3 December from the sources (its `OI-397`/`OI-398` allocations are honoured). 🔑 **ROMI's 8-11 December migration proposal was rejected seventeen hours after it was agreed** — Elena Spini, DM 3/12 09:46:35 CET, _"bocciato, il nostro piano di migrazione"_; ⚠ who rejected it and where is not stated, and **no invitation, recording or notes exist for Fabrizio Paganelli's 3/12 migration meeting**. 🟢 The reason dissolves the public-holiday clash — _"hanno bisogno del 9 per chiudere"_. 🔑 **The replacement went to the client by mail on 4/12 09:02:41Z**: exports **10/12** by 11:00 (12:00 at the latest, accounts first and orders last), import and fixes **11/12** with an afternoon verdict on whether the tutors can start Monday, **14/12 _"obiettivo go-live, tutti operativi su Salesforce"_**, piano B **15/12**, invoicing frozen 10-11/12, and a **full** export rather than a delta — the first migration plan the client has ever been given in writing, and the **new start date OI-387 has wanted for five days** (OI-392, OI-387). 🔴 **The fallback is void and both of them said so first**: _"il 15 non ci sono"_ / _"fino il 18"_ → _"dioooo è vero"_ → _"alle brutte sistemiamo il 14/12, che ci sei"_, and 15/12 went to the client anyway with no mitigation; the only slack offered was withdrawn (_"posso lavorare anche nel weekend … ma non dirlo per adesso"_ → _"nono mai sia !!"_). 🟢 **OI-390 became a written commitment** — _"dopo la migrazione faremo un aggiornamento massivo per portarli a 'Utilizzato'"_, owned by ROMI and first on the 9/12 agenda — ⚠ **which corrects the 2 December entry**: the migration is what creates the `Disponibile` assets, so _"dopo"_ is the right order and the earlier "must run before the load" was a mistaken inference. 🔑 **A new scenario worth ~50 tickets** — customers who paid but skipped an edition, _"tra le ipotesi c'è il biglietto omaggio"_, with a dedicated client meeting **booked and invited for 9/12 11:00-12:00** (OI-400). 🟢 **Mid-January is now client-facing text** (OI-388, OI-389) and 🟢 **OI-395 was answered by the client and built** — Aurel Mrruku refused to decide it (_"non tocca noi a decidere"_), the client confirmed record type **`Marketing`** on 3/12, and **PR #133 / `ece9a3e`** added it on 4/12, the first human commit since 27 November, 🔴 still unreviewed and undeployed. 🔴 **The client's marketing team had no Salesforce user at all and was given admin** over Aurel Mrruku's written objection (_"admin ha i superpoteri ed è rischioso"_), with his two questions unanswered (OI-397, OI-356, OI-363). 🔴 **A public marketing stack was published to production** — brand, two forms, two landing pages, favicon, 3-4/12, nothing requested it, and the org is now established as `Pienissimo srl` from the flow errors (OI-398, OI-340) — 🔴 **and both of its lead flows are active and failing on `DUPLICATES_DETECTED`**, the training signup path among them (OI-399). 🔴 **The 3/12 demo and both training sessions left no trace of any kind** — no invitation (fifth day), no recording, no notes, no Drive artefact, 0 messages in the channel — while the same pipeline worked for four other projects on the same days, so the first end-to-end lifecycle run may have happened unobserved four working days before adoption (OI-378, the lifecycle risk). 🔴 **OI-394 is still unconfirmed two days late** against a load that resolves editions by product and date. ⚠ A Life365 internal review was moved onto **14/12 17:00-18:00**, go-live day. 🔴 Register still **v1.6**, a fourth run, now with **six unregistered items in front of a client-committed go-live**; OI-399 to OI-401 opened, next free is **402**.
  — [trace](notes/traces/Source%20trace%202026-12-04%20nightly.md)

- 🔑 **2026-12-02 - the rehearsal failed usefully, and January is confirmed by the client side.** Nightly sweep, watermark **2026-12-01T22:00Z**, **one day**. 🔑 **[The 2 December internal pre-flow call](notes/meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md)** (12:15-13:00 CET, 56m36s, Elena Spini + Aurel Mrruku + Fabrizio Mastracci, drilled from the Google Meet transcript) 🟢 **carries the first client-side acceptance of a date since the PEC**: Angelo Pastorelli, after speaking with Daniela Morgese, agreed _"metà gennaio"_ for the agreed work — ⚠ second-hand through Elena Spini, and it **loosens** the 30/11 _"entro il 10 di gennaio"_ ([OI-388](notes/items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md), [OI-389](notes/items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)). 🔑 **The migration finally has a window**: data ready **8 Dec**, client freeze **9-10**, live **from the 11th** — written to the ROMI DM at 16:13 and agreed by Aurel Mrruku at 16:17, and **Fabrizio Paganelli himself asked for a 3 December meeting about it**, so Elena Spini goes alone to put it ([OI-392](notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)). ⚠ 8 December is a public holiday on both sides and it is the day the data is due. 🟢 **[OI-390](notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) answered after three days** — the remedy was always a script setting past-edition assets to `Utilizzato`, due **after the event**, never run because _"hanno deciso di bloccare tutto"_; ⚠ recalled from memory by both participants, with no script, no count and no date. 🔴 **The test edition cost 40 minutes and left production half-changed**: the edition mapping refuses a product already on an active edition in the same dates ([OI-393](notes/items/OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md), new) and a live product was unmapped and **still has to be restored**, assigned to Anita Aga for 3/12 ([OI-394](notes/items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md), new). 🔑 Elena Spini drew the adoption conclusion herself, mid-failure — _"**come potevo fare sta roba da sola?**"_ — the first evidence of _why_ in [OI-387](notes/items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md), and the client has asked ROMI to build the campaign, the edition and the mapping for them. 🔴 **The 3/12 and 4/12 training invitations are still unsent, a third day**, while the sessions themselves were planned in detail: 3/12 **10:30-11:30** is a live end-to-end marketing flow **in production**, Elena Spini leaves before the training, Aurel Mrruku is unavailable throughout, and the record type Fabrizio Mastracci must use was never settled ([OI-395](notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md), new). 🔴 _"stiamo … a far vedere un giro completo che sappiamo che funziona, ma non l'abbiamo mai visto"_ → [the lifecycle risk](notes/risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md). 🔴 Production layouts are shared between the two apps and are edited unannounced ([OI-396](notes/items/OI-396%20Marketing%20layout%20changes%20in%20production%20propagate%20to%20the%20Sales%20app.md), new) — ⚠ this does **not** answer the 13 November question. 🟡 **Anita Aga is working both projects at once** ([OI-384](notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)), and 🔴 **development still has not started** — Aurel Mrruku asked twice on the call and was deferred twice; he is **on leave 15-18 December**. 🔴 Still **0 commits, 0 PRs, 0 channel messages and no inbound client mail — a twelfth day**; the register stays **v1.6**, a third consecutive run.
  — [trace](notes/traces/Source%20trace%202026-12-02%20nightly.md)

- 🔴 **2026-12-01 - the fifteen days started and left no trace.** Nightly sweep, watermark **2026-11-30T22:00Z**, **one day**. 🔴 **Day one of the 15 working days agreed on 30 November** (_"entro il 10 di gennaio"_, work starting _"1-2 dicembre"_) produced **0 commits on any branch, 0 pull requests, 0 Pienissimo files touched in Drive, 0 messages in `#tproj-pienissimo`** and **no inbound client mail - an eleventh day** -> [OI-387](notes/items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md). ⚠ That is the absence of a record, not proof that nothing was done. 🔑 **The one finding**: Elena Spini cancelled the recurring ROMI-internal `[PIENISSIMO] - Follow-up Interno` slot of 1/12 17:00 CET at **10:13:03Z** - _"Ci allineiamo al meeting di domani mattina"_ - most probably the 2/12 12:00 `Interna Pre-Flusso MKT` session (⚠ inferred from the identical guest list; 12:00 is not morning) -> [OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md). 🔴 **The 3/12 and 4/12 training invitations Elena Spini undertook to send are still unsent, a second day**, with the sessions two and three days away. 🔴 **No reply to the 30/11 recap mail**, which asked the client for corrections and for the migration windows -> [OI-392](notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md); **no new start date**, a fourth day. 🔴 **[OI-390](notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) unanswered a second day** - the production Disponibile defect still has no cause and no count, and the re-migration that reproduces it waits only on a client window. ⚠ **Fathom nothing a fiftieth run** · the canvas **unchanged since 20.08.2026, 103 days** · the Fase 2 deck **untouched since 26/11**, so [OI-386](notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)'s contradiction stands a fifth day · **no human has ever replied to a nightly report**. **No new item ids; next free is still 393. Register still v1.6.**
  — [trace](notes/traces/Source%20trace%202026-12-01%20nightly.md)

- 🔑 **2026-11-30 - the call happened, both scenarios are settled, and the client said adoption can start.** Nightly sweep, watermark **2026-11-27T22:00Z**, **three days** (Fri evening → Mon). 🔑 **Two meetings drilled from full transcripts**: [the client call](notes/meetings/2026-11-30%20Next%20step%20-%20scadenziario%20e%20note%20di%20credito.md) (30/11 10:00 CET, 01:29:18, 103 KB) and [the internal follow-up](notes/meetings/2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md) (11:31 CET, 00:27:57). 🟢🔑 **The single most consequential sentence in weeks**: asked by Angelo Pastorelli whether the two residual items block using the platform, **Daniela Morgese** answered _"assolutamente si ... dobbiamo cominciare a usare lo strumento"_ — so [OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md) and [OI-386](notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md) stop being a gate. 🟢 **Both scenarios specified and confirmed to the client in writing** at 17:03:12Z → [OI-388](notes/items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md) (trigger on invoice state, asset→line→order, task + notification to the opportunity's commercial, "in sospeso" value on the order's Mexal status; **opportunity does NOT roll back** → [decision](notes/decisions/Decision%20-%20the%20opportunity%20does%20not%20roll%20back%20when%20a%20payment%20reverses.md)) and [OI-389](notes/items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md) (manual on both systems, order-**line** selection, tickets→Annullato, warehouse realignment, pop-up; **the new sale comes before the credit note**, at the client's insistence). 🔴 **Two designs ruled OUT of scope by the client**: the already-sent-ticket case (_"non succede proprio"_) and check-in verifying asset state (_"oggi e fuori perimetro"_). 🔑 **An estimate at last**: **15 working days**, _"entro il 10 di gennaio"_; Elena Spini asked for before Christmas and was refused (_"ho altri quattro progetti"_). 🔴 **Still no new start date** — Angelo Pastorelli asked for one and the call ended without it ([OI-387](notes/items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)). 🔑 **The "new import" is a repeat of the ORDER migration** — ticket _creation_, not migration; participants and check-ins **cannot** come across, told to the client in writing, and Fabrizio Paganelli had assumed the opposite → [OI-392](notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md), [OI-361](notes/items/OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md). **It waits on windows the client promised and has not sent**, and adoption now runs through it. 🆕🔴 **A production defect**: migrated assets for past editions sit _"erroneamente in DISPONIBILE"_, found by Elena Spini at 16:46 CET and unanswered → [OI-390](notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) — and the next migration will create more. 🆕🔴 **The January Academy (19-21, dates stated two ways) has no decision** whether its tickets go out from Salesforce or Zoho, and Zoho dispatch means Zoho check-in → [OI-391](notes/items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md). 🔴🔑 **The resourcing collision is explicit**: Aurel Mrruku assigned **Anita Aga** _"la maggior parte del lavoro"_ on the morning before she starts on another project ([OI-384](notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)) — his own escalation path is _"parlate con gli altri PM, con Alessandro e con Davide Losco"_. 🟡 **Training moved again**: 1/12 cancelled because Fabrizio Paganelli refused to leave Rebecca Marmo alone on the tickets; **3/12 two calls back to back, 4/12 10:30**, invitations not yet sent ([OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)). 🟢 **Rebecca Marmo attended her first call** and her surname is attested — a standing unknown closed. 🟢 ROMI may create a **test edition and bundle in production** (_"Createla voi"_). 🔴 **The tranche report missed month end.** Register stays **v1.6** — both agreed scenarios have **no requirement id**. — [trace](notes/traces/Source%20trace%202026-11-30%20nightly.md)

- 🔑 **2026-11-27 - the client never started using the platform, and the perimeter reversed itself in a day.** Nightly sweep, watermark 2026-11-26T22:00Z, **one day**. 🔴 **[Pienissimo is not using Salesforce](notes/items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)** - ROMI's first weekly status since the PEC states it plainly: _"Pienissimo non la usa ancora"_, the client has gone on working in **Zoho**, and **Fabrizio Paganelli asked on 25/11 for a new data import and a new start date**. That is the antecedent "la nuova migrazione" lacked ([OI-385](notes/items/OI-385%20A%20scope%20perimeter%20call%20and%20a%20new%20migration%20are%20planned%20for%2030%20November.md)) - 🔴 though the request itself is in no reachable source. 🔑 **The perimeter question is answered internally, against yesterday's document**: _"Per noi mancano solo scadenziario e note di credito"_ - the two items the `CRONOPROGRAMMA` slide of 26/11 omitted ([OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md), [OI-386](notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)); ⚠ **the deck was not corrected**, so the only written perimeter still leaves them out. 🔴 **The project has no forecast**: close date and days-to-finish both _"da definire dopo la call del 30/11"_. 🔑 **[Anita Aga's move has a date](notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)** - Clockify enabled on the receiving project, Aurel Mrruku's _"poi dal 1 inizia lei"_ - so **from 1 December the project has neither its technical lead nor its only builder**, on the day the marketing check runs in production. 🟢 The 24 and 26/11 training sessions are explained at last - _"saltate per Pienissimo Live"_ - and rescheduled to **3 and 4/12** ([OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)). 🔴 **Zero client mail a seventh day**, the calendar still unacknowledged, the **PEC still absent** from the mailbox; Fathom 0 for a 46th run, 0 commits, 0 open PRs, canvas unchanged **99 days**. — [trace](notes/traces/Source%20trace%202026-11-27%20nightly.md)

- 🔑 **2026-11-26 - the perimeter is already written, and it leaves out the two things the client asked for.** Nightly sweep, watermark **2026-11-25T22:00Z**, **one day**. 🔑🔴 **[OI-386](notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)**: Elena Spini edited `Pienissimo_Offerta_Fase_2_V_4.1.pptx` at **11:43:11Z** — its only recorded revision since 20/11 — adding a **`CRONOPROGRAMMA` slide**, _"le attivita ancora aperte per la fase 1"_, with **three items**: report & dashboard, formazione marketing, configurazione WhatsApp. 🔴 **The scadenziario and the note di credito are not on it**, while **the same deck still prices them as `R1` 14/12/2026 and `R6` 12/04/2027** — so the classification the client disputes is being answered by omission, four days before the call called to settle it ([OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md), **sixth day of silence**). 🔑 **V.4.1 was read at last**, resolving a standing unknown: seven releases and `150 giornate` unchanged, now with a per-release price breakdown, a separate maintenance line and a revised total (**no figure transcribed**), and R6 justified as _"collocata ad aprile in accordo con voi"_ — 🔴 **an agreement nothing records and the 20/11 demand contradicts**. 🔴 **The pre-call check produced no record**: `PIENISSIMO - Rapido Allineamento`, 26/11 11:30-12:00, [the transcript](notes/meetings/2026-11-26%20Rapido%20Allineamento.md) holds **ten minutes of domestic talk and nothing about the project**, the two missed each other by fifteen minutes, and the substance moved to a **Slack huddle at 12:02:47 CET**. 🔴 **Aurel Mrruku's absence on 30/11 and 1/12 is acknowledged and unfilled** — Elena Spini, 09:08:53, _"vero me l'avevi pure detto ma non l ho segnato"_; no substitute named, and 1/12 runs **in production**. 🔴 **The client sent nothing**: zero `@pienissimo.com` mail, so the 30/11-4/12 calendar is **unconfirmed**. ⚠ The deck's own rows are stale — _"In produzione lunedi"_ against a Wednesday release, and _"data da concordare"_ against the 1/12 it fixed the night before. 🔴 PEC still absent (**sixth day**), Fathom **0** a forty-fifth run, canvas unchanged **98 days**, **0 commits**, **0 open PRs**.

- 🔑 **2026-11-25 - Gmail came back, the consent exists, the training has dates, and ROMI has promised the client a new migration.** Nightly sweep, watermark **2026-11-24T22:00Z**, **one day** - but 🟢 **Gmail was restored after four blind nights**, so the mail window 20/11 → 25/11 was swept retroactively. 🔑 **Angelo Pastorelli gave the written consent** for the production release, as a **thread reply** no channel read could see - `#tproj-pienissimo`, 25/11 **10:47:33 CET**, _"per me puoi procedere"_ (✅) - closing [OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)'s open question; the release then **missed its own _"entro le 12"_ deadline by six hours** (merge 18:10, deploy **18:19:59 CET**, commit `006e830`, told to the DM at 19:40). 🟢 **The marketing training is scheduled at last**: Elena Spini mailed the proposals 24/11 19:27, **Sabatino Rinaldi answered 25/11 11:14** - 🔑 the client's **first written cooperative reply since the PEC** - and the calendar is fixed for **30/11, 1/12, 3/12 and 4/12** ([OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)). 🆕🔴 **[OI-385](notes/items/OI-385%20A%20scope%20perimeter%20call%20and%20a%20new%20migration%20are%20planned%20for%2030%20November.md)**: the 30/11 call is invited as **`PH: Pienissimo PERIMETRO`**, the client is told it will plan _"la nuova migrazione"_ - **undefined, unestimated, unruled Fase 1 or 2** - the internal purpose is scope closure (_"se poi si sveglia il giorno X a dire aaaa ma c'era anche questo ora e veramente NO"_), and 🔴 **Aurel Mrruku will not attend 30/11 or 1/12**. 🔴 **The scadenziario and the credit notes: a fifth day of silence**, now a verified negative across all four sources. 🔴 **The PEC is confirmed absent from the mailbox** - Gmail works and it is not there, nor is ROMI's reply. 🟢 **Daniela Morgese's surname is attested at last**, from the client mail directory. 🟡 Angelo Pastorelli's 24/11 contact was **a voice message**, content unrecorded.

- **2026-11-25 - reporting release deployed and verified.** [OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md): after PR #132 (`56a7020`), the user instructed all five dashboards to run as Amministrazione Pienissimo. Validation `0AfSW000001NQMD0A4` and actual Prod deployment `0AfSW000001NQPR0A4` succeeded, 26 components. Five dashboards, ten reports, three report types, four folders and Home/template/access changes are live; fresh production retrieval confirms the running user and all ten reports execute successfully. The four existing dynamic dashboards were not changed. Client acceptance and scheduled tranche-report delivery remain outstanding.

- **2026-11-25 - reporting release merged; production validation blocked by dynamic-dashboard capacity.** [OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md): PR #132 is on DevMain at `56a7020`. The user requested deployment and the same behaviour as UAT. The package has five dashboards, ten reports, three report types, four folders and Home/template/access changes. Check-only validation `0AfSW000001NQE90AO` fails only on dynamic-dashboard capacity plus the resulting Home reference. Four existing dynamic dashboards plus three new require at least seven slots. No actual deployment or production change.

- 🔑 **2026-11-24 — the freeze lifted in two places, the release is set for tomorrow midday, and it is waiting on one written consent.** Nightly sweep, watermark **2026-11-23T22:00Z**, **one day**. 🔑 **`#tproj-pienissimo` broke five days of silence** and direction ordered two things live: Angelo Pastorelli at **15:35:51 CET** — _"io direi **manda al cliente le proposte per le call di formazione e mettiamo live le dashboard**"_, and at 15:36:00, _"oggi la sento per i punti aperti"_. 🟢 **That is the first withdrawal of the 19/11 UAT-only instruction** ([OI-376](notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md)) and the first time a named person is authorised to write to the client since the PM was stood down ([OI-375](notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md), [OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)). 🔴 **The production deploy is scheduled for 25/11 by 12:00** — Aurel Mrruku, _"domani entro le 12 va bene ?"_ — and 🔴 **the written consent its own PM asked for does not exist**: Elena Spini at **17:18:41 CET**, _"[Angelo Pastorelli] **ci dai tu il consenso a fare questo deploy? non vorremmo mai che qualcuno dicesse che abbiamo toccato PROD senza consenso**"_, **unanswered at 22:45 CET** ([OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)). 🔴 **The branch is still unmerged** — `origin/DevAnita19` at `a25d4b3`, **PR #132 open and untouched since 20/11**, base two nightly commits behind `DevMain` (`47c2d33`) — and 🔴 **Aurel Mrruku's two questions went unanswered**: _"ma non facciamo dei test con loro ? devono decidere chi deve vedere sti report ?"_, answered only with _"per ora nessuno sta usando nulla... e per portarci avanti questa cosa 'che avevamo pending'"_ ([OI-377](notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)). 🔑 **The 24/11 briefing was delivered — as an unrecorded call**, 17:11 CET in the marketing group DM, _"ho appena finito una call, ci colleghiamo al volo tutti?"_; no recording, no transcript, no notes, and ⚠ **a fourth day with no word on the scadenziario or the credit notes** ([OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md)). 🆕🔴 **[OI-384](notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md) — Anita Aga is being moved to another project** on the express premise _"se non parte pienissimo fase 2 e libera"_ (15:06:00 CET); she built the reports and owns the open PR. 🔴 **24/11 was also the nominal marketing-training date and nothing was delivered** — the instruction is to _propose_ dates, so 26/11 is two days away with nothing agreed. 🔴 **Gmail refused a second consecutive night** (three attempts), so the mail window is now **four days blind**. 🔴 **Fathom nothing a forty-third run** · the canvas **unchanged since 20.08.2026, 96 days** · **no Pienissimo file touched in Drive, a fourth day** · **0 commits on any branch** · 🔴 **Zoho expired on 31 October, a twenty-fourth sweep with no mention** · 🟡 **the tranche report schedule is six days from month end and still not scheduled** · **OI-384 opened; next free is 385** — [trace](notes/traces/Source%20trace%202026-11-24%20nightly.md)

- 🔴 **2026-11-23 — the holiday release did not happen, and the decision was taken in a private call.** Nightly sweep, watermark **2026-11-20T22:00Z**, **three days** — no run on 21/11 or 22/11. 🔴 **The 23 November production release of the reports and dashboards did not happen** — no commit on any branch in the window, `origin/DevAnita19` unchanged at `a25d4b3` and still unmerged, `origin/DevMain` unchanged at `9e989b0`, and **neither the stakeholder request nor Angelo Pastorelli's and Gianpaolo Motta's approval is recorded anywhere** — [OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md). The developer stood himself down instead: _"in teoria oggi sono off"_, 11:39 CET. ⚠ **The org was not opened**, so that is a source-control answer, not a production one. 🔑 **The one Pienissimo message in three days** is Elena Spini's at 18:44:29 CET — _"stasera **Angelo sentiva Daniela** quindi credo che **domani vi daro aggiornamenti** sul da farsi"_ — **a second direction-to-direction call**, again outside the project team and again with no record, with the plan for the week promised for **24 November** — [OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md). 🔴 **The freeze has now held four days with no lift date** ([OI-376](notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md)), and **24 November is both the opening day of Pienissimo Live and the nominal date of the marketing training** that is unconfirmed and has no named sender ([OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)). ⚠ **Nothing was said about the scadenziario or the credit notes in three days.** 🔴 **Gmail could not be swept at all** — the connector's authorisation expired and two reconnect attempts were refused, so the four standing mail queries did not run and any mail-borne traffic in the window is unknown, the PEC included. 🔴 **Fathom nothing a forty-second run** · `#tproj-pienissimo` **0 messages** · the canvas **unchanged since 20.08.2026, 95 days** · **no Pienissimo file changed in Drive in three days** · 🔴 [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) **unchanged a thirtieth night** · 🔴 **Zoho expired on 31 October, a twenty-third sweep with no mention** · **no new ids; next free is still 384** — [trace](notes/traces/Source%20trace%202026-11-23%20nightly.md)

- 🔑 **2026-11-20 — ROMI contested the notice in full, and the client came back asking for the scadenziario.** Nightly sweep, watermark **2026-11-19T22:00Z**, one day. 🟢 **ROMI replied to the PEC on 19 November** — **Angelo Pastorelli**, signing as _il Legale Rappresentante_, contests _"ne la ricostruzione dei fatti ne le qualificazioni giuridiche"_, reserves a detailed rebuttal, and states that neither the reply nor continuing to work is acquiescence, reserving every right _"anche in relazione ai corrispettivi contrattuali"_ — [OI-379](notes/items/OI-379%20ROMI%20replied%20to%20the%20PEC%20and%20contested%20it%20in%20full.md). 🔑 **Three names are settled by that one document**: **Angelo Pastorelli** ([person note](notes/people/Angelo%20Pastorelli%20-%20ROMI%20legal%20representative.md)), **Gianpaolo Motta** — the 19/11 _"Giancarlo"_ was a mis-hearing — and **Sig. Giuliano Lanzetti**, Pienissimo's legal representative and the PEC's addressee, whose first name this confirms after four months of `uncertain:` ([the note is renamed](notes/people/Giuliano%20Lanzetti%20-%20CEO%20of%20both%20Pienissimo%20companies.md)). 🔴 **The 14:30 client meeting happened, with Salesforce in the room, and settled nothing**: _"call iniziata malissimo (Daniela NERA per aver ricevuto la pec di risposta) alla fine andata un po meglio"_, and what came out of it is a demand — **lo scadenziario e le note di credito, ASAP**, both Fase 2 scope claimed under Fase 1 — [OI-380](notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md). Angelo Pastorelli then called the client's direction privately and the project team was not told what was said; everything stays frozen until he and Gianpaolo Motta rule. 🟢 **The reports and dashboards exist** — Anita Aga built them **by hand** in a day, five dashboards and six reports, demonstrated and accepted at [the 09:30 internal review](notes/meetings/2026-11-20%20INTERNA%20Check%20Report.md) → [OI-377](notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md). 🔴 **And the release plan is a problem**: the work sits **unmerged on `DevAnita19`** (27 files, +1,132/-71, three commits), the deployment is planned for **Monday 23 November, a public holiday**, by one developer working unannounced, **_"senza pero fornire spiegazioni agli utenti"_** — [OI-381](notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md). ⚠ Both of them called it invention on the record: _"we have **invented** six of them"_. 🟢 **The production circuit was verified on 16 November** with Fabrizio Paganelli and Elisa Migliano — _"preventivo >> DocuSign >> ordine >> Mexal >> fattura >> incasso e **funziona**"_, which closes four windows of asking whether DocuSign works in Prod → [OI-373](notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md) — ⚠ but _"dai dati migrati non e partito nessun biglietto"_, and nobody is recorded as investigating that. 🔴 **WhatsApp is dead and it is the client's fault** — _"il numero e bloccato da Meta, lato cliente"_ — and ROMI counts it as a **Fase 1 closure item**, with no requirement for it in the register → [OI-382](notes/items/OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md). 🟡 **Marketing training has dates at last**, 24/11 segments and newsletter, 26/11 forms and landing pages — ⚠ both unconfirmed with the client, both **inside Pienissimo Live, 24-26 November**, and nobody is allowed to send them → [OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md). 🆕 **A `Pienissimo_Offerta_Fase_2_V_4.1.pptx` appeared**, created 08:13Z and last edited **12:36Z by Angelo Pastorelli**, two hours before the meeting; not read, no figure transcribed → [OI-342](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md). 🆕 **The landing-page domain was declined by the client and marketing was never told**, and it shows on the public pages and the community → [OI-383](notes/items/OI-383%20The%20landing%20page%20domain%20must%20be%20re-raised%20with%20the%20marketing%20team.md). 🔑 **ROMI's position, in writing for the first time**: _"Per noi tutto quello concordato per la Fase 1 e in PROD dal 16/11"_ — ⚠ with _"Fase 1 senza data di chiusura"_ as its own red flag, and two of the three closure items depending on the client. 🔴 **The PEC itself is still unread and its art. 1454 term is still unknown, a second day** — four more mail formulations and two Drive searches found nothing. 🔴 **Fathom returned nothing for the forty-first consecutive run**, on a day with a recorded Pienissimo call. ⚠ **The 14:30 meeting was not recorded at all** — no Fathom, no Meet transcript, no Gemini notes, no minute — on a project whose stated defence is _"abbiamo tutto registrato"_.

- 🔑 **2026-11-19 — the client went legal, and the project stopped.** Nightly sweep, watermark **2026-11-18T22:00Z**, one day. 🔴 **Pienissimo has sent ROMI a PEC dated 17 November** — _"Formale contestazione delle attivita di implementazione Salesforce – Sospensione del golive del 16 novembre 2026 – Messa in mora e diffida ad adempiere ai sensi degli artt. 1454 e 1662 c.c. – Contestazione della cosiddetta «fase 2»"_ — [OI-375](notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md). ⚠ **The document itself was not found**; everything known of it is Elena Spini's account on [the 19/11 internal call](notes/meetings/2026-11-19%20INTERNA%20Check%20temi%20PEC.md), and **its deadline is unknown** though art. 1454 works by one. 🔴 **Grounds named: missing reports and dashboards** (conceded as contractual, never built, no requirement ever given — [OI-377](notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)), **missing marketing training** ([OI-378](notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)), and **Fase 2 contested in full** on the claim that all of it is already inside the Fase 1 contract ([OI-342](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md), [OI-343](notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)). 🔴 **Fase 2 is stopped and everything else is frozen** — _"il resto fermi tutti"_, Anita Aga told _"di non toccare piu niente su pianissimo"_ — with one carve-out: Lead/Opportunity reports and a Home-page dashboard, **UAT only, no Prod**, for internal review 20/11 09:30, built to answer the notice ([OI-376](notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md)). 🟡 **R0 stays in production** _"per ora"_. 🔴 **Elena Spini may no longer speak to the client** — _"ormai non posso piu parlare con il cliente"_, approvals via Giancarlo and Angelo ([OI-348](notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md)). 🔴 **Nobody from Pienissimo joined the final marketing flow test** at 09:31 CET — five client addresses invited, fourteen minutes, closed empty, with both flows finished and a self-service test pack ready and unseen ([the meeting](notes/meetings/2026-11-19%20Test%20Finale%20Flusso%20MKT.md)). 🟢 **Two rows closed on the client's change sheet** — Categorie and Sottocategorie, `IN LAVORAZIONE` → `SI`, marked by ROMI's own hand at 07:30:07Z, seven of nineteen now done ([OI-344](notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md)). 🟡 **The date format has an account at last** — announced to the client on Monday, shipped deliberately with the 18/11 release, contract due before the 24th; an org Locale change is not metadata, which is why the delta never showed it ([OI-358](notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md)). 🟢 **The Mexal panel's provenance is established** — requested by Fabrizio Paganelli verbally and in writing on 16/11, built through UAT, and it is a button panel not a dashboard ([OI-370](notes/items/OI-370%20The%20client%20cannot%20run%20the%20Mexal%20syncs%20by%20hand.md)). ⚠ **ROMI's own project manager would not have made the 18/11 release** — _"non avrei fatto un rilascio cosi … hanno l'ennesima cosa in piu"_ ([OI-374](notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md)). One commit in the window, `026cc33` on `DevAnita19`, unmerged. **The org was not opened; `STATUS.md` and the Notion mirror are stale.**
- 🔑 **2026-11-18 — the release went in, and the client was told more than the delta can show.** Nightly sweep, watermark **2026-11-17T22:00Z**, one day. 🟢 **The whole `DevMain` delta `4478915..4d18d57` is in Pienissimo Prod** — three quick deploys, `0AfSW000001Malp0AC` (13:43:49Z, 33 non-Apex components), `0AfSW000001Map30AC` (13:45:39Z) and `0AfSW000001MbQ90AK` (14:23:28Z) — apart from two standing exclusions. 🟢 **PR #131 merged `DevAnita17`** (14:25:29 CET), so the Asset `Ordine__c` field and the Italian price formats are no longer stranded; `DevMain` `92899c3` → `1a46bf2`. 🟢 **[The Mexal sync panel and the agent home page are live](notes/items/OI-370%20The%20client%20cannot%20run%20the%20Mexal%20syncs%20by%20hand.md)** — the promise _"entro il 18"_ was kept; the bundle was held back by coverage (74.55%, 65 lines short) until `MexalSyncControllerTest` was written on Aurel Mrruku's explicit request, taking the org to **76.36%** (⚠ recorded as state; the developer updated [the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md) himself). 🔴 **A two-minute production regression**: the branch's `Agente` permission set revoked 15 Event/Task grants and the Event tab before being restored at 13:45:39Z; source is now aligned to Prod. 🔑 **The client got its first release note** — `Rilascio 18/11/2026`, 14:40:26Z, to amministrazione, Fabrizio Paganelli, Sabatino Rinaldi and Elena Spini — whose headline is the WooCommerce order contract with the DocuSign send. 🔴 **[But the order DocuSign configuration row is still blank](notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md)**, edited fourteen minutes after the mail, the **return path for orders has never been built** ([OI-322](notes/items/OI-322%20The%20DocuSign%20return%20trigger%20only%20handles%20quotes%20not%20orders.md)), and the code it describes has been in Prod since 12/11 with no smoke test on a real order. 🔴 **The same mail declares the Italian date format done** — [nothing in the 60-file delta changes a date](notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md); only an org-level Locale could make it true, and the org was not opened. 🟢 **[Seven of the twelve change-recap rows now read `Già fatto`](notes/The%20Pienissimo%20recap%20of%20open%20changes.md)** and **[the Lead Source row closes on the manual-steps tracker](notes/Manual%20Steps%20Pienissimo%20tracker.md)**, five of seven production cells filled. 🟡 **[The Fase 2 deck was reopened by Andrea Galotto](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)** (V.4, 11:42:03Z) with no detectable change and **still no client answer, day eight**; Aurel Mrruku's own account of the silence, in the ROMI DM: _"poi e arrivato la loro direzione in ufficio e non si sono più fatti sentire"_. 🔴 **The client wrote nothing at all** — no mail, no `#tproj-pienissimo` message, no Drive change, nothing from Kreosoft, DocuSign or Anticipay; Fathom returned nothing a **thirty-ninth** run. **OI-374 opened; next free id 375.**
- 🔑 **2026-11-17 — the 18 November release took shape in a day, and the one change the client escalated is not in it.** Nightly sweep, watermark **2026-11-16T22:00Z**, one day. 🟢 **Eleven commits and three merged pull requests** took `DevMain` from `18a106a` to `92899c3` — **52 files, +4,250 / -198 lines**: **#128** from `DevAnita16` (10:15 CET), **#129** from `DevAnita_Modifications` (15:37) and **#130** from `DevMain_ExperienceCloud` (15:58). 🔑 **Six rows of [the client change recap](notes/The%20Pienissimo%20recap%20of%20open%20changes.md) moved into source** — Categoria/sottocategoria with `Altri Servizi` and `Generica` correctly deactivated rather than deleted, the primary quote in the list views and the Opportunity compact layout, the Italian lead-source values, the Note related list on Account, the Asset order field (unmerged on `DevAnita17`) and the home page. 🟢 **[The Mexal sync buttons the client was promised by 18/11 are merged](notes/items/OI-370%20The%20client%20cannot%20run%20the%20Mexal%20syncs%20by%20hand.md)** — `mexalSyncPanel` with two Jest specs including an unauthorized-path test, and `MexalSyncController.cls` (400 lines, ⚠ no Apex test, recorded not acted on). 🟢 **[Both halves of OI-364 are built](notes/items/OI-364%20Agents%20cannot%20see%20the%20home%20page%20or%20the%20calendar%20in%20production.md)**: the `Getting_Started_Home` flexipage with three donut reports, and `standard-Event` turned on for the `Agente` profile. 🔴 **But [the quote-PDF date format is nowhere in the delta](notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md)** — no Visualforce page, no PDF or email template, no date-format change at all in 52 files; what landed is `Intl.NumberFormat("it-IT", EUR)` in `quoteAcceptancePage` and `quoteManageProducts` and the Community site locale `en_US` → `it`. Fabrizio Paganelli asked for the date **by priority** on 16/11 because it reaches Pienissimo's own customers, accepted _"facciamolo domani mattina"_ — which was today — and the release is tomorrow. 🔴 **[Two new production gaps on the manual-steps tracker](notes/Manual%20Steps%20Pienissimo%20tracker.md)** (Anita Aga, 10:46:26Z, now seven rows): 🆕 **[DocuSign for the order PDF](notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md)** — **OI-373**, the send is written and on `DevMain` since 09/11, the return trigger is still unbuilt — and the Lead Source translation, whose metadata had merged 31 minutes earlier. ⚠ Row 3's scheduled-jobs cell is **unchanged since 12/11 and was not re-verified** after the 16/11 reschedule, leaving open whether the Mexal jobs run as `amministratore pienissimo`. 🔴 **The client said nothing all day** — no mail, no `#tproj-pienissimo` message, no Drive change, nothing from Kreosoft, DocuSign or Anticipay — and **[Daniela Morgese's Fase 2 answer, expected today, did not come](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)**, with nobody chasing it and the project manager on leave until the 19th. 🟡 Quote acceptance was retested twice in the partial sandbox and the Landing Page site published seven times there — **and once to production at 14:40:33Z, ten minutes before the Italian-locale commit**, unexplained. **OI-373 opened; next free id 374.**
- 🔑 **2026-11-16 — the users are live, the Opportunity rule was rewritten mid-release, and the first real shop order failed.** Nightly sweep, watermark **2026-11-12T22:00Z**, four days. 🟢 **Two meetings drilled from full transcripts**: [the 13/11 urgent call](notes/meetings/2026-11-13%20Richiesta%20call%20urgente.md) (00:27:14) and [the 16/11 Ultimi Check PROD](notes/meetings/2026-11-16%20Ultimi%20Check%20PROD.md) (02:17:59, six people, the go-live morning). **OI-365 → OI-372 opened; next free id 373.** 🔑 **[The Opportunity is now won at the first collected invoice](notes/decisions/Decision%20-%20the%20Opportunity%20is%20won%20at%20the%20first%20collected%20invoice.md)** — asked by the client at 13:05 on 13/11 as urgent, agreed in a 27-minute call, built the same evening, put to the client in writing as _"in deroga a quanto previsto nel Blueprint"_, and **proved end to end in production on 16/11**. 🔴 **[It cannot go back](notes/items/OI-365%20The%20Opportunity%20cannot%20return%20from%20Vinta%20once%20a%20payment%20is%20reversed.md)**: the reverse-payment case the client itself supplied has no mechanism, only a System Admin editing by hand, and **the lock on a won Opportunity's order, lines and assets has been relaxed to allow it**. Fabrizio Paganelli, who owns the Mexal side, was invited to that call and absent. 🟢 **The migration is done**: 8,307 Aziende, 4,873 Locali, 17,775 Contacts, **49,811 Leads** — ⚠ **[with no fake VAT values after all](notes/items/OI-352%20Referenti%20leads%20were%20loaded%20with%20a%20placeholder%20company%20and%20no%20VAT%20value.md)**, `Company` = `Referente Importato`; 63 orders in, 32 deleted, 10,969 invoices, 19,574 tickets and **no ticket mail sent**. [OI-360](notes/items/OI-360%20Cancelled%20Mexal%20orders%20must%20be%20deleted%20from%20production.md) and [OI-355](notes/items/OI-355%20Nobody%20answered%20whether%20quote%20tests%20can%20be%20run%20in%20production.md) **close**, [OI-338](notes/items/OI-338%20The%20product%20Tipo%20Biglietto%20field%20cannot%20be%20edited%20in%20production.md) with them. 🔴 **What broke on day one**: [most products are inactive so WooCommerce orders fail the product code match](notes/items/OI-366%20Most%20Salesforce%20products%20are%20inactive%20so%20WooCommerce%20orders%20fail%20the%20product%20code%20match.md) — the client's own Sunday article cleanup, and the shop is live; [lead conversion threw again at 09:16Z](notes/items/OI-337%20Lead%20conversion%20throws%20in%20production%20when%20the%20Opportunity%20fields%20are%20inaccessible.md) because a named user was converting before anyone had been told how to work; and **the nightly Mexal syncs had failed at 01:00 and 02:00** — 🔑 **[Mexal is unreachable in the small hours by its own design](notes/The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md)**, Fabrizio Paganelli: _"ci sono delle procedure che girano in notte su Mexal che buttano fuori gli utenti."_ 🔴 **[Four Product2 picklists were typed into Production Setup during the call](notes/items/OI-367%20Picklist%20values%20and%20a%20dependency%20were%20created%20directly%20in%20production.md)**, one of which had no values at all, with the dependency rebuilt by hand. 🔴 **New business is still being keyed into Zoho**: [the commercial team is re-entering its Zoho opportunities and the Pienissimo Live forms wait on one word from Fabrizio Mastracci](notes/items/OI-371%20Opportunities%20are%20re-keyed%20from%20Zoho%20while%20the%20web%20forms%20wait%20for%20ROMI.md), eight days before the event. 🟢 **[The Mexal order numerator is settled](notes/items/OI-310%20The%20production%20load%20needs%20a%20pre-load%20and%20a%20delta%20run.md)** — Mirko Merendi set Salesforce orders to start at **80,000**. 🟢 **[The stage sale contract analysis is approved](notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)** and is the first Fase 2 release, due in production before Pienissimo Live (24-26/11) — 🔴 **while Fase 2 itself is still unanswered**, now resting with [Daniela Morgese](notes/people/Daniela%20Morgese%20-%20Pienissimo%20direction.md) and promised _"entro martedi"_ 17/11 ([OI-342](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)). 🔴 **The project manager is on leave 16-18/11** ([OI-348](notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md)), and **both departing client counterparts are still working and still hold their files** ([OI-357](notes/items/OI-357%20The%20client%20commercial%20lead%20and%20the%20web%20counterpart%20are%20both%20leaving.md)), one of whom [asked ROMI by mail for the Mexal integration APIs](notes/items/OI-368%20The%20client%20asked%20for%20the%20Mexal%20integration%20APIs%20by%20mail.md). ⚠ **The org was not opened in this run.**
- 🟢 **2026-11-16 — the Mexal syncs run twice a day, and [OI-334](notes/items/OI-334%20The%20Mexal%20sync%20frequency%20is%20undecided%20and%20no%20job%20is%20scheduled%20in%20production.md) closes.** The 01:00 and 02:00 runs of 16/11 failed on a Mexal HTTP 500 (`2001 … servizi predesk`), so articles, customers and the last 24 hours of invoices and scadenzario were re-synced by hand in Prod (110 articles, 0 customers, 2 invoices, 2 rates). The three nightly jobs were then replaced by **two rounds a day, 05:00 and 13:00, one job every 15 minutes** (articles, customers, invoices), **approved by the client by email the same day**. The scheduler classes now encode it (`scheduleDaily()`), deployed to Prod (RunLocalTests `0AfSW000001MHCv0AO`, 176/176) and UAT; the six jobs run as Tech Romi in Prod, Europe/Rome, and the scheduler test no longer collides with the live jobs. Detail: [JOURNAL.md](JOURNAL.md).
- 🔑 **2026-11-12 — the migration is loaded tomorrow, and the client's commercial lead has resigned.** Nightly sweep, watermark 2026-11-09T22:00Z, **three days** — ⚠ **a run did execute on 10/11 and its commit was never pushed**: `17b3bc1` was blocked twice by the environment's publication classifier, so **OI-351 → OI-356 were announced to the dev group on Slack and never existed in the repository.** They are rebuilt here from the sources themselves. 🟢🔑 **Four Pienissimo meetings, all drilled from full transcripts**: [the 10/11 Referenti call](notes/meetings/2026-11-10%20INTERNA%20Referenti%20come%20lead.md) (14:35 CET, **00:12:27**), [the 10/11 follow-up](notes/meetings/2026-11-10%20Follow-up%20Interno.md) (16:02 CET, **00:41:42**), 🔑 [the 12/11 Check Pre-Import](notes/meetings/2026-11-12%20Check%20Pre-Import.md) (11:03 CET, **02:06:02**, five people, the longest client session since 03/11) and [the 12/11 Modifiche Marco call](notes/meetings/2026-11-12%20INTERNA%20Modifiche%20Marco.md) (17:44 CET, **00:46:31**).
  🔴🔑 **[Marco Montesi is resigning, and Sabatino Rinaldi is leaving too](notes/items/OI-357%20The%20client%20commercial%20lead%20and%20the%20web%20counterpart%20are%20both%20leaving.md)** — _"Marco e di\[missio\]nario. **Marco Montesi**"_ · _"**Sabatino va via**"_, both said by Fabrizio Paganelli on 12/11, four days before the client's users start. Marco Montesi owns every one of the twenty Sales change requests and the undefined home page; Sabatino Rinaldi holds the WooCommerce plugin, the shop credentials and the two public lead forms. ⚠ **ROMI learned it on the call** — Elena Spini's reaction is one word, _"Davvero?"_ — and no leaving date, successor or handover exists for either.
  🟢🔑 **The migration plan is final and runs 13/11.** Four client files arrived on 12/11 (Account 09:44Z, **Referenti 10:30Z with 67,154 rows**, Locali 13:57Z, Orders 15:32Z; ⚠ none opened, all hold real customer records). Load Friday, _"altrimenti lavoro anche nel weekend"_, ready **Monday 16/11 09:00** with a joint check. 🔑 **The client stopped working in Zoho on 12-13/11** and must re-key those two days by hand on Monday. 🔴 **[Thirteen real orders cancelled in Mexal must be deleted from production first](notes/items/OI-360%20Cancelled%20Mexal%20orders%20must%20be%20deleted%20from%20production.md)** — the system was built so orders cannot be deleted, so each goes down with its assets, event links and tickets, by script, in production — and 🔴 **the delta is no longer insert-only**: _"**Ok, vado in modifica**"_, 19 orders to update.
  🟢🔑 **[The Referenti answer is in writing and the client approved it](notes/items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md)** — standard Lead, `Lead from Zoho` + `Referenti Marketing`, list view `Lead - Referenti Marketing`, cleanup on the client → **[OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md) closes.** 🔴🔑 **And [the 49,800 rows load with invented Company and Partita IVA values](notes/items/OI-352%20Referenti%20leads%20were%20loaded%20with%20a%20placeholder%20company%20and%20no%20VAT%20value.md)**, because both fields are mandatory: `az10000, az10001 …`. Aurel Mrruku's answer to the idea was _"**nop**"_; Elena Spini's was _"tanto stiamo portando comunque merda"_; it went to the client in writing on 11/11 and **Sabatino Rinaldi approved it** — _"Si Elena, va bene"_. ⚠ Neither cleanup option (A or B) is chosen, visibility has no design, and **the 107 mis-coded rows went unmentioned.**
  🟢🔑 **[Anticipay works in production and the item closes](notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md)** — a live WooCommerce order on the 12/11 call ran **shop → Salesforce → Anticipay (verified 11:40, ATECO returned) → Mexal**, the first complete chain in production; confirmed to the supplier at 11:45Z. ⚠ **Nothing says what changed**, the failure description asked of Aurel Mrruku was never written, and a **third sandbox `HTTP 404`** fired on 11/11. 🟢 **[WooCommerce is live in production](notes/items/OI-354%20WooCommerce%20is%20connected%20to%20production%20by%20the%20client.md)**, connected by the client on 11/11 — blocked first by a **Default Agent Username** the manual-steps tracker already marks `done`, then by an invalid province the shop accepts without validation, twice.
  🆕🔴 **Two holes with no mechanism at all.** **[An interrupted contract cannot unwind its tranches, assets and tickets](notes/items/OI-359%20An%20interrupted%20contract%20cannot%20unwind%20its%20tranches%20assets%20and%20tickets.md)** — _"**Per il momento non l'abbiamo previsto**"_ — the same missing reverse gear as [OI-331](notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md) but wider, and parked on a Fase 2 shopping list **it appears in no Fase 2 document of.** And **[Pienissimo Live attendance cannot reach Salesforce](notes/items/OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md)** — its QR codes are Zoho's, the supplier _"non ha ancora fatto niente"_, ~450 participants, to be back-filled by hand-matched ids with **Campaign Member abandoned**: _"io ho il dubbio che succederanno dei casini."_
  🆕🔴 **The org was never set to Italian** — dates American, separators inverted, no space before `€`, found by the tutors at training → **[OI-358](notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md)**, _"**Come mai ci e sfuggito sta cosa?**"_ It is row 1 of **[the recap of twelve open changes sent to the client at 18:43Z](notes/The%20Pienissimo%20recap%20of%20open%20changes.md)** — ROMI's first formal answer to [OI-344](notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md), whose sheet is now **twenty rows with a `Lavorato` verdict on most**. 🔴 **All of it slipped to next week**, after the users start.
  🔴 **Four days to go-live and production is not ready**: 🔴 **no marketing or Performance Plus profile exists** ([OI-363](notes/items/OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)), _"lo posso fare tra settimana prossima"_ · 🔴 **three of four scheduled jobs unscheduled**, named as Aurel Mrruku's in ROMI's own tracker ([OI-334](notes/items/OI-334%20The%20Mexal%20sync%20frequency%20is%20undecided%20and%20no%20job%20is%20scheduled%20in%20production.md)) · 🔴 **no logo in production** · 🔴 **agents cannot see the calendar or any home page** ([OI-364](notes/items/OI-364%20Agents%20cannot%20see%20the%20home%20page%20or%20the%20calendar%20in%20production.md)) · 🟢 **licences are fine** — 12, 9 used, 3 free ([OI-341](notes/items/OI-341%20The%20UAT%20org%20ran%20out%20of%20Salesforce%20licences.md)).
  🔑 **The ticket flow got its two missing rules** — a future send date never fired, and the exit on event end date had been written and forgotten (_"**Mi ero dimenticato**"_) — plus a new `Invio_Oggi__c` field; 🔴 **and [OI-230](notes/items/OI-230%20The%20ticket%20confirmation%20request%20flow%20queries%20a%20relationship%20name%20as%20a%20field.md) went unnamed for a second consecutive hour of work on that flow**, with the test recipient filter and minute-long intervals still in place. 🔴 **[Event end dates are backdated in production](notes/items/OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)** to suppress the mails — applied by the client on 12/11, **restore date still a guess**.
  🔴 **[Nobody answered whether the client may test quotes in production](notes/items/OI-355%20Nobody%20answered%20whether%20quote%20tests%20can%20be%20run%20in%20production.md)**, a third day · 🔴 **[Blueprint reply to the client, seventh day](notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)**, with Fase 2 approval expected **13/11** and R0 already being built · ⚠ **Fathom nothing a thirty-sixth run** · `#tproj-pienissimo` **0 messages, silence resumed after one post** · the canvas **unchanged since 20.08.2026, 84 days** · 🔴 **no nightly report has ever been answered** · 🔴 [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) **unchanged a twenty-seventh night** · 🔴 **Zoho expired on 31 October, a twentieth sweep with no mention** · ⚠ Item ids OI-189–OI-193 remain reserved; the next free id is **365**. **Register untouched — stays v1.6.**
  — [trace](notes/traces/Source%20trace%202026-11-12%20nightly.md)

- 🔑 **2026-11-09 — the Fase 2 plan grew a release, a reverse gear and a month, and the man who has to build it said no.** Nightly sweep, watermark 2026-11-06T22:00Z, **three days** — no run on 07/11 or 08/11. 🟢🔑 **Two Pienissimo meetings, both drilled**: [the internal review](notes/meetings/2026-11-09%20INTERNA%20Review%20temi%20Fase%202.md) (10:01 CET, **00:26:39**, Aurel Mrruku and Elena Spini alone, full transcript) and [the client review](notes/meetings/2026-11-09%20Review%20temi%20Fase%202.md) (10:29 CET, **00:56:14**, 🔴 **transcript only from `00:30:41`** — the first half hour survives as a Gemini summary alone).
  🟢🔑 **The roadmap is now seven releases to 12 April 2027** and the client accepted it: R0 contratti da palco Nov · **R1 scadenziario 14/12** · R2 annullamento e cambio nome 14/01 · R3 Info Point 15/02 · R4 multi-edizione 08/03 · R5 integrazioni 22/03 · R6 note di credito 12/04. 🔑 **`Pienissimo Offerta Fase 2_V.4`** appeared at **20:34Z tonight** and fixes everything [OI-342](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md) was opened for — one ordering, one date, the duplicate slides gone. 🔴 **And the project plan, modified six hours earlier, still describes six releases ending 26/03 with a different meaning for every release number.** The contradiction moved; it did not close. **Approval due 13/11.**
  🟢🔑 **[OI-331 is release R1, priced and specified](notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md)** — _"Rata non più pagata: **l'asset torna da Disponibile a Ordinato**"_, with _"incassi registrati per errore"_ among the covered cases and _"**Nessuna email**"_. 🟢 The client pulled the detailed technical analysis forward to **before Thursday 12/11**. 🔴 **But the email question is unanswered**: Aurel Mrruku's objection — _"se sono inviate le comunicazioni come faremo?"_ — went to Rebecca Marmo, who was on neither call → [OI-350](notes/items/OI-350%20The%20R2%20date%20and%20the%20ticket%20email%20timing%20conditions%20need%20Rebecca.md).
  🔴🔑 **[Nobody is building it](notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md).** Aurel Mrruku, internally, four days before the client signs: _"**Ti dico già che non lo posso fare dicembre**"_ · _"devo iniziare per forza su un altro progetto che è enorme"_ · Rexhina Hysi, Sara Aga and Anita Aga all committed elsewhere · away **17-22 December** · _"**Non facciamo la fase due, Elena, basta, consegniamo fase uno**"_. Elena Spini's answer was _"dovrò capire con Giampaolo"_ and ⚠ **nothing records her doing so.**
  🟢🔑 **Maintenance is priced at last** — `10 giornate, da R0 a R6` in the offer, _"2 giorni al mese (fino ad aprile)"_ in the plan, and the per-release line raised from `7 - 9` to `9 - 11` gg → [OI-308](notes/items/OI-308%20Fase%202%20maintenance%20was%20left%20out%20of%20the%20estimate.md) closes as an omission. 🔴 **Still below Aurel Mrruku's stated floor, still above what the client was told (_"8 ore al mese"_), and `150 giornate` did not move although Elena Spini said it must.** 🆕🔴 **And Fase 1 support after 16/11 is in no document with a figure** → [OI-348](notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md).
  🆕🔑 **[The contract must be signed by the account's legal representative](notes/items/OI-346%20The%20contract%20must%20be%20signed%20by%20the%20account%20legal%20representative.md)** — new scope on R0, which is already in development; Fabrizio Paganelli is asking his lawyer, Aurel Mrruku offered the existing primary-contact mechanism. 🟢 The ragione-sociale half is already solved by the Account's previous-company code.
  🔑 **[OI-343 turned](notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)**: Elena Spini's own `#tproj-pienissimo` status dates the stage-contract requirement to **30/10**, not the 02/11 call the disputed sentence cites — **ROMI's paperwork contradicts ROMI's position**, and a fourth day has passed with no reply to the client.
  🟢 **`#tproj-pienissimo` broke a five-sweep silence** with a full status post (09:00:06 CET): go-live **16/11 unchanged**, delta **12-13/11**, **12 days to finish**, and a red flag that the stage contract must be in production before Pienissimo Live or stage sales have no automatic contract. 🔑 It also carries the first triage rule for [OI-344](notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md) — _"le modifiche di layout e di campi le facciamo in Fase 1, il resto va in una Fase 2 successiva"_ — while the sheet itself grew to **seventeen rows** with **four marked** and one flagged `CR`.
  🔴 **[Anticipay](notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md) moved and got worse**: Andrea Parmeggiani _"**Avevo già verificato che non avevo rilevato problemi**"_, so Fabrizio Paganelli asked **Aurel Mrruku** to specify what fails; two sandbox alerts fired the same day with **HTTP 404**, a different failure mode from the production timeout. 🔑 The QR-scanner timeout Elena Spini remembered **was Anticipay**, and both systems are the same supplier's.
  🔴 **[The Referenti answer exists and cannot be reached](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md)** — Sabatino Rinaldi told Elena Spini **by WhatsApp on Friday** that a solution was decided with Daniela Morgese, _"la mail che gli ho chiesto di inviarmi non è arrivata, quindi non so ancora cosa vogliano"_, with **49,788 + 107** rows waiting and the delta on 12-13/11.
  🆕 **[Salesforce flagged an unsupported SOAP API `login()`](notes/items/OI-347%20Salesforce%20flagged%20an%20unsupported%20SOAP%20API%20login%20in%20the%20production%20org.md)** on the production org, settled in 73 seconds on recollection rather than inspection; the notice's own deadline was never captured. 🟢 **[The ticket confirmation request flow is documented](notes/flows/The%20ticket%20confirmation%20request%20flow.md)** by its author — three start conditions, five stop conditions, a fifteen-mail ceiling.
  🔴 **No nightly report has ever been answered** — the dev group carried no human message for a third day · ⚠ **Fathom nothing a thirty-fifth run**, on a day with two recorded calls · the canvas **unchanged since 20.08.2026, 81 days** · 🔴 [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) **unchanged a twenty-sixth night**, now with a remedy dated 14/12 · 🔴 **Zoho expired on 31 October, a seventeenth sweep with no mention — while offer R5 commits to integrating with Zoho in March 2027.**
  — [trace](notes/traces/Source%20trace%202026-11-09%20nightly.md)

- 🔑 **2026-11-06 — the client approved the Fase 2 R0 specification and rejected the sentence that makes it Fase 2.** Nightly sweep, watermark 2026-11-05T22:00Z, **one day.** 🟢 **Fabrizio Paganelli's OK arrived on the morning it was promised** (Gmail `1a1b03ba790c53c6`, 09:41:00Z): _"per me va bene quanto indicato nelle specifiche del documento"_ — the first client approval of any Fase 2 content, on [the stage sale contract analysis](notes/The%20stage%20sale%20contract%20functional%20analysis.md). 🔴 **And he rejected exactly one sentence**, the one saying the request was not in the Fase 1 Blueprint — the premise of the whole R0 classification → [OI-343](notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md). ROMI read it as a confirmation (_"ha confermato (a modo suo -.-)"_) and **authorised development on a ✅ reaction at 11:04 CET**, with **OP-1, OP-2 and OP-4 still open**. 🆕🔴 **[Sixteen Sales flow changes arrived from the client and none is triaged](notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md)** — `Modifiche flussi Sales`, shared 10:03Z, written on 28/10 and held nine days, `Lavorato` column empty on every row; 🔑 its first two rows are **the client's first written answer to [OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md)** — _"lista completa gia inviata"_ — plus a new demand that both picklists become **mandatory**, which collides with the 02/11 commit that made them read-only for `Agente`. 🔴 **[Lead qualification blocked all six tutors in UAT](notes/items/OI-345%20Lead%20qualification%20was%20blocked%20in%20UAT%20because%20the%20tutor%20users%20had%20no%20agent%20code.md)** two working days before their training — the users were created without agent codes; fixed in eighty minutes. 🟢 **The order load was reported to the client at 16:51Z** with the exception file, and gated the invoice jobs and the two marketing flows on the **12-13 November delta** — three days before the 16 November user start. ⚠ `Locali Salesforce.xlsx` was **edited by the client at 10:33Z** and nobody has said what changed. 🔴 No meeting was recorded or transcribed; `#tproj-pienissimo` silent a fifth sweep; Fathom empty a thirty-fourth run.

- 🟢🔑 **2026-11-06 — the historical orders are in Prod, and nothing reached Mexal.** [8,162 orders · 18,006 lines · 8,202 tranches · 20,202 tickets · 9,896 invitations](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md) from the 04/11 file, 38/38 chunks after a rolled-back dry run, 0 integration logs. Payment codes outside the Prod picklist forced to `12` (141); the file's agent code kept; the 2021 placeholder tranche date loaded as is. 🔴 **31 orders of 7 customers absent from the account file are not loaded.** 🔴 **The two Marketing Cloud Growth flows (Asset v6, Invito Evento v24) are switched off** and must not come back before past-event invitations are dealt with. Next: the 2024-2026 invoice pull in Prod, the relink of the 111 existing invoices, the nightly jobs ([OI-310](notes/items/OI-310%20The%20production%20load%20needs%20a%20pre-load%20and%20a%20delta%20run.md)).

- 🔴🔑 **2026-11-05 — the migration answered the client in numbers, and then shut him out of the org.** Nightly sweep, watermark 2026-11-04T22:00Z, **one day.** 🟢 **Both exception lists went back to Pienissimo with a reason per row** — the Locali at 16:46Z and the Referenti at 18:18 CET: **17.652 inserted, 49.788 with no Mexal code, and 🆕 107 whose Mexal code matches no Azienda in Prod** ([OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md), [OI-333](notes/items/OI-333%20Locali%20without%20a%20Mexal%20customer%20code%20will%20not%20be%20loaded.md)). 🔑 **And the client's claim is answered**: the id in `Referenti Salesforce_V2.xlsx` is the **Zoho id**, not the Mexal code — _"no quello e id zohe"_ — 🔴 **which has not been sent to him**; the mail states the counts, not the diagnosis. 🆕 Elena Spini escalated the remaining 49.895 to **Sabatino Rinaldi and Matteo Distaso** as a blocker on the final import, seven days before the 12-13/11 migration.
  🔴🔑 **[Fabrizio Paganelli is blocked out of production until Monday 9 November](notes/items/OI-339%20The%20client%20was%20locked%20out%20of%20production%20during%20the%20migration%20load.md)** — the bulk load was running and the Mexal API calls were being switched off around it: _"non deve fare test in prod oggi"_, _"produzione non e per fare test a tapetto"_, _"poi devo cancellare tutto"_ → _"Fabrizio bloccato in PROD fino a lunedì"_. 🔴 **Conveyed by telephone, in no mail.** 🔑 **And the data ROMI is waiting for is due from him on 6 November** — _"ci devono fornire i datti entro venerdì"_ — also in no mail. ⚠ Whose work the _"porcherie diretamente in prod"_ were is **not established**; both Fabrizios fit the text.
  🔴 **[Lead conversion threw in Prod at 08:38Z](notes/items/OI-337%20Lead%20conversion%20throws%20in%20production%20when%20the%20Opportunity%20fields%20are%20inaccessible.md)** — `LeadConversionTriggerHandler.copyConvertedFields:95` is the unguarded `update` of seven fields (`Categoria__c`, `Sottocategoria__c`, five `UTM_*`) on the converted Opportunity, and the running user cannot edit them, so the **whole `AfterUpdate` dies and the Lead edit rolls back**. 🔑 **The same defect class as [OI-286](notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md), whose fix has sat on `Devmain_LeadChecks` unmerged since 23/10** — this one is in the live org, eleven days from the user start. ⚠ Which field, which user: unestablished, **no org opened**.
  🟡🔑 **[OI-313 reversed direction](notes/items/OI-313%20The%20ticket%20nomination%20email%20fired%20for%20assets%20still%20in%20ordinato.md).** A Prod flow entry rule was changed on 04/11 — _"prima era un campo status url … e ora `status__c`"_ — Fabrizio Mastracci retested and it behaves as specified, and he then offered a **third** explanation against the second: _"Possiamo affermare al 99% che **non hanno fatto i test** / o che hanno confuso il link di richiesta biglietto"_, _"loro non si sono mai mandati biglietti"_. 🔴 **Not reconciled with the 04/11 reproduction in the room**, and 🔴 **the client has still been told nothing — third day**. ⚠ The Prod edit is not known to be in source.
  🆕🔴 **[The two public website forms discard the marketing consent](notes/items/OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md).** Camerieri Venditori and Pienissimo Live are live and delivering leads; _"in Salesforce manca il campo dove salvarla … altrimenti quella spunta non viene registrata"_. 🟢 **The fields offered do exist** — `Consenso_Profilazione__c` and `Informativa_Privacy__c`, on Lead and Account, already carried across by the conversion handler — so the gap is the **undecided mapping**, _"quindi profilazione = marketing?"_, unanswered. ⚠ Two contradictory ROMI answers on `Interessato a` in the same hour, neither given to the builder. 🔑 **[The consent flow was deactivated for the load with Fabrizio Mastracci's agreement](notes/flows/The%20Update%20Contact%20Consent%20flow%20in%20production.md)** — _"sisi, non cancellarlo"_ / _"lo disattivo perche sto facendo caricamento massivo"_ — restored as v2 with the same two configuration concerns.
  🟢🔑 **[The tutor-access question is answered: now, before the training, in UAT](notes/items/OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md).** Marco Montesi chose (_"direi di attivare adesso le utenze"_) and six UAT users went live at 18:13Z, with a 24-hour password link and **mandatory MFA/passkey** before anyone can be trained. 🔴 **UAT only — no production users for the tutors**, with the operational start on 16/11. 🔴 **And it nearly failed**: [`LICENSE_LIMIT_EXCEEDED`](notes/items/OI-341%20The%20UAT%20org%20ran%20out%20of%20Salesforce%20licences.md), worked around by deactivating other UAT users on a blanket _"lascia la mia utenza, per il resto procedi pure"_ — **no list kept**, and **Prod has never been counted**.
  🔴 **[The Fase 2 offer has a V.2 that disagrees with itself](notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)**, created 11:52Z, **five minutes before the 12:00-12:30 recap call**: R1 and R2 swapped on the detail slides and the timeline, the old order still on the summary band, two superseded slides left in as `RILASCIO X`. 🔑 **The release that moved is the Ri.Ba., insoluti and scadenziario work** — and it is dated **dicembre 2026**, 15/01/2027 **and** 12/02/2027 in one deck, with [OI-331](notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md) named in neither document. **Approval due 13/11.** 🔴 **`150` vs `58-78` still unreconciled, still no maintenance line.**
  🔴 **[R0's four open points fell due today and none was answered](notes/The%20stage%20sale%20contract%20functional%20analysis.md)** — Elena Spini had to chase: _"nel documento ci sono OP con scadenza oggi ancora da chiarire"_. ⚠ **The recap call happened and left no record at all** — no minutes, no recording, no Drive folder. 🟡 A verbal OK on _"il deploy del 18"_ is promised for the morning of 6/11. 🆕 **Two more meetings were booked into Monday morning** — internal Fase 2 review 10:00-10:30, with the client 10:30-11:30 — **immediately before the 11:30-13:00 training, on the technical go-live day Fabrizio Paganelli is absent for**.
  🆕 **[The client cannot edit `Tipo Biglietto` on his own product registry](notes/items/OI-338%20The%20product%20Tipo%20Biglietto%20field%20cannot%20be%20edited%20in%20production.md)** — escalated twice, a Prod permission change reported done at 14:24 CET, and 🔴 **Elena Spini still asking at 15:44**, refused on priority. ⚠ Another undocumented direct Prod edit.
  🔴 **`#tproj-pienissimo` silent a fourth sweep** · 🟢 **the dev group is alive** — Aurel Mrruku's post-deploy explanation of what he left out of Prod, and the Albanian-language permission exchange — but 🔴 **no nightly report has ever been answered** · ⚠ **Fathom nothing a thirty-third run** · the canvas **unchanged since 20.08.2026, 77 days** · 🟢 **no Pienissimo meeting folder, recording or transcript was created today** and the only recorded sessions in Drive are another client's.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a twenty-third night**, in production · 🔴 **[OI-312](notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md) Anticipay unmentioned by any source in this window — a third day with no date** · 🔴 **Zoho CRM expired on 31 October and no source has mentioned it — a fifteenth run** · ⚠ **`SAL-12` uncited a fourteenth session** · ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **343**. **Register untouched — stays v1.6**; the tranche obligation remains the v1.7 candidate.
  — [trace](notes/traces/Source%20trace%202026-11-05%20nightly.md)

- 🟢 **2026-11-05 — 8,262 Aziende, 3,918 Locali and 17,652 Referenti are in Prod, and nothing reached Mexal.** Insert-only bulk load of the client's `rev Agente` file, 0 failures, every agent code resolved with no `01` fallback; 457 rows without Partita IVA, 4 with a repeated Mexal code and 1 already in Prod were skipped and await the client. 🟢 **3,918 Locali followed**, each under its Azienda, 768 without a Mexal code skipped; ⚠ **3,731 carry a placeholder Tipologia** the client must replace ([OI-333](notes/items/OI-333%20Locali%20without%20a%20Mexal%20customer%20code%20will%20not%20be%20loaded.md)). 🟢 **17,652 Referenti followed**, each under its Azienda by Mexal code, 49,895 skipped; the consent flow was off for the load and is back as v2 ([OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md)). Orders not loaded. ⚠ A later **update** of these Accounts' Mexal-tracked fields would push to Mexal — the delta needs the Apex bypass. [OI-310](notes/items/OI-310%20The%20production%20load%20needs%20a%20pre-load%20and%20a%20delta%20run.md)
- 🟢 **2026-11-05 — DevMain's delta is in Prod.** Retrieved every `force-app` component from Prod and diffed semantically: the branch changes since the 04/11 release were 7 components (the tranche-before-PDF guard in `QuotePdfController`/`QuotePdfService`, the `quoteGeneratePdf` and `quoteManageProducts` LWCs, the new `QuoteManageProductsModal` static resource, the `Agente` and `Full_Permission` permission sets). Deployed them plus a fixture fix in `QuoteDocumentsTest`: validation `0AfSW000001LCYf0AO` (`RunLocalTests`, 168/168), quick deploy **`0AfSW000001LCgj0AG`**, re-retrieved and matched. ⚠ **Prod has been edited directly since 29/10** and those edits are **not in source** (Lightning Sales app page assignments per profile, the Edit button on `Product_Record_Page1`, the `AllProducts` and `All_Mappatura_Edizione` list views, a lookup on the Account Locale layout, hidden list buttons on Order, Quote and Product2). Leave them out of a full-branch deploy until they are retrieved into source; details in [JOURNAL.md](JOURNAL.md).
- 🟢🔴🔑 **2026-11-04 — the chain ran further than ever and the state machine has no reverse gear.** Nightly sweep,
  watermark 2026-11-03T22:00Z, **one day.** 🟢🔑 **[The 04/11 Continuazione Test e2e PROD session](notes/meetings/2026-11-04%20Continuazione%20Test%20e2e%20PROD.md)** (14:28 CET, **01:49:12**, drilled from the full transcript; 🔴 Elena Spini unable to attend, Aurel Mrruku and Fabrizio Paganelli alone with Elisa Migliano beside him) **proved the chain divisible**: quote with two tranche → DocuSign → **Mexal order `OC157`** → **one tranche invoiced, 4.830 €** → manual cash collection → `Scadenza Fattura` `pagato` → **only that tranche's asset `Disponibile`**, the rest left `ordinato`. A second order (~34.000 €) went through invoiced and collected in full. 🟢🔑 **[OI-306 is finished](notes/items/OI-306%20The%20WooCommerce%20order%20number%20must%20reach%20Mexal%20in%20the%20order%20header%20note.md)** — the array fix went to Prod before lunch and the quote number was read off the Mexal document, _"Vedi nota 07?"_, and off the invoice printed from it.
  🔴🔑 **And then the reverse.** Fabrizio Paganelli deleted the collection on screen: the due date reopened, **the asset stayed `Disponibile`**. Aurel Mrruku named the design and the fix in one breath — _"abbiamo fatto in modo che tu non puoi tornare mai più dietro indietro … è tutto il meccanismo che era con un path"_ → [OI-331](notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md). 🔑 **This is the client's monthly banking cycle, not an edge case**: Ri.Ba. goes out on the 20th, the bank returns the unpaid on the 1st, and the rate reopens — _"facciamo in modo automatico quello che hai visto fare manualmente a me adesso"_. 🔴 **And the ticket may already be gone**: _"Tu pensi di aver aggiustato la fattura, ma è già partito il biglietto."_ Routed to **Fase 2** with a meeting owed to Elena Spini, Fabrizio Mastracci and Rebecca, **and no date**.
  🔴 **[OI-313](notes/items/OI-313%20The%20ticket%20nomination%20email%20fired%20for%20assets%20still%20in%20ordinato.md) fired again, in the test** — assets `ordinato`, _"Sono già arrivati"_ — and 🔑 **the diagnosis moved off the event link onto the marketing flow's own filter**, on a version _"fatto un mese e mezzo fa"_ nobody updated. ⚠ The mapping's send date was set to **31/12/27** on purpose, so the send happened outside any window — evidence the date gate is not read either. 🔴 **ROMI has still told the client nothing, 30 hours on**: Aurel Mrruku declined to write — _"oggi no, domani"_ — and Elena Spini escalated to Fabrizio Mastracci internally at 18:26 instead. 🟢 The clean records [OI-311](notes/items/OI-311%20The%20marketing%20flow%20update%20needs%20clean%20test%20records.md) was blocked on **now exist**, made deliberately, with a marketing test **5/11**.
  🆕 **Four build asks, all accepted on the call.** 🔑 **[Tranches become mandatory](notes/items/OI-329%20Tranches%20must%20be%20mandatory%20and%20the%20quote%20PDF%20blocked%20without%20them.md)** — a reversal of _"puoi fare anche preventivi senza tranche"_, enforced by **blocking `Genera PDF` when any line lacks a due date**; Fabrizio Paganelli set the strength, Aurel Mrruku deferred — _"siete voi il cliente"_ — and was building it that evening. **[The product selection screen](notes/items/OI-330%20The%20product%20selection%20screen%20is%20unusable%20for%20multiple%20products.md)** needs a horizontal or split layout, a delete icon it has on one screen only, wider columns and **a line discount in value**; plus a quick action to create a Locale from its parent. 🟢 **[OI-205's attribution is confirmed](notes/items/OI-205%20The%20tranche%20carries%20no%20value%20so%20the%20client%20cannot%20see%20what%20each%20one%20is%20worth.md)** — the client asked for the tranche amount himself, and Aurel Mrruku deprioritised it _"se me lo ricordi poi"_. 🆕 **[The quote PDF's allegato B has no signature field](notes/items/OI-336%20The%20quote%20PDF%20allegato%20B%20has%20no%20signature%20field.md)**, and `prezzo neto` is misspelled on the client-facing document.
  🟢🔑 **The migration moved, and the Referenti answer reversed five days of record.** Three files by mail within 50 minutes of the call — `Account Salesforce (rev Agente).xlsx`, `Locali Salesforce.xlsx` (_"provvisoria"_), `Import Ordini (versione del 2026.11.04).xlsx` with TESTATA and RIGA ([OI-310](notes/items/OI-310%20The%20production%20load%20needs%20a%20pre-load%20and%20a%20delta%20run.md)); ⚠ all hold real customer records and **none was opened**. 🔑 **[OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md): _"Per i Referenti considerate il file che vi abbiamo inviato l'ultima volta"_** — so `Referenti_V2` **is** the deliverable, update promised _"la settimana prossima con Sabatino"_, and 🔴 Aurel Mrruku answered that it carries no Mexal code — _"Non li posso collegare in produzione senza quel valore"_ — to which the client replied **_"Potete verificare?"_**, unanswered. 🔑 The file is dated **27-28 October**, a week stale. 🔑 **[The account import rule is finally on the record](notes/items/OI-332%20The%20account%20import%20keys%20on%20the%20Salesforce%20agent%20code%20and%20the%20client%20file%20is%20mis-coded.md)**: the script reads `codice agente` only, ignores the owner name, takes the most recent user on a duplicate and **falls back to `01`** — and the client's export has shared and wrong codes, so 🔴 **a mis-assignment is silent, not an error**.
  🔴🔑 **[No Mexal job is scheduled in Prod at all](notes/items/OI-334%20The%20Mexal%20sync%20frequency%20is%20undecided%20and%20no%20job%20is%20scheduled%20in%20production.md)** — no `Mexal%` CronTrigger — while Aurel Mrruku told the client the sync _"li ho lasciati solo alle 3:00 di mattina"_ and asked him how often it should run. **No frequency was chosen.** 🔑 **Every result of 3 and 4 November was produced by a hand-run sync**, twelve days from the 16/11 user go-live. 🔴 **[Anticipay](notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md) unmoved a second day** — Andrea at an event, nothing prepared, **still no date** — and the production chain is being proved on the workaround channel. 🆕 **[Locali with no Mexal code will not be loaded](notes/items/OI-333%20Locali%20without%20a%20Mexal%20customer%20code%20will%20not%20be%20loaded.md)**, decided by mail in 31 minutes: _"per non rischiare di avere record zombi"_ → _"Caricate allora solo quelli che hanno codice mexal"_; ⚠ nobody knows how many rows that excludes or what happens to them.
  🟢 **Training is confirmed and invited** — Marco Montesi, **Mon 9 and Wed 11, 11:30-13:00** — ⚠ **still the technical go-live and the eve of the migration, still unremarked**, and the client's own man is absent on the 9th and _"full"_ on the 10th-11th. 🆕 Elena Spini asked **_"Le utenze dei tutor le creo dopo il training o procedo già adesso?"_** — unanswered ([OI-300](notes/items/OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md)). 🆕 **The invoice numerators must change before go-live** — no owner, no date, in no other record. 🔴 **[A Pienissimo 360 test page showed the client's management ~280.000 € of insoluti](notes/items/OI-335%20A%20Pienissimo%20360%20test%20page%20showed%20management%20280000%20euro%20of%20insoluti.md)**; Daniela Morgese phoned to ask if it was real, it is not, and nobody can trace the number.
  🔴 **`#tproj-pienissimo` silent a third sweep** · 🟢 **the dev group got its first human post in days** — Aurel Mrruku's pre-deploy warning at 10:42 CET, one ✅ and no reply — but 🔴 **no nightly report has ever been answered** · ⚠ **Fathom nothing a thirty-second run**, on a day with a recorded client call · the canvas **unchanged since 20.08.2026, 76 days** · ⚠ **third consecutive session with no recording and no separate transcript** — notes and transcript in one Gemini document.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a twenty-second night**, in production, **and OI-331 has now put the whole Ri.Ba. return cycle in front of it** · 🔴 **Zoho CRM expired on 31 October and no source in this window mentions it — a fourteenth run** · ⚠ **`SAL-12` uncited a thirteenth session** · ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **337**. **Register untouched — stays v1.6**; the tranche obligation is a v1.7 candidate.
  — [trace](notes/traces/Source%20trace%202026-11-04%20nightly.md)

- 🟢 **2026-11-04 — the order `Fatturato` status is live in UAT and Prod.** [OI-314](notes/items/OI-314%20The%20order%20line%20fatturato%20status%20is%20not%20implemented.md): every line invoiced and at least one unpaid → `Fatturato`, as agreed on 03/11. Prod deploy `0AfSW000001L5Lt0AK`, 103/103 tests. 🔴 **Uncommitted on `DevMain`, no backfill of orders already invoiced, not yet seen on a real order.**
- 🟢🔑 **2026-11-04 — Prod caught up with UAT.** A metadata comparison found Prod about two weeks behind `DevMain` and UAT (Anita Aga's work of 27/10–04/11). With Anita Aga's agreement, UAT was taken as the reference: its record-page, list-view and field versions were pulled into the branch, and **29 components were deployed to Prod** — deploy `0AfSW000001L2kb0AC`, validated with `RunLocalTests` (168 tests, 0 failures), then re-retrieved and matched. **In Prod now**: `Note_Preventivo__c` on quote and PDF ([OI-317](notes/items/OI-317%20The%20payment%20condition%20description%20field%20must%20become%20quote%20notes.md)), `Quantity_Display__c` on quote lines, `Lead_from_Zoho__c` ([OI-295](notes/items/OI-295%20Leads%20imported%20from%20Zoho%20must%20be%20distinguishable%20from%20new%20leads.md)), Gestisci Prodotti net amounts, the stricter Lead `Perso` motivation rule, Mexal customer-create error logging, the `Agente` permission-set changes, the Azienda-only lookup filters, and the Campaign `Data Ordine` and `Anno Accademico` label renames. ⚠ **The record pages in Prod lost the activity panel and path components** they had and UAT did not. 🔑 **The Quote layout still hides Create Order, Create Contract and Deep Clone** — Aurel Mrruku chose Prod's version over UAT's. Earlier the same day [OI-306](notes/items/OI-306%20The%20WooCommerce%20order%20number%20must%20reach%20Mexal%20in%20the%20order%20header%20note.md) shipped too: **the quote number now goes to Mexal in the `nota` header field**. 🔴 **Still owed**: deleting `Descrizione_Condizione_di_Pagamento__c` from Prod with a destructive change, a Prod smoke test, and telling the client about the label and Lead-rule changes. Prod also still lacks the UAT-only standard Experience-site boilerplate and the legacy `Categoria_Prodotto__c`, both deliberately excluded.
- 🟢🔴🔑 **2026-11-03 — the chain works in production and the ground under it does not.** Nightly sweep,
  watermark 2026-11-02T22:00Z, **one day — the densest in the project record.** 🟢🔑 **[The 03/11 Test e2e PROD session](notes/meetings/2026-11-03%20Test%20e2e%20PROD.md)** (09:31 CET, **02:49:39**, the longest session there is, drilled from the full transcript; 🔴 Sabatino Rinaldi absent, Elisa Migliano unable to join, Fabrizio Paganelli 25 minutes late having forgotten it) **ran the entire path in the production org with the client driving**: account → quote → DocuSign → signed → **Salesforce order 113** → **Mexal order `OC155` with the discounts correct** → invoice, code 20 → **new Mexal customer, residence RSM** → invoice back in Salesforce unpaid. 🟢 **First demonstration of Salesforce → Mexal → invoice in production**, and the first discounted order ever tested.
- 🔴🔑 **Everything around the chain broke.** 🔴 **[Anticipay times out in production](notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md)** — 120 seconds, no answer, **after Anticipay confirmed production in writing**; the pointings are theirs. 🔴 **[Production test orders cannot be deleted](notes/items/OI-315%20Production%20test%20records%20cannot%20be%20deleted.md)** and the accounts are held by them, while the client waits to start his configuration. 🔴 **[The UAT mappings cannot be migrated](notes/items/OI-320%20Event%20and%20Edizione%20mappings%20cannot%20be%20moved%20between%20orgs.md)** — Evento and Edizione have **no external id** — so the client rebuilds every event, edition and mapping by hand: _"Però è un lavoro cinese."_ 🔴 **And twelve minutes after the call, production emailed the client that his tickets were ready** for assets still `ordinato`, because the event link had reached `pronto` ([OI-313](notes/items/OI-313%20The%20ticket%20nomination%20email%20fired%20for%20assets%20still%20in%20ordinato.md)); ROMI promised an answer and sent none.
- 🟢🔑 **R0 is specified in writing, a day early — and narrower than the work.** [The functional analysis](notes/The%20stage%20sale%20contract%20functional%20analysis.md) went to the client at **18:00:14Z**: seven requirements, four open points, **release 18 or 19 November, confirmation due 05/11**, 🆕 **a new meeting Thu 05/11 12:00-12:30**. 🟢 `contratto informatico` is **the Contract record, Plus only** (RF7) — paper and electronic separated at last. 🟢🔑 **The scope worry is retired**: Aurel Mrruku checked the 02/11 transcript himself — _"il contratto lo vuole per tutte le vendite da palco, quindi sia per i corsi sia per la plus"_. 🟢 **The status flag has an owner and a date** (OP-2, Fabrizio Paganelli, 05/11). 🔴🔑 **But the chasing report was deleted, not forgotten** — Aurel Mrruku: _"toglili pure di tutto"_ — and 🔴 **three pieces of scope were left out**: the RF1 product check, [two templates not one](notes/items/OI-326%20A%20second%20PDF%20template%20is%20needed%20for%20corsi%20and%20for%20Plus.md), and [the DocuSign return rewiring](notes/items/OI-322%20The%20DocuSign%20return%20trigger%20only%20handles%20quotes%20not%20orders.md) with [the bundle Plus classification](notes/items/OI-328%20A%20bundle%20containing%20a%20Plus%20product%20must%20be%20flagged%20as%20a%20Plus%20bundle.md) it needs. 🔴 **6-7 days for all of it, and Aurel Mrruku does not believe it** — _"da 10 a 15 giorni"_ for a template alone — **and he is alone on it**: _"il lavoro lo devo fare io."_
- 🔑 **Two standing unknowns closed, one requirements dispute settled.** 🟢 **The Salesforce My Domain stays unchanged** — the client refused, because tutors would have to regenerate their keys ([decision](notes/decisions/Decision%20-%20the%20Salesforce%20My%20Domain%20stays%20unchanged.md)). 🟢 **The product synchronisation flows are off by decision**, not oversight. 🟢 **The asset states stay as built** — Fabrizio Paganelli argued for a third `fatturato` state for twenty minutes, checked with Rebecca and withdrew it by mail at 12:37 CET, _"Va bene così come impostato ad oggi"_ ([decision](notes/decisions/Decision%20-%20asset%20states%20stay%20as%20built%20and%20the%20ordinato%20label%20is%20not%20renamed.md)); 🆕 what survives is [an order-level `fatturato` status](notes/items/OI-314%20The%20order%20line%20fatturato%20status%20is%20not%20implemented.md), **agreed knowing it is imperfect**.
- 🟢🔑 **Users are live and the `Agente` change is in production.** Seven agent users provisioned, four verified; ⚠ **in production, not a test environment**, against the 30/10 undertaking. 🟢 **Marco Montesi is off System Administrator a day early** and Elena Spini told him Mexal-synced Account fields are no longer editable from layout — **the first evidence the `Agente` field-level changes are in a live org**, and their first documented rationale ([note](notes/objects/The%20Agente%20permission%20set%20gained%20Mexal%20and%20Anticipay%20access.md)). ⚠ **Nothing says whether the Apex half is deployed.** 🟢 **The shared-account idea was reproposed and died within hours** — Elena Spini objected and prevailed. 🆕 **Training: Mon 09/11 and Wed 11/11, 11:30-13:00** ⚠ **which is the technical go-live and the eve of the migration; nobody noted it.**
- 🔑 **The product registry, counted from the org**: **1093 products**, ~**500** activated, and [OI-309](notes/items/OI-309%20The%20product%20activation%20criterion%20must%20switch%20from%20gruppo%20merceologico%20to%20the%20Mexal%20flag.md)'s criterion confirmed by live inspection — **`gruppo merceologico`**. 🔴 **And its risk has already materialised**: the client mis-set the whole `blow` family and activated it by accident ([OI-327](notes/items/OI-327%20The%20blow%20product%20codes%20carry%20the%20wrong%20gruppo%20merceologico.md)), which **blocks the mapping rebuild**.
- 🔴 **The client's own verdict**: _"anche oggi mancava la metà delle robe"_, and **Performance Plus and the bundles have not been tested at all.** 🆕 **Continuation Wed 04/11 14:30-16:00**, Aurel Mrruku and Fabrizio Paganelli alone; Fabrizio Paganelli also owes **the data tracciati tomorrow morning**. 🔴 **Still owed to production**, in Aurel Mrruku's words: _"Mi mancano la community, le note, alcuni layout"_ — 🟢 he brought the community up during the day. 🔴 **The full order sync has never run** (five hours, [OI-321](notes/items/OI-321%20The%20full%20order%20synchronisation%20to%20Mexal%20has%20not%20been%20run.md)), and ⚠ **the Fase 2 150-vs-58-78 discrepancy is known to ROMI and unresolved** — _"lo scopriremo"_ — with **the maintenance line still absent, ten days from the 13/11 deadline**.
- 🟢🔑 **2026-11-02 — the meeting everything was deferred to delivered a design, a price and a date; the stage-sale contract flow is now Fase 2 R0; and the Fase 2 offer exists with a 13 November approval deadline and no maintenance line.** Nightly sweep,
  watermark 2026-10-30T22:00Z, **three days** — no run on 31/10 or 01/11. 🟢🔑 **[The 02/11 Tema Contratti WooCommerce call](notes/meetings/2026-11-02%20Tema%20Contratti%20WooCommerce.md)** (09:32 CET, **00:49:50**, drilled from the full transcript; 🔴 Sabatino Rinaldi absent) **answers most of [OI-304](notes/items/OI-304%20Contracts%20for%20WooCommerce%20stage%20sales%20are%20not%20generated.md)**. The flow: WooCommerce → Salesforce → Mexal, and **when Mexal returns the order id** Salesforce generates the contract PDF and sends it through DocuSign. The build is **a second PDF template pointing at the Order instead of the Quote**, plus 🆕 **a resend button visible only after a failed send**. 🟢 Payment timing settled by Elisa Migliano — WooCommerce only forwards orders in state `completato`, so _"Se ti passa [a Mexal] vuol dire che il cliente ha già pagato"_.
  🟢🔑 **The Performance Plus tranche problem was routed around, not solved.** The bundle component will not be changed; Fabrizio Paganelli mints **twelve bundle-only Plus codes, one per tranche, none carrying a tranche count**, and Aurel Mrruku verified on screen against the existing `PLUS_B01` that the Plus-offer exclusion already works — **no Salesforce change needed**. 🟢 **The twelve codes were created the same morning** and mailed at 09:31:40Z: _"Se vuoi puoi già importare. **Non dovremmo creare nuovi codici prodotto.**"_ — [OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md), a **fifth** code convention. 🔑 **And a domain rule stated for the first time: no mixed bundles.**
  🔴🔑 **It is chargeable work now — the first application of the margin ruling, and the first time it was said to the client.** Elena Spini on the call: _"questo però deve passare come primo rilascio della fase due … Noi abbiamo già finito tutte le giornate possibili immaginabili"_ — [the decision](notes/decisions/Decision%20-%20stage%20sale%20contracts%20are%20release%20R0%20of%20Fase%202.md), **5-7 days**. ⚠ **Fabrizio Paganelli agreed _"solo per la parte della Plus corsi"_ while both decks price R0 for courses and Performance Plus**; nobody raised it. 🔴 **Nothing is in writing** — a blueprint addendum is owed **Wednesday 4/11**. 🔴 **And the status flag and chasing report of the 30/10 decision were never mentioned in fifty minutes of design talk.**
  🟢🔑 **The Fase 2 offer appeared in Drive** — `Pienissimo Offerta Fase 2`, **Andrea Galotto**, created 09:21Z, beside Elena Spini's project plan updated 09:40Z: [the offer](notes/The%20Fase%202%20offer.md). **Six releases to 26/03/2027**, R0 Nov · R1 15/01 · R2 12/02 · R3 26/02 · R4 12/03 · R5 26/03. 🆕🔑 **Fase 1's dates are client-facing for the first time** — _"go-live tecnico **09/11**, migrazione dati **12-13/11**, avvio operativo **16/11**"_ — and 🆕🔑 **a deadline nobody had: _"Approvazione Fase 2 entro il 13/11"_**, the same morning as the handover. 🆕 Event dates: **Pienissimo Live 24-26/11**, Academy 19-21/01, Camerieri e Venditori 06/04. 🔴 **The two decks disagree on the day count by a factor of two** — `150 giornate` against `58-78`.
  🔴🔑 **[OI-308](notes/items/OI-308%20Fase%202%20maintenance%20was%20left%20out%20of%20the%20estimate.md) got worse: neither document prices maintenance, and the client was told on the same day that one does.** Elena Spini: _"C'è anche la parte di maintenance nella proposta"_; Aurel Mrruku sized it to the client at **_"quei 8 ora al mese"_** — against the **three to four days a month** he wrote on 30/10. ⚠ **The client has heard the lower figure and nobody reconciled the two.**
  🟢🔑 **[OI-287](notes/items/OI-287%20The%20Mexal%20line%20discount%20is%20sent%20as%20a%20line%20total%20instead%20of%20per%20unit.md) is fixed, deployed and committed** — **Mexal itself settled it**: order `00016059` at quantity 4 was rejected, _"6001 - Il valore dello sconto supera il prezzo unitario"_ (UAT log `a05MA00000GwEO4YAN`). `resolveLineDiscount` no longer multiplies; UAT and **Prod** (59/59), committed to `DevMain` as **`d4c2082`** 17:48:57 CET. 🟢 **No production order was affected.** 🔴 Order `00016059` **not resent** — the only end-to-end proof. ⚠ **A latent failure travels with it**: `schedulerRegistersTheNightlyJob` fails wherever a _"Mexal Sync - Nightly"_ job exists, true in UAT today and true in Prod the moment [OI-301](notes/items/OI-301%20Three%20production%20manual%20setup%20steps%20are%20outstanding.md)'s jobs are scheduled.
  🆕 **Three new items.** [OI-309](notes/items/OI-309%20The%20product%20activation%20criterion%20must%20switch%20from%20gruppo%20merceologico%20to%20the%20Mexal%20flag.md) — 🔑 **Salesforce reads `gruppo merceologico`, not Mexal's `annullato` flag**, in UAT and production; the switch is **a production release** and Fabrizio Paganelli owes the date, having offered **1 February 2027** and disclaimed it in the same breath. [OI-310](notes/items/OI-310%20The%20production%20load%20needs%20a%20pre-load%20and%20a%20delta%20run.md) — a full load costs **3-4 hours**, so the registry, accounts and contacts move earlier and **12-13/11 becomes a delta**; ⚠ the advance file has no date. [OI-311](notes/items/OI-311%20The%20marketing%20flow%20update%20needs%20clean%20test%20records.md) — Fabrizio Mastracci has _"quasi terminato"_ his flow and is **blocked on 4-5 clean records**, with only **tomorrow's production test orders** on offer.
  🔴 **[OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md): the Referenti tracciato missed its 2 November date, a fourth consecutive record**, and Aurel Mrruku believed it had arrived until Elena Spini corrected him — _"I lead li ha mandati, i referenti mancano"_. 🔑 **The Lead file delivered on 29/10 is still not loaded into production.** 🆕 New date **Wednesday 4/11 09:00-09:30**, promised by **Fabrizio Paganelli for an absent Sabatino Rinaldi**; 🆕 **a second, later extract is now expected.**
  🟢🔑 **Licences answered at last: twelve in total** — 7 commerciale/tutor · 1 amministrazione · 1 marketing · 1 PL = 11, with **one of the two left being ROMI's own**. 🔴 **Demand already exceeds supply and the answer was to share accounts** — Giordano on the PL licence, Rebecca probably marketing — the pattern [OI-300](notes/items/OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md) refused in substance five days ago; ⚠ **Elisa Migliano objected and was not answered.**
  🟢 **`DevAnita30` gained `b0e69c5`**: the Mexal customer create now **logs a failure and returns it** instead of rethrowing — the diagnostic missing on 28/10 ([OI-296](notes/items/OI-296%20Account%20creation%20to%20Mexal%20failed%20in%20UAT%20and%20account%20send%20was%20switched%20off.md)). 🔴 **And the `Agente` permission set changed both ways** — it **gains** Apex and external-credential access to **Mexal and Anticipay**, which no source asked for, and **loses** editability on `Account.Agente__c`, `Opportunity.Categoria__c`/`Sottocategoria__c` and five UTM fields: [detail](notes/objects/The%20Agente%20permission%20set%20gained%20Mexal%20and%20Anticipay%20access.md). ⚠ Locking `Categoria__c` points the opposite way from [OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md), **unmoved an eleventh day**. 🔴 **All on a branch with no PR, the day before the client's permissions walk**, with `Lead_from_Zoho__c` still stranded there.
  🔴 **`#tproj-pienissimo` silent again** · 🔴 **the dev group has still not replied to any nightly report** — the 30/10 post stands unanswered and no human has written since · ⚠ **Fathom nothing a thirtieth run** · the canvas **unchanged since 20.08.2026, 74 days**.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a twenty-first night**, in production — **and the Ri.Ba. territory is now priced into Fase 2 R2 at 12/02/2027** · 🔴 **Zoho CRM expired on 31 October and no source in this window mentions it — a thirteenth run, two days after the fact** · 🔴 **[OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)'s CR mechanism still applied to nothing**, although R0 is the first scope decision that could have used it · ⚠ **`SAL-12` uncited a twelfth session.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **312**.
  — [trace](notes/traces/Source%20trace%202026-11-02%20nightly.md)

- 🟢🔑 **2026-10-30 — the fault that led yesterday's report did not exist, go-live is confirmed with the whole import collapsed into one pass on 13 November, and the project has been told its margin is gone.** Nightly sweep,
  watermark 2026-10-29T22:00Z. 🟢🔑 **[OI-298](notes/items/OI-298%20WooCommerce%20bundle%20orders%20from%20a%20new%20customer%20do%20not%20reach%20Salesforce.md) is withdrawn.** Aurel Mrruku opened the integration log on screen in [the 10:01 call](notes/meetings/2026-10-30%20Rapido%20Allineamento%20Aurel%20Elena.md) — _"Ha già fatto tutto, ha già creato l'ordine"_ — and **three premises were wrong**: the order arrived on 29/10 with its number, the customer was **not new** (account and contact created 20 October), and there were **four** test orders, not one. 🔑 **The real problem is findability** — the client could not locate his own orders — and the remedy, a WooCommerce list view, **is not built**. ⚠ **A populated response body was read as an error and carried here as gating for a day.**
  🟢🔑 **`#tproj-pienissimo` published a full status report at 15:30 CET after long silence**, and it is the night's densest source. **Go-live 16/11 confirmed for users**; 🆕🔑 **the final data import collapses to a single pass on 13/11**, _"in un'unica volta e non più in due momenti, perché le prove in UAT sono andate bene"_ — one successful sandbox rehearsal retiring a two-stage plan three days before go-live, with ⚠ **no rollback recorded** — [OI-268](notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md). **15 days to finish, down from 26**, the 10 migration days absorbed. 🔴 **_"Margine finito"_** — Gianpaolo Motta, 26/10, everything new goes to Fase 2 — [the decision](notes/decisions/Decision%20-%20new%20scope%20after%2026%20October%20goes%20to%20Fase%202.md). ⚠ **Four days of new requirements were taken since and none is marked Fase 2.**
  🔴🔑 **[OI-287](notes/items/OI-287%20The%20Mexal%20line%20discount%20is%20sent%20as%20a%20line%20total%20instead%20of%20per%20unit.md) is now worse than unfixed: the project is being told it is closed.** The same recap: _"Il 26/10 con Fabrizio P. e Mirko **abbiamo chiuso la logica degli sconti verso Mexal: passano a valore sulla riga, divisi per la quantità**"_ — **exactly what this record says the requirement is, and the inverse of what the code does**. 🔴 **Fifth night, two production releases**, and the 30/10 call that sent live orders to Mexal never mentioned the discount.
  🔴🔑 **The Referenti tracciato is NOT delivered, and the 29/10 record was wrong.** Three sources on one day: Elena Spini's 08:16Z mail, the 10:01 call — _"**Io ho chiesto i contatti, lui ha mandato i lead**"_ — and the 15:30 recap. 🔑 **So `Referenti Salesforce_V2.xlsx` is not the deliverable** and the Lead file met a commitment ROMI had not made. **Promised for 2 November** — [OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md).
  🟢🔑 **`Lead_from_Zoho__c` was built** (`0717486`, 15:10 CET, **`DevAnita30`**) — checkbox, on the Lead page and two permission sets, closing three of [OI-295](notes/items/OI-295%20Leads%20imported%20from%20Zoho%20must%20be%20distinguishable%20from%20new%20leads.md)'s open points. 🔴 **It is on that branch and nowhere else**, and ⚠ **nothing sets it**. 🔴🔑 **And a second blocker appeared**: [OI-307](notes/items/OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md) — the masked `XXXXXXXXXXX` VAT values trip the duplicate rules, so they will be switched off for the import, and **no re-enable step exists anywhere**.
  🆕 **Seven new items, five from one client call.** [OI-302](notes/items/OI-302%20WooCommerce%20matches%20customers%20by%20email%20instead%20of%20partita%20IVA.md) — WooCommerce binds orders to the wrong company **by email**; agreed to key on partita IVA, ⚠ not in the repo. [OI-303](notes/items/OI-303%20The%20WooCommerce%20plugin%20kept%20the%20opportunity%20id%20in%20cookies%20for%2030%20days.md) — the plugin kept the opportunity id **30 days** across purchases; 🟢 Sabatino Rinaldi shipped the fix mid-call, ⚠ nothing swept the mis-attributed orders. 🔴 [OI-304](notes/items/OI-304%20Contracts%20for%20WooCommerce%20stage%20sales%20are%20not%20generated.md) — **no contract is generated for stage sales**, and ~**€20,000** impulse purchases cannot be held for a signature, so a status flag and a chasing report replace it: **neither exists**. [OI-305](notes/items/OI-305%20Anticipay%20does%20not%20answer%20in%20UAT%20for%20test%20data%20or%20San%20Marino.md) — Anticipay fails in UAT for test data **and for San Marino**, the client's own jurisdiction, so **no full new-customer test is possible there**. 🔑 [OI-306](notes/items/OI-306%20The%20WooCommerce%20order%20number%20must%20reach%20Mexal%20in%20the%20order%20header%20note.md) — **Kreosoft named the Mexal order header note field in four minutes: `nota`**; client-sized at half an hour, not built. [OI-308](notes/items/OI-308%20Fase%202%20maintenance%20was%20left%20out%20of%20the%20estimate.md) — **maintenance was omitted from the Fase 2 estimate already sent**, and 🔑 **the Andrea is Andrea Galotto**.
  🟢 **[OI-300](notes/items/OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md) answered on both counts and the shared account refused in substance** — _"Anche gli altri tutor avranno un'utenza dedicata e profilata"_. Permissions walk **Tue 3/11 14:30**, Marco Montesi off admin **Wed 4/11**, training 5/11 or the week after. 🔴 Licences unconfirmed, 🔴 nobody knows how many tutors there are, 🔴 and a question is back with the client. 🔴🔑 **Rexhina Hysi is off the project full time** — _"Regina ormai è su un altro progetto full time"_ — leaving **Anita Aga as the only developer**, seventeen days out; 🔑 a reassignment, not the departure earlier runs read.
  🟡 **[OI-299](notes/items/OI-299%20Bundle%20creation%20offers%20the%20wrong%20Anno%20Accademico%20values%20and%20too%20few%20Bundle%20Type%20values.md) got labels, not values** — `Anno_Solare__c`'s value labels renamed to `Anno Accademico NNNN`, **API names unchanged and still single calendar years**; `Bundle Type` untouched; ⚠ **nobody has shown the client**. 🔑 **[OI-292](notes/items/OI-292%20The%20Notes%20related%20lists%20on%20Lead%20Account%20and%20Opportunity%20are%20not%20built.md) gained a boundary the client never asked for** — standard Notes on Lead/Account/Opportunity, but **no free note field on orders and preventivi**, at Fabrizio Paganelli's request; ⚠ Marco Montesi was never told. ⚠ **Credentials were mailed** at 14:00:57Z (WooCommerce connection documentation); recorded, never copied. ⚠ **A first name for [G Lanzetti](notes/people/Giuliano%20Lanzetti%20-%20CEO%20of%20both%20Pienissimo%20companies.md) appeared and was deliberately not acted on** — Gemini also renders Rexhina as _"Regina Ana"_.
  🔴 **The dev group is silent again — forty nights with no reply to any nightly report** · ⚠ **Fathom nothing a twenty-ninth run**, on a day with two recorded calls · the canvas **unchanged since 20.08.2026, 71 days** · **`DevMain` did not move**; all work sits on `DevAnita30` with no PR.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged an eighteenth night**, in production · 🔴 **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) unmoved an eighth day** · ⚠ **`SAL-12` uncited an eleventh session** · 🔴 **Zoho expires tomorrow and nobody has asked whether a contract exists past it — a twelfth run**, with go-live seventeen days after · 🔴 **[OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)'s CR mechanism still applied to nothing, a sixth day.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **309**.
  — [trace](notes/traces/Source%20trace%202026-10-30%20nightly.md)

- 🟢🔑 **2026-10-29 — the release reached `Prod`, production now reaches Mexal for real, and the client delivered the Lead file on the day he promised it. Three new faults opened the same day.** Nightly sweep,
  watermark 2026-10-28T22:00Z. 🟢🔑 **`UAT` and `Prod` both moved for the first time since 26 October** — `8f039ce` (PR #118, DevMain → UAT, 16:50 CET) and `7905945` (PR #119, UAT → Prod, 16:51), after `cd8dc4c` _"deploy on prod"_ at 14:30 and `882f53c` _"fix match fattura con id righa"_ at 12:30. 🟢🔑 **And Mexal answers from production**: the `MexalToken` was entered on the Prod principal and a read-only call returned HTTP 200 — [OI-267](notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md). 🔑 **So a test order in production is now a real Mexal document**, and the client has authorized unlimited production test orders for the **`Test e2e PROD` session booked for Tuesday 3 November 09:30 CET** — [OI-268](notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md).
  🟢 **The client met his written commitment**: `lead-da-importare.csv` arrived at 09:27Z from **Sabatino Rinaldi himself** — the first mail in his own words to reach this mailbox — with a corrected file at 13:08Z, and he states the `Lead from Zoho = TRUE` decision unprompted, so [OI-295](notes/items/OI-295%20Leads%20imported%20from%20Zoho%20must%20be%20distinguishable%20from%20new%20leads.md)'s "the client has not been told" no longer holds. 🔴 **The field is still not built, and the file it must mark is in hand** — [OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md).
  🔴 **Three new faults.** [OI-298](notes/items/OI-298%20WooCommerce%20bundle%20orders%20from%20a%20new%20customer%20do%20not%20reach%20Salesforce.md) — a WooCommerce bundle order from a **new customer** never reaches Salesforce, integration log `a05MA00000GsbhJYAR` unread, now on tomorrow's WooCommerce agenda. [OI-289](notes/items/OI-289%20The%20production%20ticket%20dispatch%20flow%20references%20a%20field%20that%20does%20not%20exist.md) **failed a third time, after the release** — 🔑 which answers a standing question: **`Asset.QR_Id__c` does not exist in production**, and the fault is not release-induced. [OI-301](notes/items/OI-301%20Three%20production%20manual%20setup%20steps%20are%20outstanding.md) — a newly-surfaced ROMI checklist leaves **three production setup steps unticked**, the nightly Mexal jobs among them.
  🟡 Also new: [OI-299](notes/items/OI-299%20Bundle%20creation%20offers%20the%20wrong%20Anno%20Accademico%20values%20and%20too%20few%20Bundle%20Type%20values.md) (the client's bundle-creation findings) and [OI-300](notes/items/OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md) (tutor training, and a client proposal that all tutors test under one account). 🔑 And a ruling that reached the client the same day: [UI changes are batched into one ad hoc release](notes/decisions/Decision%20-%20UI%20changes%20are%20batched%20into%20one%20ad%20hoc%20release.md).

- 🟢🔑 **2026-10-28 — the historical load ran end to end, in UAT and not in production; the client delivered the Referenti file and committed to the Lead list by tomorrow; and the day's one client call was lost to a broken transcript.** Nightly sweep,
  watermark 2026-10-27T22:00Z. 🟢🔑 **The whole order-to-invoice cycle loaded cleanly** — **7,721 orders · 7,761 tranche · 17,299 lines · 19,871 tickets · 9,715 invitations**, then **10,806 invoices** (2024: 6,161 · 2025: 2,292 · 2026: 2,353) all with their Account, **15,492 scadenze**, **32,294 invoice lines**, and **17,299 / 17,299** order lines linked to an invoice, **7,721 / 7,721** orders invoiced. Reported to the client as it ran and acknowledged — _"Bene! Ottimo lavoro."_ [OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).
  🔑 **And the standing question is answered: it was a rehearsal.** Aurel Mrruku's own words, _"concludo tutto il ciclo **in UAT**"_, against his morning framing of the day as _"il deploy in produzione e il caricamento degli ordini"_. 🔴 **`Prod` and `UAT` have not moved since 26 October**, and the production target slipped the same afternoon from yesterday's _"entro domani sera"_ to **_"spero entro venerdì"_** — 30 October.
  🔴🔑 **The 14:07 client call cannot be drilled.** [Import Ordini](notes/meetings/2026-10-28%20Import%20Ordini.md), **00:56:57**, the week's longest — and 🔑 **Sabatino Rinaldi is labelled as speaking in it**, the first call in this record he takes part in. ⚠ **Gemini transcribed an Italian meeting as English and produced nothing**: page after page of _"Okay."_ and _"Foreign speech."_ ⚠ **Its auto-summary asserts content the transcript does not support** and was not written into any item. 🟢 The **meeting chat survived** and shows the data-model workbook opened at the half-hour mark — so the Lead/Referenti mapping was walked, which is a fact about the chat log, not about the words.
  🟢🔑 **[OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md) moved twice.** Elena Spini sent the follow-up mail at last (09:18:11Z) and the client answered **in ninety seconds** — Elisa Migliano, _"ci stiamo lavorando io e Sabatino, **entro domani** provvederemo a passarvi la lista"_, a **written client commitment for 29 October**, three days ahead of the Monday ROMI had set itself. 🟢 **`Referenti Salesforce_V2.xlsx` landed at 15:30Z** (14.2 MB, the client's own folder, _"file referenti che hanno dato Fabrizio e Sabatino"_). ⚠ **Not opened; not yet checked** — whether it carries the `codice cliente esterno` join is unverified.
  🆕 **New: [OI-295](notes/items/OI-295%20Leads%20imported%20from%20Zoho%20must%20be%20distinguishable%20from%20new%20leads.md) — migrated Leads must be distinguishable from post-16/11 ones.** Sabatino Rinaldi asked **privately**, relayed by Elena Spini; ROMI settled internally on a `Lead from Zoho` checkbox (_"si facciamogli sta checkbox e via"_). 🔴 **Nothing is built, and the client has not been told what was decided** — including that cleanup is handed back to him.
  🟢🔑 **The missing-agent default is named: `610.00001`** — _"li puoi forzare tutti su 610.00001"_ — and 🔑 **the client will apply the transformation in the production file himself**, so the ROMI-side fallback must not fire twice. 🔴 It routes around the one-code-two-names problem rather than resolving it: **16 codes in use against 7 rows delivered**. [OI-293](notes/items/OI-293%20The%20agent%20registry%20for%20the%20production%20load%20may%20be%20incomplete.md).
  🔑 **A premise correction: the 2024 cut-off is on the invoice, not the order.** _"sono partito dalle fatture emesse a partire dal 01.01.2024 … questo il motivo per cui nella data ordine trovi anche gli anni 2022 e 2023."_ The pre-2024 orders are not stragglers to exclude. 🔴 The **`ID riga Mexal`** challenge was taken to the call and its resolution is in the lost transcript.
  🆕 **New: [OI-294](notes/items/OI-294%20The%20client%20asks%20to%20run%20the%20invoice%20and%20payment%20update%20jobs%20itself.md)** — the client asked to launch the invoice and incassi update jobs on demand; **the reply answered a different question and the thread closed on him waiting.** 🆕 **New: [OI-296](notes/items/OI-296%20Account%20creation%20to%20Mexal%20failed%20in%20UAT%20and%20account%20send%20was%20switched%20off.md)** — a Mexal customer create failed **HTTP 400** in UAT at 15:12Z while the client tested; account send was switched off and **no re-enable is recorded** (the order API was reopened at 16:19Z; account send was not mentioned). 🆕 **New: [OI-297](notes/items/OI-297%20The%20OLD%20edizione%20links%20are%20unresolved%20before%20the%20production%20load.md)** — the OLD edizioni links are left live, with _delete_ and _change state_ both on the table and the decision deferred to "domani".
  🆕 **New domain fact in code, from no meeting or mail: [Mexal archives documents by accounting year](notes/objects/Mexal%20archives%20documents%20by%20accounting%20year.md)** — a WEBAPI call reads only the year in its header, so every Mexal read before 28/10 was silently scoped to the current year. ⚠ **Never confirmed with Kreosoft.**
  🔴 **[OI-287](notes/items/OI-287%20The%20Mexal%20line%20discount%20is%20sent%20as%20a%20line%20total%20instead%20of%20per%20unit.md) unchanged a third night in production** — and 🔴 **the test that would settle it was blocked**: the client asked to run exactly that E2E test, and the Mexal integrations were closed for the day so the load could run. Reopened 16:19Z; ⚠ nothing says a discounted quantity-2 order was sent.
  ⚠ **[OI-292](notes/items/OI-292%20The%20Notes%20related%20lists%20on%20Lead%20Account%20and%20Opportunity%20are%20not%20built.md): the client may not want it** — _"l'ho trovata, poi vedremo se lasciarla o no"_ — but the written promise stands and nothing is configured. 🟢 **The Zoho calendar decision is accepted**: _"faranno il trasferimento a mano"_, ⚠ unowned and unsized.
  🔑 **The migration has cost more than ten man-days and nobody budgeted it** — Aurel Mrruku, internally: _"solo di migrazione abbiamo speso una 10 di gg"_, _"tutti"_ worked on it; Elena Spini: _"10gg e chi ci ha lavorato? perché poi Gianpaolo chiede a me…."_ ⚠ It sits outside the Fase 2 estimate and outside any Fase 1 line.
  🟢 **DevMain moved `c3002a3` → `d9d18e3`**, 3 commits, **PR #116 merged** (Anita Aga, `Plus Attivazione Rinnovo` → **Performance Plus** record type). 🟢 The client's 27/10 campaign asks are being built — **`Anno_Accademico__c`**, a **`Campagna_Figlio`** record type, Campaign compact layouts. 🔴 **The dev group is silent again — thirty-eight nights with no reply to any nightly report** · `#tproj-pienissimo` **silent** · ⚠ **Fathom nothing a twenty-seventh run**, on a day Google recorded 380 MB · the canvas **unchanged since 20.08.2026, 69 days**.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a sixteenth night**, in production · 🔴 **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) unmoved a seventh day** · ⚠ **`SAL-12` uncited a ninth session** · 🔴 **Zoho past 31 October unasked a tenth run, three days out** · 🔴 **[OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)'s CR mechanism still applied to nothing, a fifth day.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **298**.
  — [trace](notes/traces/Source%20trace%202026-10-28%20nightly.md)

- **2026-10-28 — requested UAT Campaign cleanup completed:** deleted 4 Campaigns
  matching the user's creator-name filter, 82 blocking event invitations and
  25 campaign members. All 181 linked Assets remain with an empty Campaign
  lookup; all 36 administrator-created Campaigns remain. Production untouched.
  [Evidence](notes/objects/UAT%20Campaign%20cleanup%20on%2028%20October%202026.md).

- 🟢🔑 **2026-10-27 — the client answered three of the open ticketing questions, ROMI priced Fase 2 and quietly moved open Fase 1 rows into it, and the production load was given a date of tomorrow.** Nightly sweep,
  watermark 2026-10-26T22:00Z. **Two Pienissimo meetings, both drilled from full raw transcripts** — [Anagrafica Articoli](notes/meetings/2026-10-27%20Anagrafica%20Articoli.md) (12:00 CET, **00:28:08**, Fabrizio Paganelli) and
  [Follow-up Interno](notes/meetings/2026-10-27%20Follow-up%20Interno.md) (17:03 CET, **00:43:26**, ROMI-internal, ⚠ Fabrizio Mastracci invited and absent) — plus the busiest mail day in weeks and **three Slack surfaces that had been silent**.
  🟢🔑 **Sabatino Rinaldi finally replied, and this mailbox does not hold the mail.** It is known only through Elena Spini's verbatim quotation in the marketing DM at 09:18:10 CET, and ⚠ **its date is unknown** — a 14-day Gmail sweep on his address returns only mail _to_ him.
  It settles three rows: 🟢 **[OI-250](notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md) — _"un set di 11–15 comunicazioni con ritardi orari impostati a livello di edizione"_, accepted**, the paid-event set named at last, 🆕 **and a new requirement riding in: templates _"completamente personalizzabili"_**, in no row and no register entry ·
  🟢 **[OI-242](notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md) confirmed** — _"il tasto traccia la rinuncia senza cancellare il biglietto dal CRM; la riconciliazione la facciamo noi dopo l'evento"_ ·
  🔴🔑 **[OI-269](notes/items/OI-269%20Event%20communications%20must%20be%20differentiated%20by%20ticket%20type.md) was restated, not specified** — _"sappiamo che è previsto più avanti, ma **per noi è un requisito**"_ — and **ROMI decided the same morning to block it**: Fabrizio Mastracci, _"la 2 bloccala, la 1 e la 3 ok"_. 🔴 **The client has not been told**, a third day of internal rulings. 🟢 The client itself deferred **Food Marketing Festival and Tour** to Fase 2.
  🟢🔑 **Fase 2 has a man-day estimate for the first time** — [the estimate](notes/The%20Fase%202%20estimate.md), reviewed line by line: **20** days for the first package, **13–15** for credit notes and scadenzario, **10** for edition moves (🔴 Aurel Mrruku wanted 15–20 and recorded dissent, _"Non sono per niente d'accordo"_), **10** multi-edition, **3–5** Ordini Pienissimo Pro, **3–5** GLS + Teachable, **5–10** analysis.
  🔴🔑 **The finding is not the arithmetic: the estimate absorbs open Fase 1 rows** — OI-269, [OI-272](notes/items/OI-272%20A%20standard%20contract%20expiry%20alert%20rule%20is%20requested.md), the Ri.Ba. territory of OI-212, the credit notes excluded on 22/10. **Gianpaolo Motta's 26/10 ruling is being executed internally** and ⚠ **nobody has told the client which items moved.** 🟢 Authorship resolved: _"io e **Claudio** abbiamo partorito questo documento."_
  🔑 **The production load finishes tomorrow** — _"entro domani sera finisco il rilascio in produzione"_, said to the client unprompted and again internally, then _"domani, dopodomani produzione, **import degli ordini**"_. **15 fields in Prod**, an `Agente` permission set narrowed, **seven commercial users created and granted it the same evening**. 🔴 **WooCommerce production endpoints needed, not yet requested.** ⚠ **Whether that order import is the migration or a rehearsal is unstated**, against an agreed 13/11 09:00 extract and a 16/11 go-live.
  🔴 **New: [OI-291](notes/items/OI-291%20Changing%20an%20edizione%20date%20does%20not%20update%20its%20product%20mappings.md) — changing an edizione date leaves its ~20 product mappings behind**, because the date range is copied into each mapping at creation and the order binds to the mapping's range. Conceded as _"Sì, sì, **è un casino**"_ and handed to the client. 🔑 **And the agreed far-future-date workaround for unscheduled events ([OI-276](notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md)) guarantees the work** — both rules agreed in the same conversation, the compounding unraised.
  🔴 **New: [OI-293](notes/items/OI-293%20The%20agent%20registry%20for%20the%20production%20load%20may%20be%20incomplete.md)** — one agent code carries two agent names in the client's history, so a clean list of **all** agents _"anche quelli che non ci sono più"_ was asked for twice; **seven rows of current commercial staff arrived.** 🔑 The codes are `610.000NN`, so the 22/10 import default recorded as _"code 610"_ names a **prefix**.
  🟢 **New: [OI-292](notes/items/OI-292%20The%20Notes%20related%20lists%20on%20Lead%20Account%20and%20Opportunity%20are%20not%20built.md)** — ROMI refused a free-text note field on orders and quotes (_"aiutatemi a fare muro"_, because payment arrangements end up typed into prose) and [granted the standard Notes related list](notes/decisions/Notes%20live%20in%20a%20related%20list%20and%20not%20a%20field%20on%20orders.md) instead, in writing at 17:27:02Z. 🔴 Nothing is configured. 🟢 **And [the Zoho tutor calendar will not be migrated](notes/decisions/The%20Zoho%20tutor%20calendar%20is%20not%20migrated%20to%20Salesforce.md)** — the first new client request declined outright since the scope ruling, ⚠ though not routed as a CR.
  🟢 **[OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md) has a deadline — Monday 2 November** (_"Dobbiamo essere rigidi su ste cose"_; Elena Spini: _"La data però manca, quindi è colpa mia"_) — and the Account join is identified as the **`codice cliente esterno`**, proven on one test company. ⚠ The follow-up mail was not sent; 🔑 **Sabatino Rinaldi answered the ticketing thread and not this one — the silence is selective.** 🆕 A 10.7 MB `Contatti_Zoho_CRM_` sheet appeared at 16:48Z, ⚠ **unopened**, ⚠ **provenance unestablished — not evidence the client delivered.**
  🔴🔑 **[OI-287](notes/items/OI-287%20The%20Mexal%20line%20discount%20is%20sent%20as%20a%20line%20total%20instead%20of%20per%20unit.md) is unchanged in code a second night in production — and the identical per-unit question was asked and answered correctly on the import side the same day**, by the same engineer: _"**Basta che divido per la quantità**"_. ⚠ **Neither meeting mentioned OI-287.** 🔑 Zero-price omaggio lines exist in volume and nothing covers them.
  🔴🔑 **The delivery team shrinks** — _"**Regina [Rexhina Hysi] andrà su un altro progetto** … se c'è una fase due a breve saremo solo in due, non in tre"_, said the evening she was granting production permissions; Fabrizio Mastracci's afternoons are committed elsewhere. [The risk](notes/risks/Risk%20-%20the%20delivery%20team%20shrinks%20before%20Fase%202.md); **the Fase 2 estimate states no staffing assumption.**
  🟢 **The parent-campaign filter was raised 10:28 CET and fixed 12:00** (Anita Aga `5faac77`, PR #115). 🔑 **`Gruppo Merceologico = S` means _"moved since 1 January 2024"_, not "sellable"** — _"Non lo sapevo"_. ⚠ **A client admin was walked through Setup to add picklist values**; ⚠ **test mapping records were deleted live while colleagues were testing on them.** 🔴 **Aurel Mrruku confirmed the nightly Mexal alignment to the client** — _"corretto, corretto"_ — **against the 23/10 record that the sync flows were off**; the org was not opened.
  🟢 **DevMain moved `428f42b` → `c3002a3`**, 2 commits, **PR #115 merged**; 4 more unmerged on `DevAnita27`. 🟢 **The dev group spoke for the first time in 37 nights** (agent list, permission work) — ⚠ **still no reply to any nightly report, thirty-seven nights** · `#tproj-pienissimo` **silent** · 🟢 **both the marketing DM and the Elena DM spoke** · ⚠ **Fathom nothing a twenty-sixth run** · the canvas **unchanged since 20.08.2026, 68 days**.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a fifteenth night**, in production · 🔴 **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) unmoved a sixth day** · ⚠ **`SAL-12` uncited an eighth session** · 🔴 **Zoho past 31 October unasked a ninth run, four days out** · 🔴 **[OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)'s CR mechanism still applied to nothing.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **294**.
  — [trace](notes/traces/Source%20trace%202026-10-27%20nightly.md)

- 🔴🔑 **2026-10-26 — all of DevMain went to production, and the release left three live faults behind it, one of which mis-invoices in silence.** Nightly sweep,
  watermark 2026-10-23T22:00Z. **Three days** (24–25/10 were the weekend; no sweep ran). 🟢🔑 **`DevMain` is in Prod** — 751 components, 168/168 tests,
  77.9% coverage (validation `0AfSW000001K5Ft0AK`, quick deploy `0AfSW000001K5Kj0AK`), then `DevMain` → `UAT` → `Prod` by PRs #113 and #114; **the coverage risk is `resolved`** and the aging job was aborted and rescheduled identically. **DevMain moved `ebc2c5b` → `428f42b`**, 14 commits, **4 PRs merged** (#108, #109, #111, #112).
  🔴🔑 **New: [OI-287](notes/items/OI-287%20The%20Mexal%20line%20discount%20is%20sent%20as%20a%20line%20total%20instead%20of%20per%20unit.md) — the Mexal line discount is sent as a line total where Kreosoft said it is per unit.** Mirko Merendi, twice in the 11:00 call: _"lo sconto a valore va sulla quantità … devi mettere -200, **devi dividere per le quantità**"_, and Fabrizio Paganelli restated it with the consequence — _"Altrimenti dopo **sbagliamo veramente a fatturare**."_
  `MexalOrderSendService` ships `-(Prezzo_Listino__c - UnitPrice) × Quantity` with a comment asserting Mexal divides; **nothing in the record supports that**, both operands are per-unit by their own definitions, and **it is in Prod**. Quantity 1 agrees, which is why it passes a casual test — and 🔑 **the client says quantity 2 happens often**, against Kreosoft's _"al 95% quantità uno"_. **No discounted order has ever been sent to Mexal end to end.**
  🔴 **New: [OI-288](notes/items/OI-288%20Editing%20a%20Contact%20fails%20in%20production%20when%20the%20Account%20has%20no%20Agente.md)** — `ContactTriggerHandler.cls:203` is a bare `update` on the Account, so the active rule `Agente_required_for_Azienda_and_Locale` **rolled a user's Contact edit back in Prod at 16:28Z**, 90 min after the release. 🔑 **Same defect shape as [OI-286](notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md), which predicted exactly this** — and permissions cannot fix it.
  🔴 **New: [OI-289](notes/items/OI-289%20The%20production%20ticket%20dispatch%20flow%20references%20a%20field%20that%20does%20not%20exist.md)** — the **active** Prod flow _Automazione: Invio Biglietto assegnato_ failed **twice** (17:01Z, 17:25Z) on _"Schema field not found. Entity: Asset, Field: `QR_Id__c`"_. 🔑 **That field is in no source file and in no Asset field directory, and the flow itself is org-only** — so ticket dispatch is broken in production and the repository cannot see why.
  🟢🔑 **[OI-284](notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md) is answered** — Kreosoft attended at last ([Tema Ordini Mexal](notes/meetings/2026-10-26%20Tema%20Ordini%20Mexal.md), 00:32:14, drilled from the full raw transcript): `prezzo` = listino, `sconto` = discount with a leading minus for an amount, bare for a percentage, **comma separator, two decimals** (by mail, 14:27Z). The 22/10 percentage-vs-amount argument **resolved itself** — Aurel Mrruku took the amount form and nobody reopened it. ⚠ **Mexal rounding is not configurable** and both sides **waived the cent aloud**. ⚠ The field name was pasted into the **meeting chat**, which the transcript does not capture — a fourth source referring to it without containing it.
  🔴🔑 **New: [OI-290](notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md) — Lead and Referenti migration is scope nobody had written down**, and the client's PM **refused to own it**: _"io su questi aspetti qua non so nulla. Bisogna che parliate con Sabatino."_ Elena Spini mailed Sabatino Rinaldi at 13:33Z; ⚠ unanswered, no date, against the **13/11 09:00** file deadline. 🔴 Zoho **cannot fill the agreed field set** — _"sono campi che sono stati aggiunti e io su Zoho non ce li ho"_ — and 🔑 **consents ride on the Lead.**
  🟢🔑 **ROMI set its own scope boundary**: [no further absorption in Fase 1](notes/decisions/ROMI%20will%20absorb%20no%20further%20scope%20in%20Fase%201.md) — Gianpaolo Motta in `#tproj-pienissimo`, _"non abbiamo più margine per assorbire cose in più, spostagliele alla fase 2"_. 🔴 **Twenty minutes later OI-290 went to the client as a plain request**, not a CR — so [OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)'s mechanism now exists in two places and **has still never been applied to anything.** ⚠ The client is silent on the CR paragraph a third day.
  🟡 **[OI-276](notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md) drifted to a third mechanism** (a past-dated _"edizione bidone"_; Fabrizio Paganelli **did not remember the `old` flag**) — but 🟢🔑 **the underlying rule is finally on the record**: _"l'importante è che la data non sia nel futuro, perché altrimenti marketing prenderà il link."_ 🟢 Its precondition cleared: **all products active**, confirmed in call and by mail.
  🟢 **[OI-286](notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md)'s fix merged** via PR #109 — and 🔑 it rode a **permission set**, not the `Agente` profile the Prod deploy excluded. 🟢 **Elisa Migliano can log in**, a question open since 19/10 — ⚠ **on Fabrizio Paganelli's own `amministrazione@` user**, so their UAT actions are indistinguishable.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a fourteenth night — and it is now in production**, inside the 751-component release, along with `9512ee0`'s order-level `Incassato`.
  🟢 **`#tproj-pienissimo` spoke after weeks of silence** (2 messages: the 24/10 weekly status, **26 days to finish**, and the Fase 2 ruling) · ⚠ **Fathom nothing a twenty-fifth run** · the canvas **unchanged since 20.08.2026, 67 days** · both DMs **silent** · ⚠ **no reply to any nightly report — thirty-six nights.**
  ⚠ **`SAL-12` uncited a seventh session**, now against a defined discount mechanism built into production. 🔴 **Zoho unasked an eighth run.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **291**.
  — [trace](notes/traces/Source%20trace%202026-10-26%20nightly.md)

- 🟢🔑 **2026-10-23 — the go-live calendar is agreed in writing by both sides, the migration data arrived, and ROMI put the scope question to the client for the first time.** Nightly sweep,
  watermark 2026-10-22T22:00Z. **One new client call, 00:06:29** — [Import Ordini Migrazione](notes/meetings/2026-10-23%20Import%20Ordini%20Migrazione.md)
  (16:00 CEST, Fabrizio Paganelli and Aurel Mrruku, ⚠ Elena Spini booked it and did not attend), drilled from the full raw transcript. **Called because a four-round mail thread was going nowhere** — _"facci fare una call che con questo non se ne esce"_.
  🟢🔑 **[OI-268](notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md) is now evidenced in writing on both sides**, which is the gap the 21/10 entry flagged: 🟢 **ROMI's own reply is in the mailbox at last**
  (Elena Spini forwarded her 21/10 09:53 mail, ⚠ with _"NON hanno risposto e ora sto sollecitando"_), 🟢 **ROMI wrote that 16/11 _"rimanga per noi un target del tutto raggiungibile"_**, and 🟢🔑 **the client wrote the plan back and accepted it** —
  _"Dal 9 al 11 novembre … continuano a lavorare su Zoho · Il 12 – 13 novembre interrompiamo la fatturazione e procediamo con la migrazione · Il 16 novembre lavoriamo tutti su Salesforce … Se il giro è questo procediamo come da voi indicato"_, signed _"Sabatino/Fabrizio"_.
  🔑 **ROMI added two commitments**: **production deploy on 9/11** and **the order file in hand by 13/11 09:00**. ⚠ One day drifted from the 21/10 minute (Zoho to the 11th, not the 12th); the later written version governs. **The register is unchanged** — `go_live: 2026-11-16`, v1.6.
  🔴🔑 **New: [OI-285](notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md)** — in the same mail ROMI told the client the ticket migration was _"non … previst[o] nella pianificazione iniziale né nel BBP approvato"_ while accepting it,
  and asked that **future out-of-scope requirements go through formal Change Requests**. 🔑 **First time the CR mechanism is put to the client at all** (OI-259's _"digli che è una CR"_ never left the room). 🔴 **The client answered the calendar paragraph and said nothing about this one** — selective agreement is the finding.
  🟡 **[OI-274](notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md) therefore has a written answer and still no mechanism, date or owner** — and ⚠ **was not mentioned in the day's call either**, a second consecutive one.
  🟢🔑 **[OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md): the data exists.** `Import Ordini (versione del 23.10.26).xlsx`, 1.1 MB, 09:27:39Z — ⚠ **not opened** (real customers and amounts), so
  🔑 **nothing here states whether the eight exclusion rules were applied to it**, including the one [OI-275](notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md)'s uniqueness now depends on. The client calls it _"dati provvisori … l'importazione dovremo ripeterla"_.
  🔴🔑 **The product sync flows are switched off in UAT** — _"li ho disabilit[ati] ci sto lavorando per quello"_ — so the client's written assumption _"poi, in notte, viene aggiornato Salesforce?"_ **is false**, and a **mail from the client is the only thing linking Kreosoft's mass update to ROMI's re-import**.
  Fifth migration-only condition, and 🟢 the first with an owner by his own statement. 🟢 The whole-catalogue activation is confirmed done and the edizione mapping is formally unblocked.
  🟢🔑 **[OI-284](notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md) is narrower than it read**: **`netto` already reaches Mexal**, the missing field is **listino, on the order _line_**, and ROMI waits on Kreosoft and nothing else.
  🟢 **The call has an hour at last — Monday 26/10, 11:00–12:00, with `mirko@kreosoft.com` invited**, the first meeting in the record that includes him; plus **`Esempio SCONTI.pdf`**, one invoice showing both discount forms, ⚠ **unopened — a real customer invoice**, and 🔴 **a human must read it before Monday.**
  🟡 **[OI-283](notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md): its open question is answered** — the client tested the **quote** path and the typed 20% did not recalculate, so the same component is incomplete there too; 🟢 an edit path via the pencil was demonstrated and accepted,
  🔴 but it was shown on the quote, it is work in progress by Aurel Mrruku's own account, and **the build is unmerged**.
  🔑 **[OI-242](notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md) was reversed without being called a reversal** — `RINUNCIA` now _"rimanda alla community (come il bottone di ACCETTA)"_ and exits the journey; **the public `rifiuta-evento` text is gone from the ask**, and
  ⚠ Aurel Mrruku's four technical consequences are unaddressed, not withdrawn. 🔑 Fabrizio Mastracci on the record: _"un bottone rosso e un bottone verde che fanno esattamente la stessa cosa. TOP"_ — unanswered. 🔴 **Marketing is blocked on Campaign fields owed by Aurel Mrruku with no date** (also [OI-250](notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md), 11–15 reminders confirmed).
  🔴 **New: [OI-286](notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md)** — a Lead update threw in UAT at 14:43:05Z; `LeadConversionTriggerHandler.afterUpdate:33` inserts a follow-up Task unguarded, so **a user without Task access gets the whole Lead edit rolled back**.
  🟢 Rexhina Hysi's `42602a8` adds exactly those Task permissions 1 h 21 min later — ⚠ **correlation, not confirmed cause**, and **unmerged**.
  🔴🔑 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a thirteenth night — and the suspect predicate spread.** `9512ee0` makes an order with no tranches read `Incassato` when every line is `Mexal_Payment_Status__c = PAID`,
  i.e. **the conclusion of the chain this row calls wrong now sets an order-level state**, and ~15,000–30,000 historical lines will get theirs from it on load. Nothing cites OI-212; no Apex test.
  🔴 **`DevMain` did not move** — still `ebc2c5b`, last night's own commit. **6 commits today, all on personal branches, no PRs**: 3 by Anita Aga (`DevAnita22`), 3 by Rexhina Hysi (`Devmain_LeadChecks`).
  ⚠ **Fathom returned nothing a twenty-fourth run** (one meeting, another client) · the canvas **unchanged since 20.08.2026, 64 days** · `#tproj-pienissimo` **silent** ·
  ⚠ **no reply to any nightly report — thirty-three nights.** 🔴 **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) unmoved a second day** — nobody replied to Elisa Migliano, the question to the client is unasked, and
  🔑 the call spent six minutes on `categoria` values **in the other registry** without anyone connecting the two. 🔴 **`SAL-12` uncited for a sixth session.** 🔴 **Zoho unasked a seventh run**, now against a plan both sides have put in writing.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **287**.
  — [trace](notes/traces/Source%20trace%202026-10-23%20nightly.md)

- 🟢🔑 **2026-10-22 — the migration moved from design to data, and the import key turned out not to be unique on its own.** Nightly sweep,
  watermark 2026-10-21T22:00Z. **One new client call, 00:40:19** — [Check Excel Migrazione](notes/meetings/2026-10-22%20Check%20Excel%20Migrazione.md)
  (15:00 CEST, Fabrizio Paganelli alone for Pienissimo), drilled from the full raw transcript. He walked his populated spreadsheet line by line, and
  🟢 **the scope question [OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md) has carried since 15/10 is answered: the extract starts 1 January 2024.**
  **Exclusion rules agreed**: rows with empty order keys dropped · all invoices and scadenzari imported anyway · tranche date = invoice date · payment condition forced to `12`
  · missing agent → existing code `610` · **credit notes excluded** to a later phase · ~1,000 `SW` platform lines deleted.
  🔴🔑 **[OI-275](notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md) — the four-part key repeats across customers**, because invoices issued without an order leave all four fields empty.
  **Both repairs were refused** (customer code can't join the line-level key; inventing numbers breaks the later invoice match) and 🟢 **it is fixed by excluding the rows** — so
  🔑 **the key's uniqueness now lives in the client's spreadsheet, not in the system**, with nothing detecting a violation if a later extract omits the filter.
  🔴 **New: [OI-283](notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md)** — a tutor who generates the PDF and then spots a missing discount cannot add it;
  `Gestisci Prodotti` does add and delete, **not edit**, confirmed in the room — and ⚠ **the client declined to say what the right behaviour is**, so the requirement is still unstated.
  🔴 **New: [OI-284](notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md)** — orders must carry listino, sconto and netto into Mexal,
  the Mexal fields are unnamed, and **the two sides disagree in the open**: Aurel Mrruku wants net + list with the discount derived (rounding), Fabrizio Paganelli wants percentages.
  🟢 **A client call is requested for Monday 26 October** and ⚠ **no hour is fixed**. 🔴 **`SAL-12` is uncited for a fifth session.**
  🟢🔑 **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md): the picklist workbook arrived after thirteen sweeps** — Elisa Migliano, 07:42:18Z,
  `Mappatura_Categorie_Sottocategorie_Origine Lead_Tipologiattività.xlsx` — and 🔴 **ROMI cannot use it**: Elena Spini in DM, _"quel file fa cagare quindi capire che vogliono"_.
  **The blocking step is now a question to the client**, owned by Aurel Mrruku, unanswered. ⚠ Still an attachment, not a Drive file.
  🟡 **[OI-276](notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md) has a second, competing mechanism** — an `old` flag on the real edizione instead of dummy editions; the client did not engage and
  **neither was withdrawn** · and a new precondition: **every product must be activated before the load**, with ⚠ nobody saying who reverses it. **Fourth migration-only condition with no owner for its removal.**
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a twelfth night**, and the call restated the collection chain through it with the client agreeing it aloud.
  🔴 **[OI-267](notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md) unbuilt**; ⚠ **[OI-274](notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md) was not mentioned once** the day after it was escalated to ROMI.
  🟢 **`DevMain` moved `228be1d` → `653f8e2`**, 4 commits, **all by Aurel Mrruku, no PRs** — the four-part key, the product page and layouts; 4 more commits unmerged on `DevAnita22` and `Devmain_LeadChecks`.
  ⚠ **Fathom returned nothing a twenty-third run** · the canvas **unchanged since 20.08.2026, 63 days** · `#tproj-pienissimo` **silent** · the marketing DM **silent a second day** ·
  ⚠ **no reply to any nightly report — thirty-two nights.** 🟢 `DTT_SHR_Mappatura_form_handler_campi_v3.xlsx` is **classified at last: another client** (Pardot form handlers, brands EL/SHR/WL/LBT/DTT).
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **285**.
  — [trace](notes/traces/Source%20trace%202026-10-22%20nightly.md)

- 🟡 **2026-10-22: the product page is done in UAT, not in Prod.** Description
  fixed: full Mexal name plus extended description, no longer the truncated
  tail. New _"Classificazione statistica prodotti"_ section with categoria,
  livelli 0–6 and a new `Gruppo_Merceologico__c` synced from Mexal
  ([OI-279](notes/items/OI-279%20The%20tutor%20account%20creation%20screen%20must%20be%20simplified.md)).
  ⚠ A partial permission-set deploy wiped UAT `Full_Permission` for a few
  minutes. It was restored; see JOURNAL.
- 🟡 **2026-10-22: the four-part Mexal order key is built and in UAT, not in Prod.**
  [OI-275](notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md):
  new `Order.Mexal_Document_Date__c`, set at send time. `ID_Ordine_Mexal__c` is
  now `sigla+serie+numero+aaaammgg` and stays empty without a date, and the
  invoice-line import matches on `data_ordine`. ⚠ Prod has no invoice stack at
  all, so the key ships with it. 🟢 The UAT data is fixed: the 29 orders were
  backfilled and the 520 invoices re-imported with 0 errors.
- 🟢🔑 **2026-10-21 — the go-live was agreed at 16 November, the whole migration was designed end to end, and the blocker nobody had raised surfaced in the same room.** Nightly sweep,
  watermark 2026-10-20T22:00Z. **4 hours 43 minutes of client call in one day**, both drilled from full raw transcripts:
  [Check Dati Migrazione e OP](notes/meetings/2026-10-21%20Check%20Dati%20Migrazione%20e%20OP.md) (10:01 CEST, **02:46:16**, the longest session in the project record — Fabrizio Paganelli,
  Elisa Migliano and Sabatino Rinaldi for Pienissimo) and [Tema Migrazione](notes/meetings/2026-10-21%20Tema%20Migrazione.md) (14:31 CEST, **01:57:34**).
  🟢🔑 **[OI-268](notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md) is settled: 16 November, agreed by both sides in the room.** The two things ROMI
  internally refused are both gone — 🟢 **the weekend migration** (_"cerchiamo di non lasciare mai le immigrazioni e i deploy in weekend"_, undefended) and 🟢 **the operational freeze the
  client had refused outright**, which is what unblocked the date: a **two-phase import** separates the release from the order migration, _"Dividiamo le tematiche … e così siamo tranquilli e non
  ci fermiamo manco un giorno, manco un secondo"_ — Fabrizio Paganelli, _"Se è così va bene. Per me va bene."_ **Agreed calendar: technical release ~9 Nov · Zoho invoicing 9–12 Nov with the
  first import in parallel · second extract Fri 13 Nov 09:00 · Salesforce live Mon 16 Nov 09:00**, all four principals on duty with a 10-minute response undertaking.
  ⚠ **No contingency day** — Aurel Mrruku asked for Friday 13 _and_ Monday 16 as freeze days and did not get them. ⚠ **ROMI's written reply exists and is not in this mailbox** (sent from
  `e.spini@romicompany.com`), so the acceptance in evidence is verbal. 🟢 **The register was moved** — `go_live: 2026-11-16` in the YAML, `CTX-02` and both prose documents, nine places;
  🔑 **the OI-124 rule's condition is now met** (the proposal is no longer awaiting a reply) and **the Italian wording needs a human's eye.**
  🔴🔑 **The blocker: [OI-274](notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md) — ~1,000 paid, unused tickets have no path into Salesforce.** A bulk import
  creates no Asset, no asset state and no marketing link, because all three come from the quote-acceptance automation, and the edizione binding derives from the order creation date.
  🔑 **It was never in scope and both sides said so** — _"portare i biglietti da Zo[ho] in Sales Force? Mai"_ · _"c'è tanto di documento, di email … in cui si è parlato di migrazione solo di
  queste cose"_ — and 🔴 **Sabatino Rinaldi, called in mid-call, put it on ROMI**: _"non è possibile arriva a sto punto dove non ci siam posti prima sto problema … mi aspetto da parte vostra
  dovete portarci una soluzione."_ ⚠ **No ruling on whose omission it was, and nobody called it a CR.** 🔑 He also offered **`Pienissimo 360`**, a client platform that **appears in no project
  record**, as an API route in.
  🟢🔑 **The afternoon produced the first end-to-end migration design this project has had.** Import key = `sigla` + `serie` + `numero documento` + **`data ordine`**
  ([OI-275](notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md); Mexal restarts numbering yearly, and Kreosoft confirmed the field mid-call in 9 minutes) ·
  **Mexal transmission blocked for the import** with the Mexal key stored instead — 🟢 **the bypass [OI-267](notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
  was waiting for** · **editions matched on invoice date**, not order date · **dummy "Pippo"/"Import" editions** carry the history and their tickets are mass-deleted
  ([OI-276](notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md)) · **Performance Plus contract automation bypassed**
  ([OI-280](notes/items/OI-280%20Performance%20Plus%20contract%20generation%20must%20be%20bypassed%20for%20migrated%20orders.md)) · fields cut to the minimum, **net price only, no payment status**
  ([OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)). 🟢 **Pienissimo Live 2026 leaves Salesforce entirely** — its edizione will not be created
  and the 23–26 November event runs on Zoho. 🔴 **None of it is built**; 2–4 days in UAT alone, against a first import on ~9 November.
  🔴 **And it all runs through [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md), unchanged an eleventh night.** The payment status was deliberately removed from
  the client's extract because the scadenzario supplies it, so Salesforce will derive the collection state of **~15,000–30,000 historical article lines** through the predicate this record calls
  wrong — and ⚠ **the `P` convention was restated unchanged, to the client, uncontradicted.** The Asset state, i.e. whether a customer is handed a ticket, derives from the same chain.
  🔴 **The Zoho gap is now a joint plan, not a proposal**: invoicing on Zoho to 12 November against a 31 October expiry — **12 days** — plus **Pienissimo Live ticketed from Zoho three weeks
  past expiry**, and the migration extract itself pulled from Zoho on 12–13 November. ⚠ **Zoho was not named once in 4h43 of client call** ([the risk](notes/risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md)) — **fifth run the question is unasked.**
  🟢 **Settled and built**: [OI-261](notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md) — the four `natura` values on the record in the client's words (`BO`/`NO` only on a
  standard sale), 🔑 **Aurel Mrruku had it backwards in the room and was corrected**, which independently confirms the deployed `Solo_Bundle__c` filter ·
  [OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md) — full column set stated, **editability settled** (nothing editable in a bundle,
  **list price locked** on a standard sale), and `4a5a4a0` shipped the discount with **370 lines of LWC jest** · 🟢 **[OI-260](notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)
  resolved** — missing field-level permissions, **not** the `QuotePdfController` redeploy the 19/10 record suspected and **not** the bad products OI-261 suspected; ⚠ nobody told the client.
  🟢 **The Anticipay 404 mails are expected UAT behaviour** — the call is redirected at the client's own database to save credits, so an unknown VAT always 404s. **Four such mails in two days**;
  anyone reading only the subject lines would log a live outage.
  🔴 **New scope**: [OI-277](notes/items/OI-277%20A%20read-only%20Mandato%20RID%20field%20is%20required%20on%20the%20account.md) (read-only `Mandato RID`, Mexal field names supplied by Kreosoft) ·
  [OI-278](notes/items/OI-278%20The%20account%20layout%20omits%20the%20legal%20representative%20data.md) (fields exist, not on the page; **client suspended it pending their lawyer**) ·
  [OI-279](notes/items/OI-279%20The%20tutor%20account%20creation%20screen%20must%20be%20simplified.md) (nine layout changes) ·
  [OI-281](notes/items/OI-281%20Tutors%20must%20use%20Aggiorna%20Anticipay%20when%20creating%20an%20account.md) (a tutor can send a contract carrying a made-up company name — 🔴 **three technical controls
  considered, all three dropped, control delivered by training alone**) · [OI-282](notes/items/OI-282%20The%20client%20is%20owed%20a%20technical%20integration%20document.md) (a technical document, no date or scope).
  🟢 **`DevMain` moved `25629af` → `228be1d`**: 4 commits, **PR #107 merged** plus #105 and #106 — the BB/NB filter and the line discount. ⚠ **Nothing was built for OI-212, OI-267 or OI-274.**
  ⚠ **Row #267 was missing from both trackers entirely** — written by a human commit outside the nightly run on 20/10 while rows #268–#273 cite it; **backfilled this run.**
  ⚠ **Fathom returned nothing a twenty-second run** (one meeting, another client) · the canvas **static eleven weeks** · `#tproj-pienissimo` **silent** · the marketing DM **silent** ·
  ⚠ **no reply to any nightly report — thirty-one nights.** ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **283**.
  — [trace](notes/traces/Source%20trace%202026-10-21%20nightly.md)

- 🔴🔑 **2026-10-20 — the client sent their own go-live calendar, proposing 16 November, and it keeps invoicing on Zoho for thirteen days after the contract expires.** Nightly sweep,
  watermark 2026-10-19T22:00Z. 🔑 **The client proposed the date this time** — [OI-268](notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md),
  Sabatino Rinaldi to Elena Spini 11:31 CEST, forwarded to Aurel Mrruku with one word, _"FYI"_: migration across the **13–15 November weekend**, production released **16 November**,
  and _"fino al 13 novembre … la fatturazione resta su Zoho e Mexal"_. 🔴 **Zoho expires 31 October.** The gap goes from −2 days to **−16**, and
  🔑 **this is the first time Zoho appears in a go-live plan from either side** — written there by the client, apparently unaware
  ([the risk](notes/risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md)). ⚠ Their own rationale names **1 December**, not 16 November, and
  **Pienissimo Live runs 24–26 November**, after the date they propose. 🔴 **ROMI has not answered.** Elena Spini said in the 17:01 call _"entro sera manderò una risposta"_,
  then at 19:33 asked the group for feedback first: _"vorrei mandare una risposta asap domani mattina"_. Internally all three refused the weekend within nine minutes
  (_"io non ci sono nei weekend"_ · _"per 2 dati del cavolo mo il weekend?"_ · _"io non voglio esserci"_) and 🔴 **the PM declined the proposed go-live day itself** —
  _"io non ci sono il 16"_, 16–18 November. The counter is **a 9 November release**, because migration and the manual steps force it: 🟢 _"il rilascio in produzione si può fare
  molto prima … io lo faccio anche domani"_. **So three dates are on the table and none is agreed** — and the only one inside the Zoho contract is the register's own
  **21 October, which is tomorrow**. 🔴 [OI-243](notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md) **is superseded**; its 27 October Go/No-Go
  **has lapsed unmentioned by both sides**. 🔴 **The register was not moved** — the OI-124 rule holds with the proposer reversed — but the **22 October trigger now has
  client-side written proof behind it** and is a human's call, due now.
  🟢🔑 **The 20/10 internal call settled six build items in 29 minutes** — [2026-10-20 Follow-up Interno](notes/meetings/2026-10-20%20Follow-up%20Interno.md),
  Aurel Mrruku and Elena Spini, no client, full raw transcript. **[OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  has a design at last**: the line discount is built _"come abbiamo fatto per la parte bundle e performance plus. Stessa logica"_ — the unit price carries the discounted price.
  🔴 **But `SAL-12` still reads _"no discretionary discounts"_, `status: agreed`, and neither party has cited it in any of the three sessions where the discount was asked for.**
  · **[OI-263](notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md) decided and built in 62 minutes** — `Mark Current Stage` becomes a custom
  `Cambia stato` on both paths (`750978a`) · **[OI-266](notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md) was never a regression** —
  the auto-refresh only ever covered PDF generation, _"l'ho pensato io"_; fixed in `bac9f6f` with **143 lines of LWC jest** ·
  **[OI-242](notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md) confirmed in writing**, and 🟢 **the client took
  post-event reconciliation themselves**.
  🔴🔑 **Two pieces of scope grew and neither was called a change request to the client.**
  [OI-250](notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md): **11 interval fields became 15**, with templates now
  _"completamente personalizzabili"_, and ⚠ **the permissions go in by hand in production and are then overwritten** · new
  **[OI-269](notes/items/OI-269%20Event%20communications%20must%20be%20differentiated%20by%20ticket%20type.md)**: communications per ticket type, _"per noi è un requisito"_ —
  🔴 **and the Asset carries no ticket type**, _"che nessuno l'ha detto"_; Elena Spini could not establish what the requirement even asks: _"cioè che requisito è?"_
  🟡 **[OI-259](notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)'s scope is settled at four values** and
  🔑 Aurel Mrruku called it a CR in the room — _"digli che è una CR"_ — 🔴 **but the build that shipped 4½ hours earlier (`baa8597`) covers one**, and ⚠ **which four is
  never stated**; the field has ten values.
  🟢🔑 **[OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)'s field spec was sent** at 16:28:41Z —
  `Tracciato migrazione ordini Mexal - Salesforce.xlsx`, on the day re-promised, four days late against the original. 🔴 **But nothing can be loaded**:
  [OI-267](notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md) is unchanged and gating, and
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) is unchanged a tenth night** — with 🔑 **both parties now committed in
  writing** to deriving Fatturazione and Scadenzario through it: _"in base al numero ordine saranno aggiornati anche i dati di Fatturazione e Scadenzario"_. **The rehearsal
  is tomorrow at 10:00**, and Elena Spini warns it is wider than migration.
  🟢 **The 10:20Z Mexal and Anticipay error mails are Aurel Mrruku's own tests, not a failure** — _"sto ricevendo 404. Testa azienda non trovata"_ — and 🟢 **the notification
  path is confirmed working**, which Elena Spini did not know: _"non sapevo se effettivamente funzionava"_.
  🔴 **Also new**: [OI-270](notes/items/OI-270%20The%20client%20wants%20a%20test%20company%20created%20in%20production.md) (a test company **in production**, and ⚠ nobody has
  asked whether its fake orders would reach live Mexal) · [OI-271](notes/items/OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md) (**WhatsApp will not
  connect** — the number sits on a part-blocked user — on the same day the client took ownership of configuring WhatsApp messages; ⚠ **no register row covers WhatsApp at
  all**) · [OI-272](notes/items/OI-272%20A%20standard%20contract%20expiry%20alert%20rule%20is%20requested.md) (contract-expiry alerts; 🟢 **and a clean client pass on
  Performance Plus**) · [OI-273](notes/items/OI-273%20How%20the%20event%20date%20fields%20must%20be%20filled%20for%20multi-day%20events%20is%20unanswered.md) (the multi-day
  date fields — ROMI has the answer and has not sent it).
  🟡 **[OI-246](notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md): the client asked ROMI back in for Friday 23/10** —
  thirty hours after sending them away — and 🟢 **undertook to send a written summary of their review**. ⚠ Unanswered; no hour given.
  🟢 **`DevMain` moved, to `25629af`, but only in the knowledge layer** — 🔑 **and a human wrote it**: Aurel Mrruku committed OI-244, OI-267 and a JOURNAL entry himself at
  18:29 CEST. **Anita Aga's seven commits are all unmerged** across `DevAnita19`/`DevAnita20`, **no PRs**. ⚠ **Nothing was built for the discount design.**
  🔑 **A Fase 2 scoping draft exists, authored by a `Claudio`, unshared, and still carrying 21 October as the go-live** — Elena Spini: _"praticamente gli costerà come lo
  stesso progetto che non vorranno mai"_. ⚠ Aurel Mrruku's two unanswered points on it: **45 days is far too little**, and **maintenance is unscoped**.
  🔴 **He also put the marketing failure on the record**: _"L'abbiamo gestito malissimo la parte di marketing … abbiamo fatto lo stesso errore sull'API … abbiamo buttato via
  del tempo prezioso."_ ⚠ An internal flow review with Elena Spini, Anita Aga and Rexhina Hysi was **proposed and not scheduled**.
  ⚠ **Fathom returned nothing a twenty-first run** · the canvas **static ten weeks** · `#tproj-pienissimo` **silent** · ⚠ **no reply to any nightly report — thirty nights.**
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **274**.
  — [trace](notes/traces/Source%20trace%202026-10-20%20nightly.md)

- 🟡🔑 **2026-10-19 — the commercial lead finally got into Salesforce, found ten defects in 01:45 with no developer in the room, and the client sent ROMI away for the rest of the key-user test week.** Nightly sweep,
  watermark 2026-10-16T22:00Z, **three days** covering the weekend. **One client session of 01:45:49** — [Test UAT Commerciali](notes/meetings/2026-10-19%20Test%20UAT%20Commerciali.md),
  the third full raw transcript in five days — and 🟢 **`DevMain` moved for the first time in four days**: **6 commits, 4 PRs merged**,
  **`73a9d59` → `926195c`**. Build claims are repository arithmetic against that head; no org was opened.
  🟢🔑 **[OI-240](notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md) is answered.**
  Elena Spini created the user before the call, Marco Montesi was in by `00:23:10` after **two password resets that never
  arrived**, and he was walked from lead creation through the Anticipay P.IVA check, stages, tasks, non-qualified reasons,
  conversion into Account + Referente + Opportunity, quote, products and tranches. 🔴 **But he holds System Administrator**,
  not the profile he will have — he forced a stage transition the commercial path refuses — and **the interim-profile question
  deferred on 15/10 now blocks from four directions** (OI-233, OI-240, OI-247, OI-250).
  🔴🔑 **The org is wired to Mexal production and the key users are in it with admin rights.** Elena Spini,
  with those fields editable on screen: _"siamo collegati con l'ambiente di M[ex]al di produzione"_ — **one verbal warning,
  given once, to someone who was simultaneously on another call**
  ([the risk](notes/risks/Risk%20-%20client%20key%20users%20test%20with%20admin%20rights%20against%20Mexal%20production.md)).
  Sabatino Rinaldi was promised the same profile ([OI-262](notes/items/OI-262%20Sabatino%20Rinaldi%20needs%20a%20Salesforce%20user.md)).
  🔑 **Aurel Mrruku was invited and did not attend**, which shaped everything: all ten findings reached the build through
  Elena Spini's screenshots, and when `Genera PDF` failed live she could not even read the error —
  _"purtroppo arrivano tutte le mail ad Aurel"_ — and her message to him went unanswered.
  🔴 **New defects: [OI-260](notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)**
  (the quote PDF returned _"errore di server interno"_ in front of four client people; it worked hours earlier; `#102` had
  redeployed `QuotePdfController` at 12:35 and the session opened at 15:01 — **the exception has still not been read**) ·
  **[OI-261](notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)** (Aurel Mrruku's test article
  codes survived the Mexal import and bundle-only articles are selectable on a normal order — 🟢 though Fabrizio Paganelli
  reading the flags off the screen **corroborates OI-251's design exactly**) ·
  **[OI-265](notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md)**
  (_"i campi Categoria e Sottocategoria non sono aggiornati"_ by mail ten minutes after the call; Elena Spini replied with a
  screenshot of the values and **he did not answer** — 🔴 **the cost of the picklist workbook being a mail attachment only for
  ten sweeps: neither party can point at a shared copy**) ·
  **[OI-263](notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md)** ·
  **[OI-264](notes/items/OI-264%20The%20quote%20expiry%20reminder%20email%20copy%20is%20a%20placeholder.md)** ·
  **[OI-266](notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md)**.
  🟢 **Three lead-qualification changes agreed in the room**:
  [OI-257](notes/items/OI-257%20Standard%20sector%20picklist%20values%20must%20be%20removed.md) (stock sector values deleted,
  unanimous) · [OI-258](notes/items/OI-258%20Leads%20from%20a%20communication%20agency%20must%20be%20blacklisted%20automatically.md)
  (`Agenzia di comunicazione` is a **deliberate trap** in the public forms and must auto-blacklist — 🔑 the exit reason may
  already exist as the register's `"SW House, Ag. Marketing, Web Agency"`, and nobody compared them) ·
  [OI-259](notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)
  (mandatory `Motivazione` on `non interessato`; **scope undecided**).
  🔴🔑 **Two findings conflict with signable text and both are conflicts, not decisions.** `SAL-12` reads _"Tutors on fixed
  price list, no discretionary discounts"_, `status: agreed`, while the client asked for a **tutor-operated line discount**
  ([OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)) —
  **neither party cited it**; and `DM-07` already specifies a competitor list where **ROMI advised free text instead**
  (OI-259). A human must rule both; the register carries only `tracked_by` additions.
  🟢🔑 **`DevMain` moved and it moved the right things.** `#102` landed **OI-207's `Totale_Listino__c` and `Sconto_Totale__c`**
  (four nights outside the branch, ended) · `#103` **OI-214's `Default_Agent_Username__c`** · `#104` **OI-163's gating
  duplicate-rule and conversion work, in the integration branch for the first time** · `#101` the Azienda flexipage and the
  tranche LWC. 🔴 But at 15:01 Fabrizio Paganelli still reported the quote lines missing sconto, unità di misura, listino and
  netto, and 🔑 **he is out of patience**: _"a me mi fanno incazzare perché vi dico le cose … l'avevamo già affrontata, doveva
  essere a posto"_ — **first recorded client frustration at re-raising a build item**, about the row they accepted into
  frozen Fase 1 three days earlier.
  🟢🔑 **The OI-100/OI-163 contradiction reported on 16/10 is withdrawn.** Rexhina Hysi resolved it herself before the merge:
  both notes carry a `2026-10-19` section stating a fresh retrieve and naming the paragraph it supersedes, and `origin/DevMain`
  confirms **`Allow` + `Report` on all three rules** — report-only, three ways. **No human ruling needed.** 🔴 Though **four
  conversion rulings in four days by one person**, each superseding the last, are **in no register row and in neither prose
  document** — and the merge-or-create behaviour the client accepted on 24/09 was reversed, restored and reversed again
  without being told.
  🟡 **[OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md): the meeting
  is booked for Wednesday 21/10, confirmed by the client in writing** — 🔴 **and the field spec is four days late.** Elena
  Spini promised it to Fabrizio Paganelli for 20/10, then quoted the undertaking back at Aurel Mrruku in DM; his answer:
  _"ciao, si me lo sono dimenticato"_. 🟢 He carried it to the dev group at 18:05 CEST, **the first time it has been assigned
  to more than one person**. ⚠ He also scoped the ask down usefully — **invoiced orders only, as sales history**.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md) unchanged a ninth night**
  — `DevMain` moved, this file was in none of it — and it is now **two days from a migration rehearsal that would derive
  `incassato` for ~10,000 historical orders through it.**
  🔴 **[OI-246](notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md): the client
  sent ROMI away.** Sabatino Rinaldi: _"non ce lo diamo il meeting questa settimana … dacci il tempo di usarla"_ — so
  **20–23/10 runs client-internal with nobody from ROMI present**, their own review is **Friday 23/10**, and anything found
  then has the weekend before training opens on 26/10. 🔑 **Train-the-trainer changed hands without being assigned**:
  Fabrizio Paganelli takes it himself for 20/10 — ⚠ **having not yet tested the bundle-and-tranche path he will teach.**
  ⚠ Elisa Migliano is still on his login; her own access is unverified.
  🟡 **[OI-254](notes/items/OI-254%20Creating%20a%20Referente%20and%20an%20Account%20failed%20for%20the%20client.md): explained,
  without the error ever being read.** A Referente with no Account is **expected behaviour** and the room chose to keep it;
  the blank agente/classificatore/rete/zona fields inherit from the creating user, whose agent data was unset. 🟢 `10fa31e`
  (Anita Aga, `DevAnita19`, **57 minutes after the session ended**) builds that inheritance — 🔴 unmerged, no PR, no tests.
  🔴 **The four screenshots were still never opened**, and **no error text exists in any source.**
  ⚠ **Four client people sat through 01:45 and the go-live date was never mentioned** — not 2 November, not 21 October, not by
  the objector ([OI-243](notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md)). 🔴 **The register was
  deliberately not moved a fourth night** — but the signed date is **21 October**, so **from 22 October it states a go-live
  that demonstrably has not happened.** ⚠ Nothing on Zoho after 31/10, in a session that spent fifteen minutes extracting
  historical orders from Mexal · 🔴 **`SAL-20` unanswered a sixth night**
  ([OI-227](notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)),
  never mentioned in a commercial-flow session · 🔑 **Marco Montesi owed OI-214's agent code for twelve days, was in the room,
  and nobody asked him** · 🔴 **Fathom returned nothing at all** — a widened probe returns only the 15/10 247 meeting, so
  **the window is genuinely empty of every meeting**, Pienissimo's own 01:45 session included: **twentieth run with no
  Pienissimo meeting** · the canvas **static ten weeks** · `#tproj-pienissimo` **silent** · ⚠ the dev group carried **one**
  human message and **still no reply to any nightly report — twenty-nine nights.**
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **267**.
  — [trace](notes/traces/Source%20trace%202026-10-19%20nightly.md)

- 🟡🔑 **2026-10-16 — the marketing half of the ticket chain ran end to end in production, the client approved the check-in API, and new build scope was agreed the morning after the freeze.** Nightly sweep,
  watermark 2026-10-15T22:00Z. **One client session of 02:26:15** — [UAT Flussi MKT Biglietti](notes/meetings/2026-10-16%20UAT%20Flussi%20MKT%20Biglietti.md),
  the second full raw transcript in two days — **3 commits, all outside `DevMain`**, **0 PRs merged**, and
  **`DevMain` has not moved in 48 hours**: it stands at **`73a9d59`**, this procedure's own 15/10 commit.
  Build claims are repository arithmetic against that head.
  🟢🔑 **[OI-161](notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)
  broke open after seven days of silence.** Andrea Parmeggiani, **16/10 07:37:42Z**: _"Si ho fatto un test e
  confermo che potete portare in produzione."_ Aurel Mrruku found **two** successful calls in the logs —
  Postman at ~18:00 and the real app at 22:54 on 15/10, the second correctly reporting the ticket already
  checked in. 🟢 **Fabrizio Paganelli's corridor escalation is what moved it** — _"guantoni da box"_ worked
  in a day where two mails over eight days had not. 🔴 **But the Prod move is undone and unowned**, the
  campaign-date validity check is still unbuilt, and the **QR credential rotation is in its tenth day** —
  now with production credentials due to follow the same path.
  🟢🔑 **The marketing flow works.** Invitation → nomination → **PDF with QR**, in **production with fake
  data** (Marketing Cloud is only testable there). Sabatino Rinaldi received it, nominated Matteo Distaso
  and Rebecca Marmo, and the ticket arrived in about a minute.
  🔴🔑 **The client reopened two closed logics and won one of them.**
  [OI-242](notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md):
  **both `accetta` and `rifiuta` go in the invitation mail, pointing at the same landing page** — against
  ROMI's advice, stated three times. Matteo Distaso's reason is on the record (_"sono pigri … ci troviamo le
  sale vuote"_); so is Aurel Mrruku's objection (_"per sbaglio hai fatto rinuncia, hai già spaccato tutto"_),
  and Elena Spini conceded: _"alziamo le mani"_. 🟢 The concession back is a **double-confirm pop-up**, which
  Matteo Distaso himself asked for. 🔴 **The recovery path went to Fase 2 in the same session**
  ([OI-253](notes/items/OI-253%20Restoring%20a%20ticket%20after%20an%20accidental%20rinuncia%20is%20Fase%202.md)) —
  so a one-click irreversible customer-facing action ships in Fase 1 and the undo does not, and **nobody in
  the room connected the two decisions**. ⚠ Two of Aurel Mrruku's four consequences were raised again and
  ignored again.
  🔴🔑 **New build scope, one day after the freeze: [OI-250](notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md).**
  The flow has **one** wait interval for all 11 reminders; Rebecca Marmo calculates a different gap before
  each one by hand, against the calendar (_"il sabato preferisco non inviare comunicazioni"_). Agreed shape:
  **up to 11 interval fields on the Edizione, in days, a blank field stopping the sequence.** 🔴 An 11-field
  schema change plus a journey rebuild plus an unresolved permission question — and **the freeze was named by
  nobody**. Elena Spini made the process objection without invoking it: _"questa cosa dei weight è uscita al
  16 di ottobre"_. ⚠ Not decided: it waits on the client's own 15:00 internal meeting, whose outcome is in no
  source. ⚠ Both sides believe they wrote the logic down; **neither mail is in this repository.**
  🟢 **New: [OI-251](notes/items/OI-251%20ODB%20Live%20streaming%20must%20not%20generate%20a%20ticket.md)** —
  ODB Live is streaming-only, so its Mexal article code will be flagged **no ticket**; the existing
  _"genera biglietto sì/no"_ design already covers it and **Fabrizio Paganelli took the registry change**.
  🔑 He also raised the one real objection — no ticket means no QR, no scan and **no attendance record**,
  so 2028 would be indistinguishable from 2027. The answer is **Zoom**, which rests on
  [OI-255](notes/items/OI-255%20The%20Salesforce%20to%20Zoom%20connector%20is%20unverified.md): no connector
  named, subscription tier unknown, no owner, and a **pre-contract claim attributed to Andrea Galotto** is
  load-bearing. ⚠ Sabatino Rinaldi described Zoom pulling contacts **out** of the CRM — the opposite
  direction from the one the attendance answer needs, and nobody separated them.
  🔴 **New: [OI-254](notes/items/OI-254%20Creating%20a%20Referente%20and%20an%20Account%20failed%20for%20the%20client.md)**
  — Fabrizio Paganelli, 15:07:59Z: _"Abbiamo provato a creare Referente e Account. Abbiamo avuto qualche
  problema"_, four screenshots, detail deferred to a call. **The first recorded attempt by the client
  unaided, and it failed** — three days before the key-user test week and the 19/10 walkthrough. Unanswered;
  the screenshots were **deliberately not opened** (inline client images, possible customer data).
  🟡 **[OI-214](notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md):
  the default agent was built, and it is a slot, not an answer.** `4eadae8` (Anita Aga, `DevAnita15`) adds
  `Default_Agent_Username__c` with graceful order-side fallback. 🔴 **Which code goes in it is still
  unnamed** — Marco Montesi, nine days. 🔴 And `createAccount` **throws** when it is unset, while the
  `Manual Steps` sheet's Prod column is blank on **all five** rows, unbroken since 09/10 — so in production a
  WooCommerce order for a new customer would fail outright.
  🟢 **[OI-83](notes/items/OI-83%20No%20phase%202%20estimate.md) moved for the first time since August** —
  Fase 2 estimate **aligned with Andrea Galotto on 15/10**, offer **per single activity**, 🔴 still unsent,
  while the freeze keeps pushing work into a phase with no commercial terms.
  🟢 **[OI-240](notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md): the
  walkthrough is booked** — _"Test UAT Commerciali"_, **Mon 19/10 15:00**, to `marco.m@` alone. ⚠ Nothing
  confirms the user exists, and _"primo accesso"_ falls on **the first day of the key-user test week he would
  be training people for**.
  🟡 **[OI-243](notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md): read, not
  accepted.** Sabatino Rinaldi in session — _"l'ho vista prima di entrare in call"_ — which is receipt from
  someone who is not the objector; **Fabrizio Paganelli was in the same call and said nothing about the
  date**, and the mail thread is still unanswered. 🔴 **The register was deliberately not moved a second
  night.**
  🟢 **[OI-246](notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)
  gained dates and ROMI wrote the objection down** — key-user tests **19–23/10**, training **26–30/10**,
  Go/No-Go **27/10**. 🔑 **So Go/No-Go falls on day two of a five-day training week**, and
  _"Fabrizio P. … è il primo a dire che forse per il 2 non ce la fanno"_ is now in a ROMI-side written
  source — ⚠ **still not in anything the client has received.**
  🔴 **[OI-227](notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md):
  the answer Elena Spini asked for by today did not come.** The DM carried 14 messages on 16/10, **all about
  LIFE365**; `SAL-20` appears nowhere. **Four messages in three days, none answered**, and the rewritten
  signable text stands going into the key-user week. ⚠ The YAML was left alone a **fifth** night — this time
  because there is nothing new to write, not because the dependency still holds.
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  unchanged an eighth night**, and 🔑 **the OI-244 field spec due from Aurel Mrruku yesterday evening is in
  no source** — so the migration rehearsal has not started and the broken predicate is still what it will
  run on.
  🔴 **[OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  outside `DevMain` a fourth night** — 🟢 though the client **accepted the three totals into Fase 1** in
  writing, so it is not at risk of deferral.
  🔴 **New: [OI-252](notes/items/OI-252%20The%20Food%20Marketing%20Festival%20needs%20its%20own%20journey%20template.md)**
  (the one event the standard flow does not fit — free and paid tickets, reactive funnels _"oggi per
  domani"_; a duplicable template whose **entry criteria must never change**; phase unruled) ·
  **[OI-256](notes/items/OI-256%20A%20test%20contact%20phone%20number%20did%20not%20reach%20the%20CRM.md)**
  (a real phone number silently absent; explained in the room as contact reuse, **never verified** — and the
  explanation means an entered number is **discarded**, which is nowhere written down).
  🔴🔑 **A developer wrote the knowledge layer on a feature branch, and the two notes contradict each other.**
  `05cdd3b` (Rexhina Hysi, `Devmain_LeadFix`) rewrites OI-100 and OI-163 with Aurel Mrruku's lead-conversion
  rulings and four sandbox deploy ids. **OI-100 ends saying duplicate `Alert` was re-enabled and that local
  metadata matches; OI-163 ends saying the rules are report-only** — and the **committed metadata is
  `Allow`/`Report` on all three rules**, i.e. report-only. 🔴 OI-163 is **gating**, a blocked conversion is a
  go-live path, and **none of it is in the vault** because the branch is not merged. **This sweep deliberately
  did not touch those two notes** — editing them in `DevMain` would collide with the authored text on her
  branch. A human must say which state is intended.
  ⚠ **Sabatino Rinaldi sat through 02:26 and [OI-241](notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)
  was never raised** — the instance move now blocks three rows · **Marco Montesi was invited and did not
  attend**, a second session · `#tproj-pienissimo` **broke six days of silence** with a full status post ·
  🔴 **Fathom returned nothing at all tonight** (a wider window returns the 15/10 247 meeting, so the tool
  responds) — **nineteenth run with no Pienissimo meeting**, on a day a 02:26 Pienissimo call was captured by
  Google · the canvas **static nine weeks** · 🟢 **the dev group broke twenty-five nights of silence** —
  three human messages, Aurel Mrruku specifying OI-250's field to Anita Aga in Albanian at 11:10 CEST, ⚠
  **but no reply to any nightly report.**
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **257**.
  — [trace](notes/traces/Source%20trace%202026-10-16%20nightly.md)

- 🔴🔑 **2026-10-15 — the go-live moved to 2 November, past the day Zoho dies, and the client had already said it cannot be met.** Nightly sweep,
  watermark 2026-10-14T22:00Z. **One client session of 01:17:40** — [Migrazione e Go-Live](notes/meetings/2026-10-15%20Migrazione%20e%20Go-Live.md),
  the first full raw transcript since August — **2 commits, both outside `DevMain`**, **0 PRs merged**, and
  **`DevMain` did not move at all**: it stands at **`544cbfd`**, which is this procedure's own 14/10 commit.
  Build claims are repository arithmetic against that head.
  🔴🔑 **[OI-243](notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md): go-live
  is now 02/11, Go/No-Go 27/10** — Elena Spini in writing at 17:35:47Z, into **the same thread** that
  carried the 6→21 October move, with `Pienissimo_Project Plan v3.pptx` matching. It comes with a
  **scope freeze**: only _"affinamenti minori o piccole correzioni puntuali"_, everything else to Fase 2 —
  🟢 for which ROMI **committed in writing to send an offer and plan**, a first ([OI-83](notes/items/OI-83%20No%20phase%202%20estimate.md)).
  🔴 **Two hours earlier Fabrizio Paganelli said twice, on the record, that 02/11 cannot be met** —
  _"non ce la facciamo a formare 7-8 persone … entro il 2 di novembre"_ — and **none of it is in the mail**
  ([OI-246](notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)).
  🔑 He can sign off **only** orders and invoicing, so the **27/10 Go/No-Go would be two people ruling on a
  third of the system**; Rebecca Marmo, Marco Montesi and Sabatino Rinaldi have no login.
  🔴 **The register was deliberately not moved** — [OI-124](notes/items/OI-124%20Go-live%20moved%20from%206%20to%2021%20October.md)'s
  own rule is that `REQUISITI.it.md` does not move on a proposal awaiting reply, and the mail is unanswered.
  🔴🔑 **New: [the Zoho gap](notes/risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md) — gating.**
  **Zoho CRM expires 31/10. Go-live is 02/11.** The dual-run overlap was 25 days, then 10, and is now
  **minus two**. The register still assumes _"~3 weeks"_. ⚠ **Zoho is named nowhere in the session and
  nowhere in the mail** — and the pending pipeline is re-keyed **out of Zoho by hand**
  ([OI-172](notes/items/OI-172%20Historical%20quotes%20and%20offers%20are%20not%20migrated.md)) while the real
  migration load runs **on go-live day**.
  🟢🔑 **Migration has a method for the first time, and a new source: [OI-244](notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).**
  The Zoho quote extractions are _"da mettere mani"_, so historical **orders come out of Mexal** as a
  spreadsheet instead. **Aurel Mrruku owes the Order + OrderLine field spec by 16/10 evening**; the client
  maps and populates it; state is **derived** by running the nightly reconciliation, not imported; it loads
  **twice** — UAT now, production on go-live day. ~51,000 order **lines** since 01/01/23, ~10,000/yr.
  🟢 Accounts and contacts are **already imported in UAT** from Mexal and refresh nightly.
  🔴 **But it rests on a disputed fact: [OI-245](notes/items/OI-245%20Whether%20a%20Mexal%20order%20survives%20invoicing%20is%20disputed.md).**
  Aurel Mrruku, citing Mirko Merendi **and an observed API symptom**, says an invoiced order is _"rasato
  via"_; Fabrizio Paganelli says the archive persists and only the front end loses it. ⚠ Both may hold —
  API surface versus database archive — but nobody said so, and the extraction OI-244 promises depends on
  it. 🔴 **The fourth uncoordinated ask now points at Mirko Merendi**, who has appeared in no source for
  five runs.
  🔴 **And OI-244 inherits [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  at volume.** Seventh night, byte-for-byte unchanged (`MexalScadenzarioSearchService.cls:205-207`, last
  touched 08/10 for an unrelated reason). Deriving `incassato` for ~10,000 historical orders a year through
  a predicate that reads an unpaid Ri.Ba. rate as paid, with OI-239 re-reading it 48 times a day, is a new
  and larger exposure. **Nobody has connected them.**
  🔴🔑 **[OI-227](notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)
  got worse: she has told the client it is built.** Elena Spini, DM 18:33:14 CEST: _"domani mi fai sapere se
  questa cosa c'è in UAT please? e se non c'è se la possiamo mettere domani **dato che me la sono venuta
  come fatta**"_. 🔑 Yesterday the PM did not know the build state; tonight she has **sold it as done** and
  asked for it to be built tomorrow — under the freeze announced the same evening. **Three messages in two
  days, no reply**, and in a 77-minute session with both of them present `SAL-20` was never mentioned.
  ⚠ The YAML was left alone a **fourth** night, and that reasoning expires tomorrow.
  🟢 **[OI-222](notes/items/OI-222%20The%20commercial%20mail%20and%20WhatsApp%20notification%20flows%20are%20unspecified.md)
  has a client-side ruling at last** — **Sabatino Rinaldi**, speaking for Marco Montesi: _"Rispondo io per
  Marco, questa non è una priorità."_ He confirmed only that the automation is **possible**; ⚠ Marco Montesi
  had not read the mail and is not in the room, and the reminder mail inside the agreed perimeter **is still
  waiting on his copy**, a fortnight on.
  🟢 **[OI-240](notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md) answered:
  Marco Montesi gets System Admin** as an interim, with Elena Spini walking him through the lead flow from
  Mon 19/10. 🔴 **The profile question is deferred, with a sound engineering reason** — permission sets are
  bound to fields and layouts that still change — but eighteen days out **everyone who touches the system is
  a System Admin**, and **three requirements now wait on profiles that do not exist**
  ([OI-186](notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)):
  OI-247, OI-233 and the training itself.
  🟢 **[OI-234](notes/items/OI-234%20Tranche%20invoicing%20when%20the%20customer%20changes%20legal%20entity%20mid-order.md)
  accepted into Fase 2 by the client** — _"Va bene, va bene"_. ⚠ Elena Spini undercut it herself seconds
  later: _"Anche Fabrizio mi dice va bene a tutto quello che gli dico. Anche lui stanco."_
  🔴 **New: [OI-247](notes/items/OI-247%20Only%20the%20responsabile%20commerciale%20may%20edit%20the%20provvigioni%20fields.md)**
  (the commission section editable by **Marco Montesi alone** — the control is **customer ownership**, not
  commission values; ⚠ undermined in the same breath by _"dopo Marco questa cosa qui non la fa"_) ·
  **[OI-248](notes/items/OI-248%20The%20Account%20agent%20and%20provvigioni%20fields%20are%20stale%20against%20the%20User%20record.md)**
  (the client found on screen that `codice agente`/`categoria provvigioni`/`zona` keep the **old** agent's
  values; 🟢 orders are unaffected — the build reads the User) ·
  **[OI-249](notes/items/OI-249%20An%20agent%20reassignment%20reaches%20Mexal%20only%20at%20the%20next%20order.md)**
  (an agent change reaches Mexal **only at the next order**; there is a create action and **no update
  action**, against bulk reassignment of customer books).
  ⚠ **The duplicate-agent-code problem resurfaced and dissolved without a decision**
  ([OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)) —
  the same agent carrying `01` in 2023 and `019` by 2025. Fabrizio Paganelli refused the
  take-the-latest fallback (_"con gli agenti non facciamo casino"_), then the nightly refresh was accepted as
  an answer it does not give. **No owner, no row of its own**, and ~10,000 orders a year are about to load
  carrying agent references.
  🔴 **[OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)'s
  three-totals build is still outside `DevMain`, a third night** — `Totale_Listino__c` and
  `Sconto_Totale__c` are absent from `origin/DevMain`, and tonight's `102c098` merged **`DevMain` into**
  `DevMainOpportunityWork`, which is traffic the wrong way.
  🔴 **[OI-161](notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md):
  Andrea Parmeggiani silent a seventh day.** Raised unprompted in the closing minute; 🟢 Fabrizio Paganelli
  will chase him **in person** — _"adesso mi metto i guantoni da box"_. QR rotation: ninth day.
  🔴 **[OI-226](notes/items/OI-226%20The%20gruppo%20merceologico%20stands%20in%20for%20the%20flag%20annullato%20only%20for%20the%20tests.md)'s
  revert window closed while nobody looked** — and ⚠ the Zoho objection that forced the workaround expires
  **two days before go-live**, so the decision gets easier exactly when it becomes a production change.
  🟢 **Of record, unprompted**: Aurel Mrruku is confident on flows — _"abbiamo fatto una decina di test, gli
  ordini sono stati creati in modo automatico"_ — and expects lead conversion and **permissions** to be the
  hard parts. **Marketing Cloud is in production** but held back from the client's autonomous tests.
  ⚠ A **UAT session for 16/10** will show the ticket and marketing flows to Marco Montesi, Rebecca Marmo and
  Sabatino Rinaldi · `Locali Salesforce.xlsx` **moved at 08:11Z** on the day migration was the agenda — a
  client workbook carrying **real customer data**, recorded as moved and deliberately not opened ·
  **Fathom is healthy and returned no Pienissimo meeting for an eighteenth run** · `#tproj-pienissimo`
  **silent a sixth day** · the canvas **static nine weeks** · `Campi Oggetti…xlsx`, `Flows & Objects.drawio`,
  the manual-steps sheet and `Testbook…v2_1.xlsx` all **did not move**.
  ⚠ **"Davide Stefani" recurs a second session**, with **"Carmine"/"Carmen Troiano"**, as on-screen agent
  examples; none has a person note and nothing says whether they are agents, contacts or test records.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **250**.
  🔴 **Twenty-five consecutive nightly reports with no human reply.**
  — [trace](notes/traces/Source%20trace%202026-10-15%20nightly.md)

- 🟡🔑 **2026-10-14 — the administration drove the whole commercial chain, and ROMI's own PM asked whether a signed-text requirement exists.** Nightly sweep,
  watermark 2026-10-13T22:00Z. **One client session of ~2h** — [the e2e](notes/meetings/2026-10-14%20UAT%20Test%20e2e.md),
  postponed from 12/10 — **4 commits**, **0 PRs merged**, and the first session in which
  **Elisa Migliano**, not Fabrizio Paganelli, held the screen. Build claims are repository
  arithmetic against `DevMain` **`29d1002`**.
  🔑🟢 **The money leg of the integration ran end to end for the first time.** One order
  (`OC 1023`, €20,000) → four deferred invoices in Mexal → invoice 10 for €5,000 against
  customer 50171 → **the scadenzario back into Salesforce** with amount, tranche and
  `non pagato` → a €5,000 collection registered → roll-up reconciling **ordinato 20,000 ·
  fatturato 5,000 · incassato 0 · da fatturare 15,000**. 🔴 **Twice in one session the data
  was only current because somebody pasted Apex into a console.**
  🔴🔑 **[OI-227](notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)
  is answered, and the answer is the opposite of a ruling.** At 17:14Z Elena Spini described
  the **as-is** to Marco Montesi as the **TASK** model — `Preventivo Inviato`, subtype
  `Da Ricontattare`, due next day — _the wording `96d77de` deleted from `REQUISITI.it.md`_.
  Then at 18:52Z she asked Aurel Mrruku **whether it exists at all**: _"questa parte ce
  l'abbiamo?"_, _"non ne abbiamo mai parlato perchè non è stata fatta o perchè non ne abbiamo
  avuto modo?"_ 🔑 **The PM does not know the build state of a requirement rewritten into the
  signable text nine days ago, and is telling the client the pre-rewrite version.** ⚠ Neither
  version has a client ruling — worse than the row first recorded. **No reply from Aurel
  Mrruku.**
  🟢 **[OI-222](notes/items/OI-222%20The%20commercial%20mail%20and%20WhatsApp%20notification%20flows%20are%20unspecified.md)
  answered after nine days, in the negative.** Only the invio/accettazione/firma preventivo
  mails are in scope; _"Ulteriori tipologie di e-mail o l'invio di messaggi WhatsApp
  all'interno del flusso Sales non sono stati previsti né mai definiti nelle specifiche
  concordate"_ — extra-perimetro. 🔴 **ROMI's ruling, not the client's**, his governance
  question is unanswered a tenth day, and the surviving reminder mail **waits on copy from
  Marco Montesi**.
  🟢🔑 **Three `Concordato`**: the quote must show **totale listino / sconto / netto** (PDF
  _and_ portal, all quote types) · a **renewal quote cannot be edited** — delete and recreate ·
  **renewals carry no system contract**, only the quote PDF. 🟢 The first was **built the same
  evening** — `8186816`, `Quote.Totale_Listino__c` + `Quote.Sconto_Totale__c` into the PDF,
  the community page and the layout. ⚠ **Not in `DevMain`**, and
  [OI-145](notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)'s invoice half is
  untouched.
  🔴 **New: [OI-238](notes/items/OI-238%20The%20tacit%20renewal%20path%20skips%20client%20acceptance%20and%20its%20approval%20workflow%20is%20undecided.md)
  — gating.** A Performance Plus tacit renewal needs no DocuSign and no customer approval: the
  tutor confirms internally and it becomes a billable order. **Driven live in the session.** The
  approval workflow was deferred to **Marco Montesi**, who now owes three answers.
  🔴 **New: [OI-239](notes/items/OI-239%20The%20Mexal%20scadenzario%20sync%20must%20run%20every%20half%20hour%20and%20nothing%20schedules%20it.md)
  — gating.** Agreed to run the sync **every half hour to an hour** (API limits read in Prod:
  3,360,000/month, 112,000/day, two calls a cycle). Owner is **`[Il gruppo]`**, nothing
  schedules it, and it inherits [OI-228](notes/items/OI-228%20The%20nightly%20schedulers%20have%20no%20run-as%20user%20and%20the%20first%20run%20is%20imminent.md)'s
  unresolved run-as user **48 times a day**.
  🔴 **New: [OI-241](notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)
  — and it settles a three-way contradiction.** Books and video courses are excluded
  _"temporaneamente poiché Sabatino non ha ancora trasferito tali ordini nell'istanza corretta
  di WooCommerce"_. 🔑 So the 09/10 _"left Salesforce"_ post, the 12/10 scope line and the
  13/10 test list were never in conflict — **the channel moved and the integration has not
  caught up**.
  🔴 **Three WooCommerce order paths are unexercised at once**: stage sales
  ([OI-101](notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md),
  named as missing in the session's closing minute), pacchetti tutor, and the above. 🔑 **All
  three are OI-214's agentless path**, whose gating question has therefore still never been run.
  🔴 **New: [OI-234](notes/items/OI-234%20Tranche%20invoicing%20when%20the%20customer%20changes%20legal%20entity%20mid-order.md)**
  (tranches part-invoiced to company A must continue on company B — Elena Spini proposes Fase 2,
  **the client has not accepted**) · **[OI-235](notes/items/OI-235%20A%20contract%20is%20linked%20to%20the%20account%20but%20hidden%20in%20the%20tab.md)**
  (the contract is linked and invisible, blamed on earlier-order volume — ⚠ a hypothesis, and
  migration lands next week) · **[OI-236](notes/items/OI-236%20The%20Mexal%20order%20carries%20no%20tipo%20merce%20and%20no%20provvigioni%20percentage.md)**
  and **[OI-237](notes/items/OI-237%20Mexal%20invoices%20cite%20the%20preventivo%20instead%20of%20the%20order%20number.md)**
  (⚠ **three separate asks now point at Mirko Merendi about the same tracciato**, from two
  people, uncoordinated — and his 13/10 contact is unrecorded) ·
  **[OI-240](notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)**
  (⚠ **two access requests in two days, neither mapping to a defined profile**) ·
  **[OI-242](notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)**
  (the RINUNCIA static text — deferred to the Prod rollout; ⚠ **a huddle at 15:35:52 may have
  settled it and voice is unreadable**).
  🔑 **[OI-210](notes/items/OI-210%20The%20delivered%20article%20registry%20carries%20no%20tranche%20count.md)
  moved after seven silent nights** — the session used the **tranche-count-field** model, so the
  05/10 `Concordato` is the operative one. 🔴 But the count was **typed in by a developer, per
  product, live**; `NR_Tranche` is still blank on all 1,010 rows and the sync does not write it.
  🔑 **The `C10` category mismatch surfaced in the room and its real cause was bigger**: the
  article sync had **never written `Categoria_Articolo__c`**. Aurel Mrruku found it, mapped
  `sigla_cat_sta`+`nr_cat_sta`, re-synced 1,078 then 1,079 articles, and
  **[recorded it all himself](notes/objects/The%20Mexal%20article%20sync%20to%20Product2.md)**.
  🟢 **Two of OI-96's fifteen empty categories recovered** — `C10` and `C11` now have an active
  product. 🔴 **Thirteen still do not**, the rule was not revisited, and it still has **no
  owner**. 🆕 `E12` joins `E11`; ⚠ Mexal overwrote two workbook values.
  🔑 **[OI-215](notes/items/OI-215%20Anticipay%20does%20not%20cover%20San%20Marino%20addresses.md):
  the San Marino gap was shown to the client**, and the trigger is of record at last — the call
  runs **once per account, at the first order**, to avoid cost. ⚠ So a customer whose data
  changes later is never re-enriched. A **404 `"Azienda non trovata"`** fired in UAT at 08:11Z
  and went to the hardcoded ROMI address alone
  ([OI-119](notes/items/OI-119%20The%20Anticipay%20error%20notification%20goes%20to%20a%20hardcoded%20ROMI%20address.md)).
  🔴 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  did not move, sixth night** — byte-for-byte at `29d1002`. ⚠ **Two consecutive sessions have now
  set it up and not triggered it**: 13/10 built four Ri.Ba.-term tranches and never ran the return
  leg; 14/10 ran the return leg on a **bonifico**. The one failing combination has never been
  exercised, its confirmation date passed two days ago, and OI-239 would read the predicate
  **48 times a day**.
  🔴 **[OI-231](notes/items/OI-231%20DocuSign%20closed%20the%20Pienissimo%20onboarding%20for%20non-response.md):
  Elena Spini asked internally at 08:31Z — _"tutto ok no? non dobbiamo far nulla?"_ — nobody
  answered her, and nobody answered the client.** Second day.
  🔴 **[OI-161](notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md):
  ROMI chased Andrea Parmeggiani at 12:35Z after six days** — _"Ci servirebbe sapere l'esito dei
  tuoi test per capire se possiamo portare in produzione"_. **The Prod move waits on him.** QR
  credential rotation: eighth day.
  🆕 **A `Migrazione e Go-Live` meeting is booked for Thu 15/10 14:30–15:30** (Migrazione ·
  Go-Live · Utenza per Marco · cambi di ragione sociale). ⚠ **The room had said Friday
  09:30/10:00–12:00**; whether the Friday session also stands is unestablished.
  ⚠ Of record: **the e2e's _"Segnalare bug"_ next step names no bug** — the second session
  running where a client-side defect is referred to and not described · `dbef4f4` **removed
  WooCommerce from the lead logic** with no stated reason · **Fathom returned 0 meetings for a
  seventeenth run** · `#tproj-pienissimo` **silent a fifth day** · the canvas **static eight
  weeks** · `Campi Oggetti…xlsx`, `Flows & Objects.drawio` and the **manual-steps sheet** all
  **did not move**.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **243**.
  🔴 **Twenty-four consecutive nightly reports with no human reply.**
  — [trace](notes/traces/Source%20trace%202026-10-14%20nightly.md)

- 🟡🔑 **2026-10-13 — the client completed a sale end to end for the first time, and reversed on a Thursday what he agreed on the Friday.** Nightly sweep,
  watermark 2026-10-12T22:00Z. **One client session of ~1h34m that produced a full record**, **13 commits**,
  **5 PRs merged**, and the heaviest single day of client-driven testing on the project.
  Build claims are repository arithmetic against `DevMain` **`21d6686`**.
  🟢🔑 **[The 13/10 Feedback Test UAT](notes/meetings/2026-10-13%20Feedback%20Test%20UAT.md) is the
  mirror image of 12/10's silence** — a full Gemini record, three `Concordato` rulings, thirteen next
  steps. **Fabrizio Paganelli, not ROMI, built a bundle, priced it, set four payment tranches, created
  an Opportunity and Quote, sent it, signed it on DocuSign, and got an Order** — and Aurel Mrruku
  **confirmed the order reached Mexal with status `inviato`**, with Assets generated to match the
  quantities. 🔑 **The first time any source records an order reaching Mexal from a quote**; the
  [chain note](notes/objects/The%20order%20to%20Mexal%20integration%20chain.md) has read
  _"never run in UAT, 0 of 45 orders with a Mexal status"_ since 14/09. ⚠ Which org it ran in is not
  stated in the notes.
  🔴🔑 **[OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)'s population rule
  was reversed by the client who agreed it four days earlier.** On 09/10 Fabrizio Paganelli accepted
  that a category attaches every article in it, _"active or not"_ — _"Va bene così."_ On 13/10 he hit the
  volume that produces (_"l'enorme mole di dati … inclusi quelli vecchi o inattivi"_) and asked for
  **active products only**; a chosen product now maps itself alone. Built the same afternoon, `0816bf7`.
  🔴 **The cost lands before the 14/10 e2e: 15 of UAT's 23 categories have no active product, so a
  category save on any of them now fails** — and **nobody owns that**. ⚠ It also makes the `E10`
  collision moot without fixing it.
  🔴🔑 **New: [OI-230](notes/items/OI-230%20The%20ticket%20confirmation%20request%20flow%20queries%20a%20relationship%20name%20as%20a%20field.md)
  — a second production flow is failing, and it has been failing since 08/10.**
  `Invio Richiesta conferma biglietto Flow` asks `Event_Invitation__c` for `Recipient_Contact__r` — the
  relationship name, not a field — so the query **can never succeed**. The field itself exists in
  source. ⚠ **It errored on 08/10 at version 1 and again on 13/10 at version 7**: six revisions in five
  days moved the failure downstream while **`Get Campaign` kept returning nothing in both**, which is
  the root cause nobody has chased. The 08/10 mail was swept and logged as a footnote to OI-225 and
  **no item was raised.** 🟢 Aurel Mrruku forwarded today's to Fabrizio Mastracci and Elena Spini at
  13:38:31Z — the first recorded reaction.
  🟢🔑 **[OI-225](notes/items/OI-225%20The%20ticket%20dispatch%20flow%20sends%20to%20a%20null%20recipient%20and%20fails%20the%20asset%20write.md)'s
  org is identified at last: `00Dbl000005BSMH` is Pienissimo production.** By instance key — the partial
  sandbox and every UAT artefact carry **MA** (`0AfMA…`, `750MA…`, `08eMA…`), the flow errors carry
  **SW** (`701SW…`, `005SW…`), and so does the record id Elena Spini posted in the marketing DM inside
  Aurel Mrruku's own report of the **Prod** TEST MKT batch. 🔴 **So a customer-facing send has been
  failing in production since 09/10**, eight days from go-live. ⚠ One soft link remains and one person
  with org access could remove it in a minute.
  🔴🔑 **New: [OI-231](notes/items/OI-231%20DocuSign%20closed%20the%20Pienissimo%20onboarding%20for%20non-response.md)
  — DocuSign closed the onboarding because nobody answered.** Mavi Carone, 13/10 10:25 CEST:
  _"non ho ricevuto risposta … completerò il progetto di onboarding"_, account handed to the Account
  Team. 🟢 It confirms a **production DocuSign account exists** for PIENISSIMO SRL — the licences were
  bought, a question open since June. 🔴 The client forwarded it to ROMI asking _"Vi è necessaria per la
  configurazione di Docusign?"_ — **the client does not know whether it mattered**, and nobody has
  replied. ⚠ Envelope allowance, templates and production configuration are what an onboarding covers,
  and OI-194's 2,500-envelope figure still has no plan document.
  🔴 **New: [OI-232](notes/items/OI-232%20A%20DocuSign%20envelope%20was%20signed%20under%20the%20wrong%20signer%20name.md)**
  — Fabrizio Paganelli completed the signature and **noticed he had signed with Aurel Mrruku's name**.
  The envelope completed, the Quote accepted, the Order went to Mexal. ⚠ Whether the signer identity
  comes from the Quote contact or the running user is **not established**; equally it may be ordinary
  test-account confusion. Recorded unresolved, not as a confirmed regression — but the same path signs
  OI-194's participation document.
  🔴 **New: [OI-233](notes/items/OI-233%20Bundle%20access%20for%20tutor%20profiles%20is%20undefined.md)**
  — tutors must not quote or order bundles; defining which profile gets what was deferred to
  **`[Il gruppo]`**. ⚠ _"Tutor"_ is **not a profile in any project record**, so the ask cannot be built
  as stated, and `recall tutor/pack tutor` is in the 14/10 e2e scope.
  🔴🔑 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  did not move, fifth night — and the 13/10 confirmation date has now passed.** Byte-for-byte at
  `21d6686` after 13 commits: `paid = P || E`, no date condition, eleven lines below `dueDate`.
  ⚠ **The session walked straight past it**: the client built four tranches due 31/10, 30/11, 31/12 and
  31/01 on _"RID fine mese"_ terms — all four in the future, exactly the condition where `E` reads as
  paid — and the return leg never ran. **The defect was set up and not triggered.** The e2e is tomorrow.
  🔴 **[OI-228](notes/items/OI-228%20The%20nightly%20schedulers%20have%20no%20run-as%20user%20and%20the%20first%20run%20is%20imminent.md):
  the 03:00 run happened and the row is still blank.** The sheet was edited 09:29:13Z, grew a **fourth**
  row, and the run-as-user row was **not ticked** — six and a half hours after the job it governs first
  fired. ⚠ What it did is not established; a batch ageing quotes it cannot see fails silently.
  🔴 **`Status Prod` is now blank on all four rows.**
  🔴 **[OI-145](notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md) reopened, and the
  owner moved to the client.** Fabrizio Paganelli raised the invoice gap a third time and **he** will
  contact Mirko Merendi about mapping list price, discount and net onto the order. 🔑 That partly
  answers the _"Mirko's call is unbooked"_ item carried for days — it has an owner and a defined ask;
  🔴 still no date, and **Mirko Merendi's own rounding objection went unmentioned**.
  🟢 **Both of last night's "not in `DevMain`" flags are closed** — `Product2.Evento__c` via PR #95 and
  `Quote.Codice_Agente_Esterno__c` via PR #96. 🔴 OI-214's gating half — which code an agentless Woo
  order uses — is still unanswered by anyone.
  🟢 **Three of the thirteen next steps were built and committed the same afternoon** (`49b49e5` the
  price book following `Price_1__c`, `0816bf7` the mapping logic, `9e97f46` the list-view buttons), and
  **the developer recorded each in `JOURNAL.md` and in the object notes as he went** — the record kept
  pace with the build for once.
  🔑 **Rulings of record:** `Price_1__c` is the reference price for Mexal invoicing and both Mexal price
  fields stay on the product · the product description is the concatenation of `descrizione estesa` and
  `descrizione aggiuntiva` · prices to 2 decimals. 🔑 **And the annual-duplication worry is answered**:
  articles are not duplicated per year, the campaign's competence window carries it, and **the campaign
  must exist before the mapping**.
  🆕 A `Pienissimo lab` / `Pienissimo lab 2026` campaign pair was created live (1 Oct 2026 → 30 Sep
  2027, event type live, data invio biglietto 1 Dec 2026) and mapped to category **`E11`** — ⚠ a
  category key new to these records. ⚠ Meanwhile both **Prod** TEST MKT editions still carry a ticket
  send date of **05/10, already past**, which Aurel Mrruku flagged himself.
  ⚠ Of record: **`vendita libro` is in the 13/10 test list** — a _third_ statement putting books in
  Salesforce scope against Elena Spini's 09/10 post; **Fathom returned no Pienissimo meeting for a
  sixteenth run** (it returned one call, for another client); `#tproj-pienissimo` **silent a fourth
  day**; the canvas **static for seven weeks**; `Flows & Objects.drawio` and `Campi Oggetti…xlsx`
  **did not move**.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **234**.
  🔴 **Twenty-three consecutive nightly reports with no human reply.**
  — [trace](notes/traces/Source%20trace%202026-10-13%20nightly.md)

- 🟡🔑 **2026-10-12 — a signable requirement was rewritten to match the build, and the client's own end-to-end test left no record at all.** Nightly sweep,
  watermark 2026-10-09T22:00Z. **Three days, Friday night to Monday night, a weekend inside them.**
  **One client session that produced nothing**, **4 commits**, and the project channel silent again.
  Build claims are repository arithmetic against `DevMain` **`a061f55`**.
  🔴🔑 **New: [OI-227](notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)
  — gating.** `96d77de` (PR #94) rewrote **`SAL-20`** in the contract-bound register **and in both prose
  documents**, `REQUISITI.it.md` included — _the text Pienissimo signs_. Two "da ricontattare" **tasks**
  with a **settable** date became two Opportunity **parking stages** with a **mandatory reason** and an
  **automatic** date, the second trigger moved from first contact to a quote, and the register's
  `opportunity` state machine gained three rules — one of them, _"Moving to Chiusa/Persa automatically
  moves every related Quote to Rifiutato"_, **not in `SAL-20` at all**. 🔴 `status` is still `to_confirm`,
  `version` is still **1.6**, and **no client ruling for the new wording exists in any source**. The build
  itself is fully recorded by its author in
  [OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md) and is not in question. ⚠ The defect is
  that the record can no longer tell "the client agreed this" from "the build did this, so the requirement
  was made to match" — and
  [OI-184](notes/items/OI-184%20Register%20v1.6%20goes%20to%20the%20client%20as%20one%20change%20set%20at%20UAT%20close.md)
  exists so v1.6 reaches the client as **one** reviewable change set.
  🔴🔑 **[The 12/10 e2e UAT](notes/meetings/2026-10-12%20UAT%20Test%20e2e.md) ran and left 59 seconds of
  greeting.** Elena Spini stopped the transcript at `00:00:59` before the guests arrived — _"Aspetta,
  facciamo stop"_ — and never restarted it; Gemini produced **no summary and no details**. ⚠ Reads as an
  ordinary courtesy, not a decision to go off the record; the consequence is the same. It was called
  because **the client tested alone and the screens did not match**: Fabrizio Paganelli, 06:27:47Z,
  _"abbiamo fatto delle prove ma non ci ritroviamo su alcune schermate."_ **Which screens is exactly what
  the missing hour would have said.** 🔴 Two hours later the e2e was **postponed to Wed 14/10 09:00–11:00**
  (_"Posticipo come richiesto"_) and a new **Feedback Test UAT** inserted for **Tue 13/10 12:00**. ⚠ Its
  scope line names **`libro/videocorsi`** — which Elena Spini's own 09/10 status post said had moved to the
  new Woo shop and left Salesforce "for now". **Both statements are hers, three days apart.**
  🔴🔑 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  did not move, fourth night.** Byte-for-byte at `a061f55`: `paid = P || E` at lines 205-207, `dueDate`
  parsed at 194, the formula and its `description` unqualified, **no commit touched either file**.
  **The 13/10 confirmation is tomorrow, and the test that would have exercised the payment path is now
  on the 14th.**
  🆕🔴 **New: [OI-228](notes/items/OI-228%20The%20nightly%20schedulers%20have%20no%20run-as%20user%20and%20the%20first%20run%20is%20imminent.md)
  — gating, and the clock is hours.** [The manual-steps tracker](notes/Manual%20Steps%20Pienissimo%20tracker.md)
  grew a **third row** at 10:20:03Z — the four nightly jobs must be scheduled **as the Pienissimo
  administrator** — and it is the **first row blank in `Status Uat` as well as `Status Prod`**. 🔴 OI-59's
  own text records `QuoteNegotiationAgingBatch.scheduleDaily()` creating job `08eMA00000YU7OfYAL` today,
  `WAITING`, **first run 13/10 at 03:00 CEST**. Scheduled Apex runs as whoever scheduled it; the row exists
  because that is usually the wrong user. ⚠ Same class as
  [OI-223](notes/items/OI-223%20The%20Mexal%20order%20send%20failed%20because%20the%20integration%20classes%20ran%20with%20sharing.md).
  🔑 **The ticket-send flows are described as built for the first time**, by Fabrizio Mastracci in the
  marketing DM, 09:15:18 CEST — [the spec note](notes/The%20marketing%20ticket%20send%20logics%20as%20written%20by%20Marketing.md).
  🔑 **It gives [OI-225](notes/items/OI-225%20The%20ticket%20dispatch%20flow%20sends%20to%20a%20null%20recipient%20and%20fails%20the%20asset%20write.md)
  a candidate mechanism**: the flow waits a **fixed one minute** then fetches the PDF an asynchronous
  subscriber renders — a race, and `"Impossibile trovare i record"` is what losing it looks like. ⚠
  **Candidate only**: nobody opened the flow, and it explains the first of three defects. 🔴 Three changes
  from the 06/10 contract go unremarked: the wait is now **minutes, not days**; the ticket goes as a
  **public link, not the Asset attachment** (and OI-194's signed document is on that Asset); and
  **WhatsApp has vanished from the description** while Rebecca Marmo's parallel-or-backup question is still
  unanswered. ⚠ That narrows [OI-197](notes/items/OI-197%20The%20ticket%20send%20flag%20and%20the%20Inviato%20asset%20state%20are%20agreed%20and%20unbuilt.md)
  again — the `Inviato` stamp is described as working, and the error mail says it **failed**.
  🔑 **[The client's article-coding rule is in the record at last](notes/The%20Regole%20Codifica%20Codici%20Articolo%20workbook.md)**
  — `Regole Codifica Codici Articolo.xlsx`, in the registry folder since 21/09, **never opened by a sweep**,
  modified **12/10 09:11:19Z**. A single fixed-width scheme: event prefix · ticket tier · **bundle flag** ·
  numeric block. 🟢 It **confirms the `Natura` decode** the 09/10 call restated and MAP flagged for a code
  check, 🔑 delivers **the event list owed since the first sweeps** (ten events), and 🔑 makes
  [OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md)'s twin code **positional** rather than a
  `"(B)"` suffix. 🔴 Codes exist for **two of ten events**, so it is a convention, not a registry —
  [OI-217](notes/items/OI-217%20The%20article%20code%20revision%20needs%20direction%20approval.md)'s approval
  is still unrecorded.
  🔑 **[`Product2.Evento__c` is built](notes/objects/The%20Evento%20field%20on%20the%20product.md)** — a
  restricted picklist of the same ten events, controlled by `Anno_Solare__c` — which is OI-47/OI-76's
  "put the meaning in a field" finally landing. 🔴 **Not in `DevMain`** (`DenAnita12`), and nothing
  populates it.
  🟡 **[OI-214](notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md)
  gains a mechanism and keeps its gap** — `Quote.Codice_Agente_Esterno__c` freezes the agent at quote
  creation and the order now prefers the Quote over the Account. 🔴 **Which code an agentless WooCommerce
  order uses is still unanswered.** ⚠ One path for a human: an order **with** a Quote takes the quote's
  value and `continue`s, so a blank there yields `null` and **skips the Account fallback**. Recorded as a
  path, not a confirmed regression. 🔴 **Not in `DevMain`** (`DevAnita_CodiceAgenteEsterno`).
  🆕 **New: [OI-229](notes/items/OI-229%20A%20Jira%20project%20now%20runs%20alongside%20the%20open%20item%20register.md)**
  — Elena Spini created Jira project **`PIEN`** and invited Aurel Mrruku on 10/10; the mail was **still
  unread**. A second tracker nine days out, and **`OI-NN` ids map 1:1 onto the client-facing row numbers**.
  ⚠ No conflict observed; no connector to look.
  🟢 **[OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md) has an artifact** — Aurel Mrruku
  sent Elena Spini a `lead-web-to-lead (1).html` at 17:59:37 CEST. 🔴 The Lead fields it posts into are
  **still not in Prod**, and four are OI-115's picklists, **attachment-only a fifth run**.
  ⚠ Of record: **Elena Spini's _"ho anche una notizia bella"_ went into a voice huddle and is unreadable**;
  `Flows & Objects.drawio` **moved again** (07:43:42Z) and is still an unparseable `mxfile`; **the 30/07
  marketing notes 404'd** with a precise Drive id to ask for; **Fathom returned nothing for a fifteenth
  run**; `#tproj-pienissimo` **silent for three days**.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **230**.
  🔴 **Twenty-two consecutive nightly reports with no human reply.**
  — [trace](notes/traces/Source%20trace%202026-10-12%20nightly.md)

- 🟡🔑 **2026-10-09 — the client came back to the table, the status channel broke a week of silence, and a customer-facing send is failing in an org nobody has identified.** Nightly sweep,
  watermark 2026-10-08T22:00Z. **One client session** — a 31m call with Fabrizio Paganelli — **13 commits**,
  and the first `#tproj-pienissimo` status post in seven days. Build claims are repository arithmetic
  against `DevMain` **`edc063b`**.
  🟢🔑 **[OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)'s population rule
  was agreed with the client and built the same afternoon.** At
  [the 09/10 call](notes/meetings/2026-10-09%20Accesso%20e%20Tema%20Prodotti.md) Fabrizio Paganelli
  proposed populating the edition mapping **by categoria merceologica instead of by article code** —
  _"faccio solo una riga con la categoria merciologica 02"_ — Aurel Mrruku stated the consequence
  (every article in the category, active or not, attached automatically) and got _"Va bene così."_
  `c5e4a1e` builds it. 🔑 **One of the few rulings here taken with a client in the room and implemented
  the same day**, which is the direct corrective to 08/10's closing note. 🔴 The `E10` collision stands.
  🆕🔴 **New: [OI-225](notes/items/OI-225%20The%20ticket%20dispatch%20flow%20sends%20to%20a%20null%20recipient%20and%20fails%20the%20asset%20write.md)
  — a ticket send is failing and nobody has noticed.** A flow error mail at 05:53:21Z, **unread**,
  reports `Automazione: Invio Biglietto assegnato Flow` with **three distinct defects**: `Get Ticket PDF`
  found nothing and the decision still took **`Si_PDF`**; the email went to **`null`** with tracking on;
  the asset write-back **failed**, leaving OI-199's re-send guard unwritten. 🔴
  **`force-app/main/default/flows/` is empty** — this project keeps _no_ flow metadata in source
  control, so the flow is org-only, undiffable and will not travel with a deploy. ⚠ That qualifies
  [OI-197](notes/items/OI-197%20The%20ticket%20send%20flag%20and%20the%20Inviato%20asset%20state%20are%20agreed%20and%20unbuilt.md):
  two of its five "unbuilt" rows **do exist org-side and are broken**, so the contract's state is
  _unknown_, not "none". ⚠ **Which org is not established** — `00Dbl000005BSMH`, the base My Domain
  host without `--partial`, subject not prefixed `Sandbox:`; that id is in no record and the partial
  sandbox is `00DMA000004nMMr`. Production is the natural reading and **no claim is made**. The
  **16/10 Marketing UAT** exists to test this send.
  🆕 **New: [OI-226](notes/items/OI-226%20The%20gruppo%20merceologico%20stands%20in%20for%20the%20flag%20annullato%20only%20for%20the%20tests.md)**
  — Mexal's gruppo merceologico now drives `Product2.IsActive` because `flag annullato` is live in Zoho
  (_"sennò viene fuori casino con Zoo"_), **just over 30 active codes**, confirmed by the client as
  _"in sostituzione provvisoria"_ and committed in `c147aa0`. 🔴 Aurel Mrruku's own warning is the row:
  reverting it _"devo fare un cambiamento a codici in produzione"_, and _"se dopo 2-3 mesi… io non sono
  più su sul progetto, lì è un casino. Quindi decidiamo un momento anche con la parte di business."_
  The answer was _"ce lo ricordiamo"_ — **no decision, no owner, no date**; natural deadline is the
  **Zoho dismissal 31/10**. ⚠ **Both keys moved by hand in the client's live ERP the same day the code
  reading them was written** — he also hand-corrected the article **categories** the new mapping keys on.
  🔴 **[OI-145](notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)'s open check is
  answered in the negative, by the client.** Fabrizio Paganelli: _"ho bisogno che ci sia prezzo di
  listino, lo sconto e il netto evidenziato nelle fatture"_; Aurel Mrruku: _"abbiamo solo un prezzo nel
  tracciato"_. On a live order they confirmed the one value sent **is the net price** — so the invoice
  cannot show list price or discount. ⚠ Known once and parked: Mirko Merendi named another Mexal
  interface and **advised against it over rounding**, which collides with the 18/09 fixed-price ruling
  adopted _because_ of rounding. Call with him **next week**, ⚠ unbooked.
  🔑 **[OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md) has scoped work after fifteen
  weeks** — Fabrizio Mastracci was **commissioned two forms**, `camerierivenditori.com` and
  `pienissimo.live`, needing their fields on Lead plus hidden UTMs and **`Interessato a`, `Categoria`,
  `Sottocategoria`, `Origine Lead`**. 🔴 _"non ci sono in prod sti campi, li stiamo creando in uat"_, and
  the Prod creation has **no owner and no date**. 🔑 Four of those are
  [OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md)'s
  picklists, still attachment-only after four runs — **a Web-to-Lead post cannot write a value the org
  lacks**, so the unreachable workbook now blocks a committed deliverable. ⚠ The dry run is gated on
  **Matteo Distaso supplying a WhatsApp number**; `pienissimo.live` is the form reported unreachable on
  three prior runs and is now a build; `camerierivenditori.com` is a **new domain** with no stated owner.
  🔴🔑 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  did not move, third night.** Byte-for-byte unchanged at `edc063b`; `dt_sca_pg` still parsed ten lines
  above the test that ignores it, and the field `description` still documents the unqualified rule as
  intended. ⚠ Aurel Mrruku was in the Mexal classes again today. **Nothing in any source mentioned it.
  Four days to the 13/10 confirmation.**
  🟢 **Elena Spini's status post** (18:45 CEST, first since 02/10) cuts the estimate **25 → 20 days**,
  confirms the Woo payment mapping (card/PayPal → 2, bonifico → 12), the agent stays the one at order
  creation, and **books move to the new WooCommerce shop and are not handled in Salesforce for now**.
  ⚠ **It overstates one thing**: _"Business Blueprint confermato e firmato"_ — the record only has
  _"lo stanno mandando in firma"_ (08/10). **No signed artifact has been seen.**
  🆕 **A [manual-steps tracker](notes/Manual%20Steps%20Pienissimo%20tracker.md) exists** (Rexhina Hysi,
  09:21:27Z) — Lead record-type settings and the **run-as user and batch size of the
  `ParticipantDocumentRequestTrigger` platform-event subscriber**. 🔴 **Both `Done` in UAT, blank for
  Prod**, no owner, no date, nine days out. ⚠ Two rows is not the full inventory.
  ⚠ **UAT now writes to the client's live ERP** — order creation and customer anagrafica left open on
  Mexal: _"se crei un ordine, fai tutti i step, l'ordine andrà in Mexal."_
  ⚠ **`Flows & Objects.drawio` moved at 13:37:28Z** after six static runs — still an unparseable
  `mxfile`, so **what changed is not established**. ⚠ Of record: the `Natura` decode restated as
  **first letter biglietto, second bundle** (after a false start, so worth a code check); ~10 minutes of
  a client call spent recovering Salesforce access via Proton Pass, during which the
  `amministrazione@` user hit _"privilegi sufficienti"_ and Aurel Mrruku did not know what Elena Spini
  had granted it; **Fathom returned no Pienissimo meeting for a fourteenth run**.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **227**.
  🔴 **Twenty-one consecutive nightly reports with no human reply.**
  — [trace](notes/traces/Source%20trace%202026-10-09%20nightly.md)

- 🟡🔑 **2026-10-08 — the Blueprint went to signature, and the client reopened two of its precisazioni the same hour.** Nightly sweep,
  watermark 2026-10-07T22:00Z. **No client session** — one ROMI-internal working session of ~2h — but
  **22 commits**, the heaviest build day of the project. Build claims are repository arithmetic against
  `DevMain` **`8879f08`**.
  🟢🔑 **[OI-218](notes/items/OI-218%20Direction%20has%20not%20seen%20the%20Business%20Blueprint%20before%20the%2013%20October%20confirmation.md)
  is resolved.** Elena Spini, marketing DM 17:26:28 CEST: _"BBP confermato, lo stanno mandando in
  firma"_ — the **first project document to reach a signature process**, with
  `Business_Blueprint_Pienissimo.docx` modified 15:50:44Z. ⚠ Reported second-hand in an internal chat;
  nothing establishes Daniela Morgese read it. ⚠ Her own next line: _"a 10 gg del go-live ma va bene"_.
  🔴🔑 **Twenty-nine minutes earlier Marco Montesi reopened two of his three precisazioni.**
  **New: [OI-222](notes/items/OI-222%20The%20commercial%20mail%20and%20WhatsApp%20notification%20flows%20are%20unspecified.md)
  — gating.** Answering the question Elena Spini bounced back on 07/10, he enumerated the automated
  mail and WhatsApp sends Zoho runs **today** on the commercial funnel: welcome plus a tutor **within
  48 hours** on a form Opportunity · a no-answer message carrying the tutor's contacts · a message on
  `Perso` with reason `NON RISPONDE` · messages to customer **and** tutor across the **5 days** of
  quote validity and at expiry. ⚠ **He says the list is incomplete** and defers to Elisa Migliano.
  None of it is in the Blueprint, the register or the build. 🔴 **His original question — editable
  without support? — is unanswered a third day**, though the record held the answer from 05/10.
  **New: [OI-224](notes/items/OI-224%20Mass%20Opportunity%20creation%20is%20contested%20as%20a%20Fase%202%20deferral.md)**
  — he escalated the mass-Opportunity deferral to Sabatino Rinaldi, _"visto che ne abbiamo fatte alcune
  di recente"_: the Fase 2 candidate created in mail on 07/10 is **not accepted**.
  🔴🔑 **[OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  did not move, second night.** Both predicates still test `P || E` with no date condition at
  `8879f08`, and `dt_sca_pg` is still parsed a dozen lines above the one that ignores it. ⚠ **Aurel
  Mrruku was in these files today** and the internal session worked through the due-date and
  payment-state logic without qualifying the paid test. **Five days to the 13/10 confirmation.**
  🟢🔑 **[The internal session](notes/meetings/2026-10-08%20Internal%20Test.md)** (10:00 CEST, ~2h —
  Elena Spini · Aurel Mrruku · Rexhina Hysi · Anita Aga) produced **six `Concordato`** and found the
  root cause of the failed order send: **new
  [OI-223](notes/items/OI-223%20The%20Mexal%20order%20send%20failed%20because%20the%20integration%20classes%20ran%20with%20sharing.md)**
  — the integration classes ran `with sharing`, so the executing user had no visibility on the
  order-send class. Two sandbox exception mails at 09:33:59Z and 09:44:48Z carry it
  (`INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `OrderMexalIntegrationService.markOrdersQueued`
  line 376). Fixed in four commits across **~40 classes** — ⚠ **a broad sharing-model change made in
  one morning with no test run, five days before the Prod deploy**, and it widens what the community
  controllers can reach.
  🟢🔑 **Three records closed in code.**
  **[OI-214](notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md)'s
  invisible error is built** exactly as agreed — Anita Aga's `12959b7` adds `Order.Mexal_Integration_Error__c`,
  places it on the order page and highlights it through a `uiFormatSpecificationSet`, the agreed
  background colour. 🔴 The gating half — **which agent code for an agentless WooCommerce order** —
  is still unanswered; Marco Montesi wrote twice today and it appears in neither mail.
  **[OI-119](notes/items/OI-119%20The%20Anticipay%20error%20notification%20goes%20to%20a%20hardcoded%20ROMI%20address.md)
  is resolved**: `ff3e4d4` replaces the hardcoded developer address with a new
  `Integration_Notification_Config__c` custom setting — which is also 🟢 **the dedicated notification
  mailbox owed to Aurel Mrruku on 07/10**. ⚠ **An unconfigured org now sends nothing at all**, and the
  setting's record is data, not metadata.
  🟡 **[OI-215](notes/items/OI-215%20Anticipay%20does%20not%20cover%20San%20Marino%20addresses.md)
  moved both ways**: Italy as the Anticipay default is now `Concordato`, and Anita Aga's `577fc5c`
  hardcoding `BillingCountry = 'IT'` **merged into `DevMain`** — so the hardcode implements a ruling.
  🔴 But it was taken **with no client in the room**, and OI-209's nightly return flow that would
  carry Mexal's correction back is still not built.
  🟢 **[OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md) has its inventory named
  after fifteen weeks** — the "100+ form Excel" is
  [`Mappatura_Zoho_Forms_Pienissimo.xlsx`](notes/The%20Zoho%20Forms%20mapping%20workbook.md), moved
  08:05:35Z: **106 active forms, 1,588 fields**, and the destination-CRM columns are **ROMI's to
  fill**. `Concordato` the same morning: the fields map **at Opportunity level**, in a colour-marked
  marketing section, because the registry already exists after a first submission. 🔴 Still no date
  for Pienissimo's review, and which of the 1,588 are in scope is unstated.
  🔴 **New: [OI-220](notes/items/OI-220%20A%20tranche%20with%20no%20products%20was%20reported%20saveable.md)**
  — Aurel Mrruku reported an empty tranche could be saved; ⚠ **the LWCs already disabled Save for
  that case before today's commit**, so the path he exercised is unidentified, and no server-side rule
  enforces it. Anita Aga's `1468961` added the missing explanation plus duplicate- and past-due-date
  blocks.
  🔴 **New: [OI-221](notes/items/OI-221%20The%20quote%20PDF%20does%20not%20regenerate%20when%20the%20quote%20changes.md)**
  — `Concordato` that any change to a quote field must regenerate the PDF, binding the user. ⚠
  Rexhina Hysi's `090d9e2` is titled _"refresh on pdf generation"_ and **is not this**: it fixes the
  page reload after a manual generation. **Nothing regenerates a stale PDF.**
  🟡 **[OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  was reviewed internally** — unit of measure included, the 06/10 gap — but **not with the client**;
  that is the 12/10 e2e session, and the logo went unmentioned.
  ⚠ **The QR credential left ROMI.** Rexhina Hysi re-sent the live JWT assertion and integration
  username to Elena Spini at 15:55:45Z, and **Elena Spini forwarded it to `andrea.p@pienissimo.pro`
  at 16:31:15Z**, cc a shared administration mailbox — recorded, never copied. **The 07/10 rotation
  request has not happened and is now outside ROMI's control.**
  ⚠ **A UAT password was posted in the dev group** by Anita Aga at 09:26:56 CEST — recorded, never
  copied; ⚠ Proton Mail is being adopted for credential sharing.
  ⚠ Of record: **Elena Spini owes a post-launch support estimate** (weekly or monthly); the
  **community quote-acceptance test still fails** _"Non è stato possibile completare la richiesta"_,
  cause unsettled; Aurel Mrruku states **95% of core flows are complete**; **80% of recipients open
  the mail on mobile**; old un-updated Mexal products still need a clean-up.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **225**.
  — [trace](notes/traces/Source%20trace%202026-10-08%20nightly.md)

- 🟡🔑 **2026-10-07 — the order path ran end to end for the first time, and a ruling made four days of payment code wrong as committed.** Nightly sweep,
  watermark 2026-10-06T22:00Z. **Two sessions, both with the client** — a 2h18m WooCommerce/Mexal UAT
  and the 48m Kreosoft call — plus the vendor in the room. Build claims are repository arithmetic
  against `DevMain` **`391b401`**.
  🟢🔑 **The whole chain completed and was watched doing it**, at
  [the WooCommerce UAT](notes/meetings/2026-10-07%20UAT%20Integrazione%20WooCommerce%20e%20Mexal.md)
  (10:00 CEST — Fabrizio Paganelli · Sabatino Rinaldi · Elisa Migliano, with Elena Spini and Aurel
  Mrruku): offer → quote → DocuSign → customer and order to Mexal → invoices and scadenzari by
  scheduled job → order lines and payment links → opportunity closed-won. 🔑 **Fabrizio Paganelli
  registered a real collection in Mexal and the Salesforce order moved to paid on its own** — the
  first verification of [OI-206](notes/items/OI-206%20The%20Insoluto%20concept%20has%20no%20invoice%20due%20date%20and%20no%20invoice%20record.md)
  and [OI-208](notes/items/OI-208%20Overdue%20and%20upcoming%20payments%20are%20not%20distinguished%20on%20the%20contract.md)
  against live ERP data. ⚠ Only the collection path; the Ri.Ba. case is the one now known broken.
  🔴🔑 **New: [OI-212](notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  — gating.** [The Mexal call](notes/meetings/2026-10-07%20Temi%20Integrazione%20Mexal.md) agreed as
  `Concordato` that a rate in state `E` counts as paid **only if its due date is in the past**.
  `MexalScadenzarioSearchService.cls:205-207` and `Scadenza_Fattura__c.Pagata__c` both test
  `P || E` with **no date condition**, so a Ri.Ba. presented on the 20th reads `Pagata` before the
  money lands — exactly the premature ticket release Fabrizio Paganelli raised. ⚠ So
  [OI-201](notes/items/OI-201%20Ri.Ba.%20payments%20are%20read%20as%20unpaid%20because%20only%20P%20counts.md)
  stays resolved — its bug was real and is fixed — and the rule it was fixed against was qualified
  five days later. **The dueDate is already parsed two dozen lines above the predicate.**
  🔴 **Four failures stopped an order reaching Mexal, each now a row.**
  **[OI-213](notes/items/OI-213%20Mexal%20order%20lines%20arrive%20suspended%20and%20cannot%20be%20invoiced.md)**
  — lines arrive `S` (sospeso) and cannot be invoiced; Mirko Merendi named the parameter
  (`Tipo_B_Stato_Bigga`, transcribed from speech) and owes the customisation for causale,
  contropartita, goods type and IVA.
  **[OI-214](notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md)**
  — the agent code is mandatory, ~20% of WooCommerce orders have no agent, 🔴 **no default and the
  error is invisible on the order screen**; Elisa Migliano must ask Marco Montesi which code.
  **[OI-217](notes/items/OI-217%20The%20article%20code%20revision%20needs%20direction%20approval.md)**
  — a bundle article code the shop sells does not exist in Mexal; Fabrizio Paganelli wants direction's
  approval to revise ~20–30 codes. **The document `causale`** came through unvalued.
  🔴 **New: [OI-215](notes/items/OI-215%20Anticipay%20does%20not%20cover%20San%20Marino%20addresses.md)** —
  Anticipay serves **Italian addresses only**, so the room preferred Italy for compatible addresses
  while the Mexal call an hour later had corrections going the other way (country, e-invoicing type,
  fiscal residence fixed **in Mexal**). ⚠ Anita Aga's unmerged `577fc5c` hardcodes
  `BillingCountry = 'IT'` on every Anticipay-enriched account.
  🔴 **New: [OI-216](notes/items/OI-216%20The%20WooCommerce%20plugin%20flushed%20its%20unsent%20order%20backlog%20into%20Salesforce.md)**
  — enabling the send by hand flushed **every unsent order**, so past orders for real named customers
  landed in Salesforce. 🟢 **This answers Aurel Mrruku's 06/10 10:34:40Z question**: they were not
  client tests. ⚠ It collides with the agreed deletion of ten days of test accounts.
  🟢🔑 **[OI-209](notes/items/OI-209%20Mexal%20anagrafica%20updates%20only%20propagate%20when%20an%20order%20is%20sent.md)
  has vendor assent and four named fields** — billing address, partita IVA, fiscal residence, agents —
  locked in Salesforce after first sync, corrections made in Mexal, nightly return flow. ⚠ The Gemini
  summary reads as a reversal of the 06/10 design; **the transcript shows it is not**. 🔴 Still nothing
  built, and the exception-queue owner is unassigned a fourth run.
  🟡 **[OI-211](notes/items/OI-211%20Mexal%20rejects%20N%20for%20the%20electronic%20invoicing%20code.md)
  moved but is not closed.** `N` is confirmed rejected and Aurel Mrruku switched to `P`; 🔴 Fabrizio
  Paganelli had said `M`, a record reads `S`, and **four values appear in one conversation with no
  transcoding table**. Mirko Merendi owes the country-code / fiscal-residence answer.
  🔑 **The release calendar is now explicit**: **12/10 16:00–18:00** e2e on the untested paths
  (bundle, recall tutor, performance plus, renewals) · **13/10** production confirmation ·
  **16/10** marketing's ticket tests **in production** · **21/10** go-live. ⚠ The Gemini notes date
  all of it in **August**; October is confirmed by Elena Spini's own calendar invitation.
  🔴 **New: [OI-218](notes/items/OI-218%20Direction%20has%20not%20seen%20the%20Business%20Blueprint%20before%20the%2013%20October%20confirmation.md)
  — gating.** Fabrizio Paganelli told the room **direction (Daniela Morgese) has still not read the
  Business Blueprint**, and doubted the timeline on that ground. It is the only document a client has
  accepted in writing, delivered 02/10.
  🔴 **New: [OI-219](notes/items/OI-219%20Default%20payment%20method%20and%20agent%20for%20WooCommerce%20and%20Palco%20orders.md)**
  — payment methods map (card/PayPal → `2`, transfer → `12`) but the **default for bundles is
  deferred** pending proposals from Aurel Mrruku and Elisa Migliano, and Palco has none.
  🟢 **Marco Montesi was finally answered**, 14:57:40Z, two days on — mass Opportunity creation
  declined to a later phase (⚠ **a Fase 2 candidate created in mail with no Fase 2 row**),
  Perso/Errato values admin-editable by Fabrizio Paganelli and Elisa Migliano. 🔴 **Question 3 was
  bounced back** — _"Non ho capito cosa intendi"_ — though **the record already held the answer**
  from 05/10, and it is now the governance question for the 11+11 funnel.
  🔑 **The QR check-in contract was delivered by mail** (Rexhina Hysi, 12:35:28Z): **the QR payload
  is the Asset id, not the `CampaignMember.Id`** the merged note still describes, and
  `CAMPAIGN_MEMBER_NOT_FOUND` is gone. ⚠ **A live signed JWT and the integration username were
  circulated by mail** — recorded, never copied; rotate and move to configuration. The matching
  `b08c9a8` is **not in `DevMain`**.
  ⚠ **UAT credentials go to Fabrizio Paganelli and Elisa Migliano only**, commercial staff excluded,
  after Aurel Mrruku warned that testing on real registry data could corrupt both databases.
  ⚠ **San Marino e-invoicing is optional until year end and mandatory from the new year** (Mirko
  Merendi). ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **220**.
  — [trace](notes/traces/Source%20trace%202026-10-07%20nightly.md)

- 🟢🔑 **2026-10-06 — the rule the client rejected was adopted in the direction it had already been rebuilt, and three gating items closed in code on one day.** Nightly sweep,
  watermark 2026-10-05T22:00Z. **One client session**, six rulings; build claims are repository
  arithmetic against `DevMain` **`59d4264`**.
  🟢🔑 **[OI-203](notes/items/OI-203%20The%20client%20contested%20the%20agreed%20ticket%20logics%20before%20confirming%20them.md)
  is resolved.** At [the 06/10 session](notes/meetings/2026-10-06%20Form%20Link%20per%20partecipanti.md)
  (10:02 CEST, ~1h30m — Fabrizio Paganelli · Sabatino Rinaldi · Elisa Migliano · **Rebecca Marmo**,
  with Elena Spini and Aurel Mrruku) the room **adopted one nomination link per edizione, not per
  order**, and settled the `Rinuncia` rule per edition. **Both contested points closed**, and
  closed the way the client wanted them. ⚠ So `4a6fe3f`'s pre-emptive rebuild is **not sunk** —
  which vindicates the direction, not the sequence.
  🟢🔑 **[OI-201](notes/items/OI-201%20Ri.Ba.%20payments%20are%20read%20as%20unpaid%20because%20only%20P%20counts.md)
  is fixed on both paths.** `MexalScadenzarioSearchService` now tests `'P' || 'E'` —
  **Anita Aga's `b74c8c4`, committed 05/10 at 18:46 CEST on an unmerged branch**, so four nights of
  "did not move" were right about `DevMain` and blind to the branch. It merged today via **PR #81**.
  🟢🔑 **[OI-206](notes/items/OI-206%20The%20Insoluto%20concept%20has%20no%20invoice%20due%20date%20and%20no%20invoice%20record.md)
  and [OI-208](notes/items/OI-208%20Overdue%20and%20upcoming%20payments%20are%20not%20distinguished%20on%20the%20contract.md)
  are built** by `731c7ac`: new **`Fattura__c`** (with `Insoluto__c`, citing OI-206) and
  **`Scadenza_Fattura__c`** (with `Stato_Scadenza__c` = `Pagata`/`Scaduta`/`A scadere`, citing
  OI-208, plus `Giorni_Ritardo__c` and two list views). ⚠ **Neither is in Prod**, nothing is
  verified against a real invoice, and 🔴 **OI-206's reports are still absent** — fields are not the
  Blueprint's reporting promise.
  🟢🔑 **[OI-209](notes/items/OI-209%20Mexal%20anagrafica%20updates%20only%20propagate%20when%20an%20order%20is%20sent.md)
  has its design, agreed a day before the vendor call it was deferred to**: Mexal-managed registry
  fields locked in the Salesforce UI, corrections made in Mexal, **a nightly sync through a
  dedicated user that bypasses the lock**. That is `F-2` of the client's own workbook, three months
  on. 🔴 **Nothing is built**, and the exception-queue owner is _still_ unassigned.
  🟢 **[OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md):
  Elisa Migliano sent all four picklists** at 06:54:07Z — categoria, sottocategoria, origine lead,
  tipologia attività. 🔴 **As a mail attachment this sweep cannot open**, so the values are unread
  and the 21-value list is unreconciled. ⚠ She warns the list may already be short.
  🟢 **[OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md) moved for the first time in
  nine weeks** — Matteo Distaso delivered the hidden-field mapping on the morning it was due, and
  documented **two different UTM capture mechanisms** (the two prioritised forms use the cookie +
  iframe-URL path, not hidden inputs). 🔴 **The `pienissimolive.it` form "non risulta
  raggiungibile"** — one of the two, unreachable, no owner. 🔑 **Forms must now require Partita
  IVA**, for the Anticipay check before Mexal.
  🔑 **[The marketing funnel is written out](notes/The%20marketing%20ticket%20send%20logics%20as%20written%20by%20Marketing.md)**:
  **11 email + 11 WhatsApp**, variable waits (2–8 days from the event setting), exit check at every
  step. 🔴 **Two questions to Rebecca Marmo are unanswered** — WhatsApp parallel or backup, and
  which event date stops the send. 🔴 **One nomination of five ends the funnel**
  ([OI-196](notes/items/OI-196%20Whether%20tickets%20are%20sent%20when%20the%20buyer%20names%20only%20some%20participants.md)):
  the client agreed to drop follow-ups for partial nominations for go-live, and ⚠ **Elena Spini
  accepted it, rejected it on the merits 37 seconds later, and accepted it anyway** —
  _"per me è no sense… ma se va bene a loro"_. The deferral is marked `temporaneamente` with
  **no Fase 2 row to bring it back**.
  🔴 **New: [OI-211](notes/items/OI-211%20Mexal%20rejects%20N%20for%20the%20electronic%20invoicing%20code.md)**
  — Mexal refuses the `N` the client supplied for `Codice Fatturazione Elettronica`; Aurel Mrruku
  reads the admitted values as `P` or `S`, hedged, and has asked Kreosoft. On the order-send path,
  due at the **07/10 12:15** Mexal call.
  🔴 **[OI-200](notes/items/OI-200%20The%20client%20was%20asked%20to%20confirm%20logics%20whose%20open%20points%20were%20removed.md)
  did not move, on a second version.** The document was amended (12:46:10Z) and re-sent (12:47:00Z)
  — and the **seven `Open point da confermare con il cliente` are still absent**, the Marketing
  Cloud **query condition is still blank**, and it still prints _"Oggetto per il Flag: Asset ? da
  confermare con Aurel"_ — **a question answered and deployed on 05/10**. No reply at this watermark.
  🟡 **[OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  partly landed** via PR #82: `QuoteLineItem.Discount_Pct__c` (`Sconto %`), the quote PDF, the quote
  screen, the acceptance community page, a new quote-line record page, `Agente__c` on three objects.
  ⚠ **Unit of measure and the logo are untouched**, and the other three fields were not verified on
  the seven surfaces.
  🔑 **Go-live was stated in the room as "2 settimane"**, and used as the reason to refuse every
  structural change: **cambio nominativo → Fase 2**, dynamic follow-ups → Fase 2, per-ticket
  rinuncia → Fase 2, no mail on full renunciation → Fase 2.
  ⚠ New of record: **QR check-in writes `utilizzato` within 5 days of the event date**; the
  **Rinuncia button leaves the email** and must be **bigger on the community page** (Rebecca Marmo,
  surface confirmed by Aurel Mrruku); the **edition-move exception** (2026→2027) is handled by
  changing the academic year or a zero-value offer, with no build and no owner; and **ROMI has no
  solution-design template** for Fabrizio Mastracci's marketing write-up.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **212**.
  — [trace](notes/traces/Source%20trace%202026-10-06%20nightly.md)

- 🔴🔑 **2026-10-05 — the article registry finally arrived and it contradicts the model agreed the same day; the rule the client rejected was rebuilt before they were consulted; and the one-character Ri.Ba. fix is still not in the code.** Nightly sweep,
  watermark 2026-10-02T22:00Z, **three days** (the Prod deploy weekend plus Monday). **Three
  sessions on 05/10, two of them with the client**, four client-side people in the room.
  Build claims are repository arithmetic against `DevMain` **`d526189`**.
  🟢🔑 **[`Articoli Salesforce.xlsx` is off the unreachable list](notes/The%20Articoli%20Salesforce%20article%20registry.md)**
  after four runs — modified 05/10 09:24:17Z, hours before the UAT that needed it, read in full.
  1,010 articles, **197 active**. It gives the first authoritative category table: `C10` Performance
  Plus (23 active), `C11` Rinnovo (4), 🔑 **`C20` is specifically `Servizi Google`** with a renewal
  twin **`C21`**, plus **`C40` Manuale Operativo** and **`C41` Menù Engineering** — three categories
  [OI-188](notes/items/OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md)
  does not carry. 🔴 **`NR_Tranche` is in the header and empty on every row** —
  **new [OI-210](notes/items/OI-210%20The%20delivered%20article%20registry%20carries%20no%20tranche%20count.md)**:
  the UAT agreed Plus is _one article with a tranche-count field_ and the registry delivered that
  morning is one article **per tranche**, the number in the description as free text. 🔴 **`E10`
  names two different events** (Golden Numbers and Pienissimo Intensive), so the category code is
  not a unique key for
  [OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md) — whose real scope is
  **42 active event articles**, not 51. 🔴 **Not one active `E99` blocco**: all 469 are cancelled, so
  [OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md) has nothing to map, not a partial set.
  🟢 **`E08 Happy Team` has three active articles** and `Happy Team` is now in `Product2.Evento__c`
  (`dd4e95c`) — [OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)'s red is
  discharged; ⚠ but the workbook's new sub-category list names **`Intensive at Home`** and
  **`Cassa Zucchetti`**, which exist nowhere in this project.
  🟢 **[OI-201](notes/items/OI-201%20Ri.Ba.%20payments%20are%20read%20as%20unpaid%20because%20only%20P%20counts.md)
  resolved in code 06/10:** `E` counts as paid like `P`, as Kreosoft said. The new nightly invoice
  and scadenzario sync (`MexalInvoiceSyncJob`, 03:30) saves each rate as `Scadenza_Fattura__c`,
  whose `Pagata__c` is `P` or `E`, and drives order line → tranche from it. ⚠ ~~Working tree only,
  not committed or deployed~~ — **committed 06/10 as `731c7ac`**; verify on one Ri.Ba. invoice in UAT.
  🟢🔑 **[The Performance Plus UAT](notes/meetings/2026-10-05%20UAT%20Performance%20Plus%20e%20Gestione%20date%20pagamento.md)**
  (15:01 CEST, ~2h01m, Aurel Mrruku · Elena Spini · **Fabrizio Paganelli · Elisa Migliano · Sabatino
  Rinaldi · Marco Montesi**) drove activation end to end and **signed through DocuSign in
  production, live**. **Nine rulings.** 🟢🔑 **The "free plan, three envelopes" finding was the wrong
  account**: there are **two** DocuSign accounts, the integration must use the Pienissimo user not
  `amministrazione`, and Sabatino Rinaldi states a contract for **2,500 envelopes a year**. Quotes
  00000002 and 00000003 completed from Prod the same afternoon
  ([OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md)).
  🟢 **Renewals bypass DocuSign** — client-confirmed, and only the summary table is sent.
  🔴 **New: [OI-207](notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)**
  — unit list price, quantity, unit of measure, line discount and net price are **absent from the
  quote screen and the quote**; required on every layout, community page and document, plus the
  logo. ⚠ The client's own workbook specified all of them. 🔴 **New:
  [OI-208](notes/items/OI-208%20Overdue%20and%20upcoming%20payments%20are%20not%20distinguished%20on%20the%20contract.md)**
  (`scaduto` vs `a scadere`) and
  **[OI-209](notes/items/OI-209%20Mexal%20anagrafica%20updates%20only%20propagate%20when%20an%20order%20is%20sent.md)**
  — ⚠ whose fix, a **nightly erp→sfdc anagrafica batch, is `F-2` in the client's own workbook since
  July**, the third documented design in four days that the build overlooked.
  🔑 **[The Lead session](notes/meetings/2026-10-05%20Check%20Data%20Import%20Lead%20e%20Contact.md)**
  (17:15 CEST, ~1h10m, with **Matteo Distaso** and four client-side) reviewed the `Lead` object
  field by field — **six rulings**: `Settore` → `Tipologia di attività` (**21 values, arrived**,
  [OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md)),
  dedup on email + phone with **P.IVA mandatory at conversion**, consents down to two flags, UTM
  hidden, and a list of fields deleted. 🟢 Matteo Distaso owes the hidden-field mapping for the two
  prioritised forms **by tomorrow morning** — the first dated step on
  [OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md) in nine weeks.
  🔴🔑 **The contested rule was rebuilt before the client was consulted.** Elena Spini previewed
  _"passare da un link per ordine a un link per edizione"_ as a proposal for **06/10 10:00** — and
  commit **`4a6fe3f` landed at 17:39 CEST the same evening**, one Event Link per Order-Campaign
  pair. Aurel Mrruku had conceded at 10:01 that `Event_Invitation__c.Campaign__c` was taking
  _"la prima campagna che ha trovato"_, so **the client's objection was correct on the merits**
  ([OI-203](notes/items/OI-203%20The%20client%20contested%20the%20agreed%20ticket%20logics%20before%20confirming%20them.md)).
  🟢🔑 **First written client acceptance this project has had**: Marco Montesi on the Blueprint,
  13:20:02Z — _"direi che torna tutto, giusto tre precisazioni"_. ⚠ **Nobody has answered his three
  questions**, one of which the Performance Plus UAT answered hours later in another room
  ([the Blueprint](notes/The%20Business%20Blueprint%20delivered%20to%20the%20client.md)).
  🟢🔑 **The owed field spec exists, written by the person who was owed it** — Fabrizio Mastracci
  posted both send logics to the marketing DM, and his query adds `Status = 'Assegnato'`, closing
  problem #4 of the logic document's own risk table unasked
  ([the send contract](notes/The%20marketing%20ticket%20send%20logics%20as%20written%20by%20Marketing.md)).
  🔑 **Four of that table's ten problems are now closed** — and ⏸ **the first marketing mail is
  stopped by Elena Spini** at 18:28:50 CEST pending tomorrow's call
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
  🟢 **Anita Aga's `73fe1bc`, `49b5401` and `eee1788` are all in `DevMain`** — last night's red is
  closed. ⚠ **07/10 double-books the client**: the WooCommerce/Mexal UAT runs 10:00–13:00 and the
  Kreosoft call 12:15–13:00.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **211**.
  — [trace](notes/traces/Source%20trace%202026-10-05%20nightly.md)

- 🟢 **2026-10-05 — [OI-199](notes/items/OI-199%20The%20ticket%20send%20flag%20fields%20are%20split%20across%20Asset%20and%20Order.md) closed in Prod.** `Ticket_Sent__c` and `Ticket_Sent_Date__c` now exist on `Asset`
  (`0AfSW000001HiiP0AS`). The Marketing Cloud selection is `Ready_for_Ticket_Dispatch__c = TRUE AND
Ticket_Sent__c = FALSE` on Asset. The unused `Order` copies are deleted in Prod and UAT, and UAT is aligned. ⚠ The `Order_Record_Page`
  activation (Assets list on the Order) was sent as `0AfSW000001Hign0AC`; result unverified.
- 🟢 **2026-10-04 (later) — Prod is set up for the marketing round trip.** Landing Page site
  published, guest granted the three page controllers, `TEST MKT` data (6 orders, 13 tickets,
  6 Event Links) with nothing sent to Mexal, Sales app nav aligned with UAT, quote aging job
  scheduled. 🔴 **Found late:** UAT's profiles hold many org-only grants (layout assignments,
  Product2 record types, Agente product fields) that never reached source or Prod — the merge
  needs Aurel Mrruku. — [OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)
- 🟢🔑 **2026-10-04 — UAT-plus-`DevMain` is deployed to Pienissimo Prod.** Deploy
  `0AfSW000001Hf1N0AS`, 606 components, 157/157 tests, **83.9%** coverage; UAT re-synced
  (174/174, 83.6%). The UAT-only components were brought into branch `DevMain_uatToProd`;
  51 stale tests were repaired. In Prod `Standart` was renamed `Vendita_Standard` and
  `Recall_Tutor` deactivated — ⚠ **deleting it is still a Setup click**. ⚠ `Send_After__c`
  is no longer set on invitations since `5b19caa`. `Campaign_Record_Page` still waits for
  API 68. — [the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)

- 🔴 **2026-10-02 — the ERP vendor defined the payment states and the repository counts only one of
  them, the client rejected the logics it was asked to confirm, and a second signature document went
  out.** Nightly sweep, watermark 2026-10-01T22:00Z. **A client UAT, two internal sessions, four
  client mails.** Build claims are repository arithmetic against `DevMain` **`6778b58`**.
  🔴🔑 **New: [OI-201](notes/items/OI-201%20Ri.Ba.%20payments%20are%20read%20as%20unpaid%20because%20only%20P%20counts.md)**
  (gating) — Mirko Merendi confirmed in writing at 15:11Z that Mexal's `stato_pagamento` has exactly
  three values (empty, `P`, `E`) and that **`E` = Ri.Ba. issued counts as paid, like `P`**.
  `MexalScadenzarioSearchService.cls:205` matches **only `P`**. So for anyone paying by Ri.Ba. the
  tranche never goes `Pagata`, the tickets never go `Disponibile`, the order never reaches
  `Incassato`, the opportunity never closes won and the Performance Plus contract under-reports what
  was collected — permanently. Aurel Mrruku has already seen `E` in live data, and
  `Scadenziario (GET)` is on the client UAT agenda for **07/10**.
  🔴🔑 **New: [OI-203](notes/items/OI-203%20The%20client%20contested%20the%20agreed%20ticket%20logics%20before%20confirming%20them.md)**
  (gating) — the confirmation [OI-200](notes/items/OI-200%20The%20client%20was%20asked%20to%20confirm%20logics%20whose%20open%20points%20were%20removed.md)
  waited for **arrived as a rejection**. Fabrizio Paganelli and Sabatino Rinaldi: _"non ci torna il
  paragrafo Regole di Business Aggiuntive, sia il punto 1 che il punto 2"_, plus the `Rinuncia` part —
  the **multi-event aggregation per order**, logics the 30/09 UAT confirmed with them in the room.
  🟢 Which document they meant is settled: the Blueprint has no such paragraph, so it is the 01/10
  logic document, replied to on the wrong thread. 🔴 **ROMI's answer is to persuade, not to revisit** —
  a live demonstration at Monday's existing meeting instead of the Wednesday call they asked for, and
  the client has not yet agreed to that substitution.
  🔑 **[The Business Blueprint](notes/The%20Business%20Blueprint%20delivered%20to%20the%20client.md)
  was delivered at 13:55:56Z, dated 02/10 and carrying signature lines for ROMI Srl and Pienissimo
  Srl** — read in full for the first time after eight days on the unreachable list. It enumerates
  Fase 2, fixes two profiles, confirms the asset state machine at **seven values** (so `Inviato` is
  independently gone), and **states no go-live date**. ⚠ It also carries six divergences, among them
  the WooCommerce sync trigger reverting to COMPLETATO-only (superseded 27/08), two different
  marketing subdomains, and `Rinuncia` at **header** level one day after the logic document said
  per edition.
  🟢 **[The 02/10 client UAT](notes/meetings/2026-10-02%20UAT%20WooCommerce%20e%20Bundle.md) worked** —
  Sabatino Rinaldi drove checkouts through to Salesforce and four assets generated. **Six agreements**,
  including Anticipay before Mexal on the inbound path, billing data to Account/Contact, and sync-error
  mail with flags. New from it: **[OI-204](notes/items/OI-204%20WooCommerce%20payment%20codes%20need%20a%20mapping%20table%20to%20Mexal.md)**
  (WooCommerce → Mexal payment-code table) and
  **[OI-202](notes/items/OI-202%20Anticipay%20does%20not%20recognise%20sole%20traders%20absent%20from%20the%20registro%20imprese.md)**
  — Fabrizio Paganelli flagged that sole traders outside the registro imprese are not recognised by
  Anticipay, and nobody picked it up.
  🔴 **[OI-199](notes/items/OI-199%20The%20ticket%20send%20flag%20fields%20are%20split%20across%20Asset%20and%20Order.md)
  did not move** — the fields are still split, the spec Fabrizio Mastracci was owed **today** has not
  appeared, and the deploy weekend starts tomorrow. 🟢 One hypothesis is closed:
  [the Campi Oggetti workbook](notes/The%20Campi%20Oggetti%20Flussi%20e%20Utenti%20workbook.md) was
  read in full and **does not** answer the object question — but it does name
  `Data invio automatico biglietti` on `Campagna Figlia`, a send date with a documented home since
  July that the built design ignores.
  🔴 **New: [OI-205](notes/items/OI-205%20The%20tranche%20carries%20no%20value%20so%20the%20client%20cannot%20see%20what%20each%20one%20is%20worth.md)**
  (the tranche has no amount, on every tranche) and
  **[OI-206](notes/items/OI-206%20The%20Insoluto%20concept%20has%20no%20invoice%20due%20date%20and%20no%20invoice%20record.md)**
  (the Blueprint promises `Insoluto` reporting; there is no invoice record and no persisted due date,
  and the reports were built then removed).
  ⚠ **Anita Aga's two commits are not in `DevMain`** — `73fe1bc` carries the sync-error mail and the
  Mexal-created flag agreed with the client that morning, `49b5401` the vendita-da-palco logic. A
  weekend deploy from `DevMain` ships neither.
  ⚠ **Elena Spini's status post revises the estimate to 25 days to finish** and states go-live 21/10,
  _"i requisiti continuano a cambiare"_ and _"sforiamo con i giorni a disposizione"_. New dates:
  **12/10 everything in PROD**, **16/10 Marketing ticket UAT**, client autonomous testing from next
  week, phase-2 quote to follow.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **207**.
  — [trace](notes/traces/Source%20trace%202026-10-02%20nightly.md)

- 🔑 **2026-10-01 — the agreed logic is in writing and with the client, the send flag was built on the
  wrong object, and `Inviato` was dropped a day after it was agreed.** Nightly sweep, watermark
  2026-09-30T22:00Z. **Three ROMI-internal sessions, no client meeting** — the client's only
  involvement was receiving a mail.
  🔑 **[The agreed Asset and ticket send logic document](notes/The%20agreed%20Asset%20and%20ticket%20send%20logic%20document.md)
  exists** — the specification [OI-197](notes/items/OI-197%20The%20ticket%20send%20flag%20and%20the%20Inviato%20asset%20state%20are%20agreed%20and%20unbuilt.md)
  was deferred on. Elena Spini wrote it overnight, reviewed it with Aurel Mrruku at
  **[Interna](notes/meetings/2026-10-01%20Interna.md)** (10:01 CEST, 40m29s) and **mailed it to
  Fabrizio Paganelli, Rebecca Marmo, Sabatino Rinaldi and Marco Montesi at 18:25Z asking for written
  confirmation of the logics.** 🔴 **No next client meeting is booked** — the mail says so itself.
  🔴🔑 **New: [OI-199](notes/items/OI-199%20The%20ticket%20send%20flag%20fields%20are%20split%20across%20Asset%20and%20Order.md)**
  (gating) — the three send fields were built six hours after the document named them, **split across
  two objects**: `Ready_for_Ticket_Dispatch__c` on `Asset`, `Ticket_Sent__c` and
  `Ticket_Sent_Date__c` on **`Order`** (`5b19caa`, PR #73). The agreed Marketing Cloud query
  `Ready = TRUE AND Sent = FALSE` **cannot be run**, and **one boolean on the Order cannot say that
  three of five tickets were sent** — which after OI-196 is the normal case. ⚠ **The internal review
  predicted exactly this, in writing, six hours before the commit.**
  🔴 **New: [OI-200](notes/items/OI-200%20The%20client%20was%20asked%20to%20confirm%20logics%20whose%20open%20points%20were%20removed.md)**
  — the document exists in two versions and the client's copy drops both the internal
  `POSSIBILI PROBLEMI` table (🟢 correct) **and the seven points headed `Open point da confermare con
il cliente` (🔴 not)**. The people meant to answer them were not shown them; among them **when the
  link goes out**, whose current wording would open nomination up to eleven months early — a case
  Fabrizio Paganelli excluded at the UAT.
  🔴 **`Inviato` is withdrawn.** Aurel Mrruku re-offered the eighth state; Elena Spini declined —
  _"più che assegnato. Va bene, chi se ne frega."_ **One day after the Post UAT agreed it, between the
  same two people, and neither named it a reversal**
  ([OI-74](notes/items/OI-74%20Asset%20state%20machine.md)). `AssetStatus` stays at seven values.
  🔑 **`Rinuncia` is per edition** — third granularity in three days; renouncing an edition renounces
  tickets a later tranche has not yet revealed ([OI-75](notes/items/OI-75%20Ticket%20availability%20rule.md)).
  🔑 **Chronological tranche sequencing is new in writing**: an unpaid September tranche blocks
  November's tickets even if November is paid. ⚠ Attributed to Pienissimo with **no date or meeting
  cited**, and [OI-198](notes/items/OI-198%20The%20asset%20does%20not%20say%20which%20tranche%20paid%20for%20it.md)
  still has no tranche field to evaluate it with.
  🟢🔑 **[OI-188](notes/items/OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md)
  is built** — `Product_Category_Rule__mdt` plus `Product2.Categoria_Articolo__c`, merged via PR #72;
  `QuoteManageProductsController` filters the picker from the metadata, so categories are
  configuration, not code. **This is the `4f672a2` diff flagged last night** — and it serves OI-188,
  **not** [OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md).
  🟢 **[Pre UAT](notes/meetings/2026-10-01%20Pre%20UAT.md)** (17:10 CEST, ~1h33m, Aurel Mrruku · Elena
  Spini · Anita Aga · Rexhina Hysi) drove a bundle end to end in the sandbox and produced **two dated
  commitments**: **production over the weekend 03–04/10** with records created from Monday, and a
  **four-hour end-to-end check Thu 08/10 10:00–13:00** — ⚠ **two days after go-live**
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)). Aurel
  Mrruku's field spec for Fabrizio Mastracci is now **due 02/10**.
  🔴 **Competenza ranges may not overlap between sibling editions** — a 2027-mapped product threw a
  live error; and ⚠ the year-boundary risk is mitigated by _widening_ ranges, which collides with that
  very constraint ([OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)).
  🔴 **A third asset silently failed to generate** on a clean test bundle; no cause established, no
  item raised in the room.
  ⚠ **The negative-discount restriction was removed**, so any price can be entered; no compensating
  check was discussed.
  ⚠ **[OI-194](notes/items/OI-194%20The%20ticket%20is%20a%20signed%20participation%20document%20not%20just%20a%20QR%20code.md)
  and [OI-195](notes/items/OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)
  went undiscussed for a third consecutive day** — both gating. ⚠ And the new filename-prefix contract
  for the ticket PDF means the send picks a document **by name** off an asset that will also carry
  OI-194's seven-page document.
  ⚠ **Delivery health, stated by both leads**: Aurel Mrruku worked to 00:24, has _"quattro progetti in
  rilascio … e nessuno sta andando bene"_, and answered _"Mai."_ when asked when the rebuilt component
  would be ready; Elena Spini intends to escalate that the project is _"fuori controllo"_.
  ⬛ **Correction: go-live is 21/10, not 06/10.** The register has carried
  `go_live: 2026-10-21` since OI-124 (ROMI moved it in writing on 08/09, Fabrizio
  Paganelli acknowledged on 09/09). **6 October is the date the UAT window closes.**
  The 01/10 entry said 06/10 and so did `AGENTS.md`; both are corrected. Elena
  Spini's 02/10 status post independently states 21/10.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **201**.
  — [trace](notes/traces/Source%20trace%202026-10-01%20nightly.md)

- 🔑 **2026-09-30 — the ticket UAT ran with the client in the room, and it reversed two things ROMI
  had already decided.** Nightly sweep, watermark 2026-09-29T22:00Z. **Client contact resumed** after
  the 29/09 blackout: eight speakers, five Pienissimo-side.
  🔴🔑 **[UAT Biglietti Asset Campagne ed Eventi](notes/meetings/2026-09-30%20UAT%20Biglietti%20Asset%20Campagne%20ed%20Eventi.md)**
  (14:00 CEST, ~1h55m, Aurel Mrruku · Elena Spini · Fabrizio Mastracci · **Fabrizio Paganelli ·
  Rebecca Marmo · Sabatino Rinaldi · Elisa Migliano**). 🔑 **The payment gate is now a client
  directive at tranche granularity**: no ticket, QR or nomination request may leave unless that
  tranche's invoice is paid and collected — _"solo ed esclusivamente quando la fattura collegata
  quella tranche è stata integralmente pagata"_ — and inside a bundle each event's tickets release
  on their own tranche, _"sennò agli eventi non viene nessuno"_
  ([OI-74](notes/items/OI-74%20Asset%20state%20machine.md),
  [OI-75](notes/items/OI-75%20Ticket%20availability%20rule.md)).
  🟢🔑 **[OI-196](notes/items/OI-196%20Whether%20tickets%20are%20sent%20when%20the%20buyer%20names%20only%20some%20participants.md)
  is resolved, against ROMI's own 29/09 design**: a buyer who names three of five **gets the three**,
  the other two stay `Disponibile` and are burned near the event. The client's written funnel exit
  rule wins, and the reminder ladder Rebecca Marmo actually runs **already checks partial
  registrations** — the all-or-nothing rule was built on a premise that was false.
  🔴🔑 **The mapping window becomes the competenza dates** and, as Aurel Mrruku said out loud,
  _"non possiamo avere diversi biglietti su diverse edizioni sullo stesso ordine"_ — Fabrizio
  Paganelli: _"Ma infatti deve essere così."_ **That reverses the per-order-line property he himself
  confirmed on 26 August**, and neither man acknowledged it; costed at half a day, unbuilt, and the
  mapping is still at **13 of 51**
  ([OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)).
  🔑 **[Post UAT](notes/meetings/2026-09-30%20Post%20UAT.md)** (16:09 CEST, ~1h23m, ROMI-internal,
  called ten minutes after the client left because _"è esploso il mondo su sto flusso"_) specified the
  whole Salesforce→Marketing Cloud send contract — a boolean flag on **at least one** confirmed
  participant, a Marketing Cloud query on it, a **per-participant transactional** send, a post-send
  write-back, and an eighth asset state **`Inviato`**. 🔴 **New:
  [OI-197](notes/items/OI-197%20The%20ticket%20send%20flag%20and%20the%20Inviato%20asset%20state%20are%20agreed%20and%20unbuilt.md)**
  (gating) — **none of it exists** at `DevMain` `0b6b828`, Aurel Mrruku owes Fabrizio Mastracci the
  spec with no date, and the paid-ticket filter is deferred pending a document Elena Spini owes.
  🔴 **New: [OI-198](notes/items/OI-198%20The%20asset%20does%20not%20say%20which%20tranche%20paid%20for%20it.md)**
  (gating) — the Asset has **no field naming its tranche**, so the client's own gate cannot be
  computed; `Fattura_Pagata__c` is a bare checkbox. ⚠ And the gate will first be tested against
  **invoices forced by hand**, not against Mexal.
  🟢 **The document stack reached `DevMain`** — `e2bdb1f`, `1e1ab6d`, `963e582` merged via PRs #69
  and #71, verified by ancestry, closing yesterday's 🔴
  ([OI-185](notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)).
  🔴 **The cambio nominativo is still unbuilt and was not discussed.**
  🟢 **The 60-day send figure finally has an author** — Sabatino Rinaldi, at the **27 May kickoff**,
  read back from Aurel Mrruku's own notes; the standing warning that ROMI chose it for the client is
  withdrawn ([OI-81](notes/items/OI-81%20Event%20communication%20funnel.md)).
  🔴 **Multi-day events are still undecided, and the first one is dated**: Pienissimo Live runs
  **24–26 November** on a single check-in, Mastery splits across April and May and needs multiple
  entries ([OI-146](notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)).
  🟢 **Production by Mon 05/10 re-committed** with the marketing owner present
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
  ⚠🔑 **[OI-194](notes/items/OI-194%20The%20ticket%20is%20a%20signed%20participation%20document%20not%20just%20a%20QR%20code.md)
  and [OI-195](notes/items/OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)
  — both gating, both raised last night — were not discussed at either session.** The participation
  document was the reason yesterday's sweep called the UAT at risk, and the UAT came and went
  without it.
  ⚠ Aurel Mrruku, on his own process: the UAT tests ran _"troppo tardi rispetto ai test con i
  clienti"_, and he finished ticket generation at **04:00** the previous morning.
  ⚠ **Item ids OI-189–OI-193 remain reserved**; the next free id is **199**.
  — [trace](notes/traces/Source%20trace%202026-09-30%20nightly.md)

- 🔑 **2026-09-29 — the ticket turns out to be a document the record had forgotten, and `Firmato`
  finally reached `force-app`.** Nightly sweep, watermark 2026-09-28T22:00Z. **Pienissimo was
  unreachable all day** (their biggest company event), so every source below is ROMI-internal.
  🔴🔑 **[Pre UAT: Check giro MKT](notes/meetings/2026-09-29%20Pre%20UAT%20Check%20giro%20MKT.md)**
  (09:31 CEST, 56m06s, Aurel Mrruku · Elena Spini · **Fabrizio Mastracci**) opened the artifact the
  participant actually receives: **`Pienissimo_Scheda di Partecipazione ai corsi_da firmare.pdf`,
  handed over by the client on 26 June 2026** — a multi-page document with the QR code, dynamic
  event and participant fields, and _"i Documenti di Iscrizione al corso che sono 7 pagine da
  consegnare al personale al check-in"_. The record, and its technical lead, had carried it as a QR
  code. Elena Spini: _"è la base di tutto questo progetto… noi l'abbiamo dimenticato."_ Seen once in
  the 14/08 sweep, never written into a note
  ([OI-194](notes/items/OI-194%20The%20ticket%20is%20a%20signed%20participation%20document%20not%20just%20a%20QR%20code.md),
  gating). 🔴 **Ticket UAT is 30/09 14:00** and Aurel Mrruku forecast it in the session:
  _"col cavolo che riusciamo domani. Andrà male anche domani."_
  🔴🔑 **New: [OI-195](notes/items/OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)**
  (gating) — flow 1 goes out by **WhatsApp**, which means the community opens **on a phone**, and
  its custom components have **no mobile mockup and no responsive spec**. Aurel Mrruku drew the
  consequence himself and said the channel was new to him; Elena Spini disputed that. The channel
  was in the 20/08 recap — **the mobile consequence never was.**
  🔴 **New: [OI-196](notes/items/OI-196%20Whether%20tickets%20are%20sent%20when%20the%20buyer%20names%20only%20some%20participants.md)**
  — tickets were designed to send **only on full completion**, while the client's own
  `SEGMENTI FUNNEL BIGLIETTI.docx` says a buyer who names one of three **leaves the funnel**. That
  buyer is never chased and never sent anything. On the **30/09** client agenda.
  🟢🔑 **`Firmato` is in `force-app`**, five flags after it was agreed: `f53016d` (Anita Aga) adds it
  to `QuoteStatus` and rewires `QuoteTriggerHandler`, `DocuSignQuoteEnvelopeService` and
  `QuoteAcceptanceController`; on `DevMain` 17:49 CEST via PR #68
  ([OI-151](notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md)).
  🟢🔑 **The participant-document stack was built and a live bug fixed.** A sandbox job rendered
  **789-byte PDFs** at 11:20Z because it ran as the **site guest user**, which cannot render a
  Visualforce page; rebuilt as a platform event handled by an internal run-as user, reported as
  10 Assets → 10 PDFs in ~13 s. 🔴 **`e2bdb1f`, `1e1ab6d` and `963e582` are all on
  `DevMain_exposeEndpoint` with no PR** — `DevMain` carries none of it
  ([OI-185](notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)).
  🔴 **The cambio nominativo is still unbuilt**, and no Prod run-as user has been chosen.
  🟢 **A dated way out of the marketing test block:** Marketing Cloud **cannot be installed in the
  UAT sandbox** at all — the mechanism behind
  [OI-134](notes/items/OI-134%20The%20marketing%20flows%20cannot%20be%20tested%20before%20a%20production%20release.md).
  Aurel Mrruku will load objects and clean test records into **production by Mon 05/10**, with
  `PIENISSIMO - Interna Check PROD per MKT` booked 05/10 09:30
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
  🔴 **The edition mapping still throws**, third occurrence: a sandbox exception at 08:59Z,
  `Nessuna mappatura edizione trovata per il prodotto PIENISSIMO LIVE LIVE`, mapping at **13 of 51**
  ([OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)).
  🟢🔑 **Retrieval correction, second night running: the marketing group DM `C0C38JJ9D1T` is a
  project source** and no prior sweep listed it
  ([the note](notes/The%20marketing%20group%20DM%20is%20a%20project%20source.md)).
  ⚠ **Item ids OI-189–OI-193 are reserved** by an org-status-check that reported them to the dev
  group and committed nothing
  ([the note](notes/Item%20ids%20189%20to%20193%20are%20reserved%20by%20an%20uncommitted%20org%20status%20check.md)).
  ⚠ `TestDataFactory.cls:257` is now a **confirmed** failure, not a risk — four `TicketingTest`
  WooCommerce tests are red in UAT. Recorded only
  ([OI-64](notes/items/OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md)).
  — [trace](notes/traces/Source%20trace%202026-09-29%20nightly.md)

- 🔑 **2026-09-28 — the client was asked whether the Contratto should exist, and answered by
  changing what it is for; the gating WooCommerce order gap was built the same day.** Nightly
  sweep, watermark 2026-09-25T22:00Z.
  🔑 **[Tema Contratti e Open Point](notes/meetings/2026-09-28%20Tema%20Contratti%20e%20Open%20Point.md)**
  (10:02 CEST, 1h03m, Aurel Mrruku · Elena Spini · **Fabrizio Paganelli**) — the session booked
  to put the builder's objection to the client. **The object survives**, because it is the
  **customer's contractual history**, not a per-order appendix: _"un contenitore dove per ogni
  cliente io posso vedere quando è stato attivato da data a data, qual era l'importo complessivo,
  si è pagato tutto."_ Aurel Mrruku accepted it and restated it — _"è collegato al cliente"_.
  **One Contract per order**, the multi-year view read off the Account. `ordinato` / `fatturato` /
  `incassato` from the nightly Mexal reads; **`data di attivazione` manual, and the 12 months run
  from it**; new text fields **`strategist`** and **`digital`** (~15 people, no licences)
  ([OI-141](notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
  [OI-168](notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)).
  🔴 **Still nothing built, and `Firmato` is still absent from `force-app`** — UAT 05/10.
  🟢🔑 **The 25/09 gating gap is closed in the repository.** `0086681` / PR
  [#64](https://github.com/Calm-Coders/pienissimo/pull/64) rewrites `WoocommerceOrderService`
  (+525/−187): bundle orders take their tranches from `Bundle_Tranch__c`, price each line from
  **`BundleComponent__c.Unit_Spread__c`** rather than the WooCommerce payload, and **no longer go
  straight to `Incassato`** — only a tranche-less order does
  ([OI-181](notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md)).
  🔴 **Nothing was run, and no UAT bundle has its components mapped to a tranche — the code now
  refuses such an order by design.** 02/10 is the re-test.
  🟢🔑 **`Standart` → `Standard` is done**, seven runs after it was first flagged: `3bd0801`
  replaces the `Standart` and `Recall_Tutor` opportunity record types with **`Vendita_Standard`**
  and **`WooCommerce`**, adds **`Plus_Attivazione_Rinnovo`** and `Origine_WooCommerce__c`
  ([OI-182](notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md)).
  🔴 **UAT records still point at the deleted types; nothing remapped them.**
  🟢 **QR generation built** (`AssetQrService`, `BarcodeGenerator`, `TicketQrImage`) by Rexhina
  Hysi — but **not** the cambio-nominativo regeneration, and ticket UAT is **30/09**
  ([OI-185](notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)).
  🔑 **New: [OI-188](notes/items/OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md)**
  (gating) Performance Plus is identified by the Mexal **`categoria articolo`**: **`C10`
  attivazione, `C11` rinnovo**, `C20` an ordinary sale. No new field needed — Aurel Mrruku
  withdrew his own mapping-table proposal. 🔴 **Fabrizio Paganelli owes new article codes carrying
  a tranche count and could not do it on 28/09; no date, UAT 05/10.**
  🟢 **Credit notes and the payment correction are Fase 2 with the client's own agreement**, and
  his reason is new: **Mexal has no order behind a credit note** — dual manual entry — which he
  asked ROMI to verify and **nobody was assigned**
  ([OI-157](notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)).
  🔑 **Permissions ruled by the client: `tutti vedono tutto` at record level, edit access is what
  gets restricted — one profile plus permission sets, no role hierarchy.** His reason is a Zoho
  incident that **stopped his invoicing for days**. 🔴 **The user list was the session's other
  purpose and was never asked for**
  ([OI-186](notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)).
  🟢 **`rifiutato` settled:** the state stays, the reason becomes **`sostituito da altro
preventivo`** ([OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md)).
  🟢 **DocuSign credentials arrived** 10:27Z, chased by Fabrizio Paganelli himself — **values not
  recorded anywhere** ([OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md)).
  🟢🔑 **`#tproj-pienissimo` exists after all — `C0B5T3RB4FM`.** Three runs called it missing;
  `slack_search_channels` cannot find it, message search and a direct read can
  ([the channel note](notes/The%20Pienissimo%20Slack%20channel%20and%20its%20id.md)). Its 28/09
  status carries **PROD by 12/10** for the 16/10 marketing UAT and **Infopoint deferred to Fase 2**
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md),
  [OI-161](notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)).
  ⚠ **Elena Spini still does not know DevMain went to Prod on 28/09** and is planning against 12/10.
  🔴 **Pienissimo is unreachable 29/09** (their biggest company event); next contact 30/09.
  ⚠ A Slack DM at 13:01 says _"Fabrizio ha confermato per domani mattina"_ — **contradicting what
  he said in the recorded call.** Unresolved.
  — [trace](notes/traces/Source%20trace%202026-09-28%20nightly.md)

- 🟢🔑 **2026-09-28 — `DevMain` is deployed to Pienissimo Prod.** 142 tests, 88.8% coverage,
  deploy `0AfSW000001H1aD0AS` (461 components), commit `23443cd`
  ([the resolved coverage risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)).
  **Before anyone uses Prod:** assign `Full_Permission` (0 assignments, without it the new
  fields are invisible); load the `Integration_Configuration2__c` rows (none, so Mexal,
  Anticipay and DocuSign are inert); point the DocuSign Named Credential away from
  `demo.docusign.net` and enter the credentials; re-deploy `Campaign_Record_Page` after the
  October release. 🔴 Once the config rows exist, **every new Order starts the live Mexal chain**,
  and the historic-order migration will too.
  🔴 [Mexal writes fail after their own log insert](notes/risks/Risk%20-%20Mexal%20writes%20fail%20after%20their%20own%20log%20insert.md):
  the shipping address and the nightly payment sync cannot complete.
  🟢 The quote-acceptance email no longer links to the UAT site.
- 🟢🔑 **2026-09-25 evening — the gating bundle-tranche gap was built the same day it was
  found, and the Contratto was narrowed to Performance Plus only.** Nightly sweep,
  watermark 2026-09-25T13:00Z.
  🟢 **PR [#62](https://github.com/Calm-Coders/pienissimo/pull/62) merged to `DevMain` at
  18:07 CEST** (`a5f9370`): new object **`Bundle_Tranch__c`** — a tranche template on the
  bundle product, with `Data_Scadenza__c` _"copied to the quote tranche created from this
  bundle template"_ — plus `BundleTranchController`, the `bundleCreateTranch` LWC, and
  `Tranche__c.Bundle_Tranch__c` joining an inherited quote tranche back to its template
  ([OI-181](notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md),
  still gating: **the WooCommerce order side is not in the diff**). The same PR brought the
  **Campaign fields and the `Campagna_Figlio` record type** onto `DevMain`, for the 30/09
  session.
  🔑 **[Interna post UAT](notes/meetings/2026-09-25%20Interna%20post%20UAT%20Contratto%20e%20Fase%20Due.md)**
  (17:00 CEST, 1h05m, Aurel Mrruku · Elena Spini) walked the Business Blueprint:
  the Salesforce **`Contract` object is `Performance Plus` only**, created at **`Firmato`**
  (not at Mexal transmission), `stato` reduced to `nuovo`/`rinnovo` read off the opportunity
  record type — and **its builder argued it should not exist**, since the Mexal returns
  update the tranches, which already hold the financial state. Put to Fabrizio Paganelli
  **Mon 28/09 10:00**, asking for the Zoho structure to replicate
  ([OI-141](notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
  [OI-168](notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)).
  🔑 **Tranche states read live out of the org: `aperto` · `parzialmente pagato` · `pagato`**
  — the blueprint had all three wrong — and the order reaches `Incassato` only when **every**
  tranche is `pagato` ([OI-50](notes/items/OI-50%20Tranche%20object.md)).
  🟢 **The Business Blueprint was not sent to the client**, because the morning session had
  changed the quote state machine and the bundle logic
  ([OI-179](notes/items/OI-179%20The%20Business%20Blueprint%20goes%20to%20the%20client%20with%20unchecked%20points.md)).
  🔴 **Marketing UAT moved twice more, to Fri 16 October** — past the 13/10 approval deadline
  — with the client told in writing that the marketing flows will be tested **in production
  after the switch**
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
  🔴 **New: [OI-185](notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)**
  (gating) the cambio nominativo regenerates the ticket as a **new asset with a new QR
  code**, and Aurel Mrruku says it is not ready for the **30/09** ticket UAT ·
  **[OI-186](notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)**
  roles, profiles and the **user list were never agreed with the client** ·
  **[OI-187](notes/items/OI-187%20The%20UAT%20testbook%20is%20with%20the%20client%20for%20comment.md)**
  the UAT testbook is with the client for comment, with no date on it.
  🟢 **Fase 2, by ROMI decision and unconfirmed by the client:** note di credito, storni and
  payment correction ([OI-157](notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)).
  ⚠ **`Firmato` is still not in `force-app`**, and the Contract creation now depends on it.
  — [trace](notes/traces/Source%20trace%202026-09-25%20nightly.md)
- 🟢 **2026-09-25 — the order goes `Incassato` when every tranche is `Pagata`** (Aurel
  Mrruku), and the Opportunity then closes won. Written into `OrderItemTriggerHandler` on
  `DevMain`, not deployed; register v1.6 `ORD-14` replaces the manual administration step
  ([OI-69](notes/items/OI-69%20Order%20state%20model.md)).

- 🔴🔑 **2026-09-25 — second UAT session: the recall flow works, but stage-sale bundles
  need tranches on the bundle, and nobody built that.**
  [UAT Recall Tutor e Bundle](notes/meetings/2026-09-25%20UAT%20Recall%20Tutor%20e%20Bundle.md)
  (2h13m50s). A stage sale has no quote, so ROMI's quote-only tranches cannot give a
  WooCommerce order its tranches. The agreed fix is to define tranches at bundle creation,
  estimated at **about a week**
  ([OI-181](notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md), gating).
  `Recall Tutor` becomes a `WooCommerce` type with a Recall/Pack Tutor origin
  ([OI-182](notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md)).
  The bundle's year is now the **anno accademico** (a reversal,
  [OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)). **02/10 becomes
  the WooCommerce re-test and marketing moves to 07/10**
  ([OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
  Marco Montesi asked for part of the session to be redone. PR #59 put **both agent
  fields on `DevMain`**
  ([OI-178](notes/items/OI-178%20Two%20agent%20field%20implementations%20exist%20on%20two%20branches.md)).
  — [trace](notes/traces/Source%20trace%202026-09-25.md)

- **2026-09-24 — ATECO and Agent commission category in UAT:** the third
  Account ATECO field (`Ateco Stato Attivita`) was deployed and 377 source
  values loaded; code and description were already present on 1,141 and 1,134
  imported Accounts. The existing User commission-category field was filled
  on eight of nine inactive Agent users; the ninth has no source value. Nicol's
  conflicting source categories were resolved by the user's explicit choice.
  Full read-back found zero mismatches and no new Mexal customer-update job.
  See [OI-112](notes/items/OI-112%20Whether%20Anticipay%20returns%20the%20ATECO%20code.md),
  [OI-165](notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md)
  and [OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md).

- **2026-09-24 — commercial Account fields in UAT:** commission category,
  zona, activity type and seasonal checkbox deployed on Account. Of the 8,140
  eligible `Account_NEW` rows, 8,138 categories and 181 activity types were
  loaded with zero mismatches; zona had no source values and seasonal has no
  source column. The data jobs created **zero Mexal customer-update queueables**.
  See [OI-165](notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md),
  [OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
  and [OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md).
  Last updated: 2026-09-24 (nightly sweep — first UAT session, and a Business Blueprint) · Source of record: [notes/](notes/)

## Where the project stands

- 🔑 **2026-09-24 — the client accepted the whole commercial chain on the first day of UAT,
  and a Business Blueprint appeared that the record had never heard of.** External sweep,
  watermark 2026-09-23T22:00Z.
  🟢🔑 **[UAT: Lead e Opportunità](notes/meetings/2026-09-24%20UAT%20Lead%20e%20Opportunita.md)**
  (24/09 15:00 CEST, ~2h08m, Marco Montesi · Fabrizio Paganelli · Sabatino Rinaldi ·
  Elena Spini · Aurel Mrruku) ran **lead → conversion → opportunity → quote → tranche →
  PDF → Community acceptance → DocuSign → order, end to end.** **Nothing in it was
  rejected.** Twelve rulings, including 🔑 **a new quote state `Firmato`** at which the
  order is generated
  ([OI-151](notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md)),
  the agent **mandatory to reach `Qualificato`**, and Closed Won **only at incasso**.
  🟢 **Three unknowns closed by demonstration:**
  [OI-164](notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
  **RESOLVED** (both record types present; Elena Spini's two-state `Diretta` path delivered
  exactly as asked),
  [OI-163](notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
  **a duplicate rule fired and the client approved it**, and
  [OI-174](notes/items/OI-174%20ROMI%20mail%20blocks%20DocuSign%20envelopes%20to%20the%20dev%20team.md)
  **answered — a client-domain recipient received and signed**, so the block is ROMI-side
  only. 🔑 The same passage explains the missing DocuSign credentials: Elisa Migliano
  _"non sapevo dovessi darvi le credenziali"_.
  🔴 **Two defects, live in front of the client.** **Every form lead is typed `Diretta`**
  ([OI-176](notes/items/OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md)),
  and **the first DocuSign send never left** because the products were not in the edition
  mapping — the same fault as the 11:13Z sandbox Apex exception. The matching code
  **throws rather than degrading**, so an unmapped product aborts the whole chain
  ([OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)); the
  mapping is at **13 of 51** with ticket UAT on 30/09.
  🟢🔑 **[OI-173](notes/items/OI-173%20San%20Marino%20fiscal%20transcoding%20table.md) RESOLVED
  in 22 minutes** — the rule keys on `residenza fiscale` from the **two-letter ISO on the
  ragione sociale, not the billing address**; `Nazioni e Residenza Fiscale.xlsx` and
  `Codici Pagamento.xlsx` arrived the same morning. 🟢 Mirko Merendi supplied the Mexal
  API field names, with **`valuta` and `cod_listino` mandatory on create, fixed to 1**
  ([OI-159](notes/items/OI-159%20Mexal%20order%20fields%20Salesforce%20does%20not%20populate.md)).
  🟢 The client **confirmed the natura article codes in writing**
  ([OI-154](notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)),
  though the legend arrived as a screenshot for the third time.
  🔴 **NEW — [OI-179](notes/items/OI-179%20The%20Business%20Blueprint%20goes%20to%20the%20client%20with%20unchecked%20points.md):
  a ten-chapter Business Blueprint with its own signature block** appeared at 18:10Z and
  goes to the client on 25/09, carrying **seven `● Check con Aurel` markers**, material new
  to the record (two WooCommerce instances, legacy QR codes dying with Zoho, 20 hours of
  training), and **`Firmato` missing from its own quote-state table**.
  🔴 **NEW — [OI-180](notes/items/OI-180%20Client%20UAT%20users%20are%20withheld%20until%20a%20director%20review.md):
  the client has no UAT logins** until Daniela Morgese reviews the product, indicatively
  **6 October — the day the UAT window closes**.
  🔴 **NEW — [OI-177](notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md):
  the marketing UAT needs production**, and the Aurel Mrruku ↔ Fabrizio Mastracci hand-off
  is stalled with each waiting on the other.
  🔴 **NEW — [OI-178](notes/items/OI-178%20Two%20agent%20field%20implementations%20exist%20on%20two%20branches.md):
  two agent fields on two branches** — `Codice_Agente_Esterno__c` on `DevMain` with 8,140
  accounts carrying it, `Agente__c` on `DEV_LeadAgenteBundle`, **and the client was shown
  the second**. 🟢 That branch **now has a PR (#59)**; PR #60 carries the Mappatura
  Edizione rewrite. 🔴 `Standart` unchanged, sixth run, with UAT records being created now.
  — [trace](notes/traces/Source%20trace%202026-09-24%20nightly.md)

- **2026-09-24 — Account_NEW UAT import:** 8,140 VAT-bearing Accounts loaded,
  457 source rows without VAT excluded; nine inactive Agent users linked through
  `Account.Agente__c`, eight with `User.Agente__c` populated from the source.
  See [OI-165](notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md)
  and [OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md).
  **The update of existing Accounts triggered a Mexal customer callout (HTTP 204)
  from UAT to the live endpoint; ERP reconciliation is needed.** See
  [the risk](notes/risks/Risk%20-%20the%20Mexal%20integration%20is%20developed%20against%20the%20production%20ERP.md).
  Production migration remains open.

ROMI is migrating Pienissimo from **Zoho CRM to Salesforce**. Zoho expires
**31 October 2026**. **Go-live Fase 1 is 21 October** — moved by ROMI in writing
on 8 September, acknowledged by Fabrizio Paganelli on 9 September, and the
register now says 21 October in both languages
([OI-124](notes/items/OI-124%20Go-live%20moved%20from%206%20to%2021%20October.md), register `v1.5`).
**UAT 24 September – 6 October**, approval by 13 October. The calendar was re-validated by the client on 22/09. Requirements went to
sign-off on 2026-08-06.

- 🔑 **2026-09-23 — the night before UAT: the client settled what migration means, and
  the defect that opens UAT is still open.** External sweep, watermark 2026-09-22T22:00Z.
  🟢🔑 **[OI-146](notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)
  is RESOLVED, and the six-day-old trigger is discharged.** Fabrizio Paganelli put his own
  written request — an ingressi conversion factor on the product — to the group in person at
  [Check Data Import](notes/meetings/2026-09-23%20Check%20Data%20Import.md); Aurel Mrruku
  answered _"di anagrafica articolo, no, di anagrafica campagna"_ and Elena Spini ruled the
  whole mechanism **Fase 2**. **Fase 1 is one ticket, one entry, six-day Mastery included**
  ([the decision](notes/decisions/Decision%20-%20ingressi%20live%20on%20the%20campaign%20edition%20and%20are%20Fase%202.md)).
  ROMI's suspension and the client's expectation finally agree.
  🟢🔑 **Migration has a perimeter for the first time
  ([OI-172](notes/items/OI-172%20Historical%20quotes%20and%20offers%20are%20not%20migrated.md)).**
  Elena Spini: _"Una cosa super importante… tutto ciò che non è un ordine non verrà portato
  su Salesforce."_ **Only historic orders migrate**; quotes and offers start ex novo — so
  🔴 **the tutors must re-key every pending quote by hand, and Marco Montesi was not in the
  room.** 🟢 1,010 articles loaded by Bulk API the same day, zero failures.
  🟢 **[OI-159](notes/items/OI-159%20Mexal%20order%20fields%20Salesforce%20does%20not%20populate.md)
  answered in 20 hours** — Fabrizio Paganelli annotated Mirko Merendi's list field by field:
  Salesforce owes **tipologia pagamento** and **agente**, Mexal's own procedure fills five,
  and `ratei di riga` is headroom with no current case. The Italian e-invoicing branch was
  held over to **24/09 10:00 with Mirko Merendi**
  ([OI-173](notes/items/OI-173%20San%20Marino%20fiscal%20transcoding%20table.md)).
  🔴 **[OI-164](notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
  is still live.** The cause was published to the dev group at 10:26 CEST; at **18:28 CEST**
  Elena Spini wrote _"il rt è sempre blank"_. The fix is now scheduled for **the morning of
  the UAT day**, and she added a second expectation the same evening — the `Diretta` record
  type should show only `New` and `Qualificato`.
  🔴 **NEW — [OI-174](notes/items/OI-174%20ROMI%20mail%20blocks%20DocuSign%20envelopes%20to%20the%20dev%20team.md):
  ROMI's mail gateway is blocking DocuSign envelopes** to Aurel Mrruku and Rexhina Hysi,
  found in the internal dress rehearsal. **DocuSign is the second half of the 24/09 session**
  and nobody has tested whether a client-domain recipient is affected.
  🟢 **[OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
  is built after all** — `Agente__c` on Account, Lead, Quote and User plus the
  conversion-blocking validation rule, `7eab757` at 18:47 CEST. ⚠ **On a branch with no PR**,
  without `zona` or `categoria provvigioni cliente`, and the rule still blocks conversion
  while the client considers it.
  — [trace](notes/traces/Source%20trace%202026-09-23.md)

- 🔑 **2026-09-23 — org check the day before UAT: the client will test something
  other than what `DevMain` holds.** Read-only, Pienissimo UAT, 08:01–08:40Z,
  `DevMain` at `61f2a53`.
  🔑 **[OI-164](notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
  root cause found.** The Web-to-Lead creator, `Amministratore Pienissimo` on the
  System Administrator profile, sees **neither Lead record type** and does not hold
  `Full_Permission`, the only grant. All 4 web leads of 22/09 are untyped. **This is a
  configuration fix, due before 24/09.**
  🔴 **[OI-170](notes/items/OI-170%20DevMain%20is%20ahead%20of%20UAT%20on%20the%20Lead%20conversion%20and%20quote-line%20paths.md)
  — merged but never deployed.** UAT runs the 21/09 `LeadConversionQueueable`, so
  **every converted Opportunity becomes `Standart`** and OI-150's picklist does nothing.
  The _"check-only deploy"_ changed nothing. The quote reopen-to-Bozza rule is missing
  as well.
  🔴 **[OI-171](notes/items/OI-171%20A%20bundle%20discount%20was%20deployed%20to%20UAT%20from%20no%20commit.md)
  — deployed but never committed.** A bundle discount in Manage Products went into UAT
  at 08:00Z through the shared `ROMI COMPANY` login, and it is in no commit. **Commit
  it before any `DevMain` deploy.**
  🟢 The Mexal chain and all credential metadata **are in source now**, and the
  14/09 org-only finding is closed. Edition mapping is at 13 of 51. Quote ageing is
  scheduled. DocuSign runs.
  🔴 Still true: the Mexal chain has never run in UAT (0 of 45 orders, the
  `isSandbox()` guard, **Mexal UAT 6/10**). `Contract` has zero fields (**UAT 5/10**).
  0 of 31 Assets have a QR (**ticket UAT 30/09**). Coverage is **0 of 7,756**.
  ⚠ **Correction:** [OI-169](notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)'s
  conversion-blocking validation was announced, not built. No agent field exists
  anywhere.

- 🔑 **2026-09-22 — five sessions in one day, and the correction matters more than
  any of them.**
  🟢🔑 **Last night's headline was wrong, and the record is now right.**
  [OI-143](notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)
  said an administration user must re-key tranche dates by hand into Mexal. **No
  re-keying is required.** Fabrizio Paganelli demonstrated on Mexal that a Plus sale
  is **already n order lines of the same article code, each with its own `data
scadenza`**, and the order _"passa paro paro su Mexal"_. Invoice date and due date
  **are not meant to coincide** — the line date is commercial, administration invoices
  on the 1st for a line due at month end. **The join key is structural, not the date**:
  Mirko Merendi named the fields (invoice ← sigla + numero ordine; scadenziario ←
  codice cliente, serie, numero, data documento). And 🔴 **matching on the date would
  have been actively wrong** — a Ri.Ba. returned unpaid regenerates the due date.
  Aurel Mrruku: _"tutte le complicazioni che avevo previsto non succedono più."_
  **The manual-re-keying trigger is discharged by the premise dissolving, not by an
  artifact.**
  🟢 **[OI-144](notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)
  is RESOLVED** — bundles already reach Mexal as their component lines; the total is
  spread weighted by listino and quantity with a manual per-line override. 🟢 **The
  agreed Plus mechanism is a tranche count on the product**
  ([OI-167](notes/items/OI-167%20Plus%20orders%20explode%20from%20a%20tranche%20count%20on%20the%20product.md)),
  **demonstrated working the same evening.** 🔴 What survives is one hop:
  **which order _line_ a payment settles**
  ([OI-166](notes/items/OI-166%20The%20order%20line%20needs%20a%20shared%20identifier%20for%20Mexal.md)).
  🟢 **[OI-154](notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)
  corrected too — `natura articolo` IS the classification**, a four-way code
  (genera biglietto / solo bundle, and their negations). 🔴 The legend arrived as
  **two screenshot-only mails** no tool here can read.
  🔴 **A whole integration surfaced that the record did not contain: the event
  check-in app.** Andrea Parmeggiani runs a **custom Android scanner** over REST to
  Zoho; nothing establishes what reads a QR code. Asset update agreed, **Infopoint
  deferred to Fase 2**, nothing built, **ticket UAT 30/09**
  ([OI-161](notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md),
  [OI-162](notes/items/OI-162%20Infopoint%20and%20orphan%20tickets%20are%20deferred%20to%20Fase%202.md)).
  Elena Spini: _"di questa app non ne hanno mai parlato."_
  🔴 **Two days before Lead UAT, leads land with no record type** — Elena Spini's
  form test at 18:18 CEST
  ([OI-164](notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)) —
  and **Lead conversion still has no duplicate rule**
  ([OI-163](notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)).
  🔴 **Contract logic has not been started at all** and `Contratto` is on the
  client-validated **5 October** UAT agenda
  ([OI-168](notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)).
  🔴 **Data migration was never planned or estimated**
  ([OI-165](notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md)),
  with go-live 21/10 and Zoho expiring 31/10.
  🔴 **Four more classes flipped to `without sharing`** in a commit that says so
  (`ab47b42`, PR #55) — five in the quote stack now
  ([OI-156](notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)).
  🟢 The same commit **automates the 5-day quote ageing**, the first movement on the
  quote state machine in fifteen days.
  🟢 **[OI-158](notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)
  is RESOLVED** — it was an oversight when the dates were rewritten; WooCommerce is
  folded into **Fri 25/09**, and the client re-validated the calendar. 1 October is
  gone (San Marino holiday); 6 October now also covers **Anticipay**.
  🔴 **`Standart` is now inconsistent with itself**: the new Lead record type is
  `Standard`, the Opportunity one is still `Standart`. **UAT opens in two days.**
  🔴 **The `ingressi` suspension is five days old, and the client asked in writing for
  an ingressi conversion factor on the product**
  ([OI-146](notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)).
  🟢 **DocuSign metadata reached `DevMain`** (PR #54 merged 07:38Z) and the
  quote → DocuSign → signed → order chain **ran end to end** in the pre-UAT session.
  — [trace](notes/traces/Source%20trace%202026-09-22.md)

- 🔑 **2026-09-21 — the client came back, UAT is on the calendar, and the one
  integration everyone assumed was solved turns out to have no automated path.**
  **Four days swept (18–21/09), six meetings drilled, the busiest window of the
  project.**
  🟢 **The eight-day client silence ended on 18/09 and has not resumed.** Fabrizio
  Paganelli, Elisa Migliano and Sabatino Rinaldi all wrote or attended;
  **Fabrizio Paganelli is now the project referent** in place of Sabatino Rinaldi
  ([the change](notes/people/Sabatino%20Rinaldi%20-%20Pienissimo%20project%20lead.md)).
  🔑🔴 **[OI-143](notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)
  — Mexal exposes no field through which Salesforce can set an invoice due date.**
  `data scadenza riga` and `Data scadenza PG` are not related one-to-one; `Scad PG`
  derives from the payment method. Because Fabrizio Paganelli ruled that **invoices
  are created by hand**, the invoice date does not exist until a person types it —
  so an administration user must **read the tranche dates in Salesforce and re-key
  them into Mexal on every bundle and Performance Plus order**, and the date is the
  only key joining invoice to tranche. Andrea Di Cicco: _"se è un processo manuale
  ci stanno possibilità di errori"_. 🔴 **Put to Fabrizio Paganelli at 16:00 on
  21/09 and cut off after two minutes** when Daniela Morgese pulled him out. **The
  client has confirmed manual invoicing and has not been told what it costs them.**
  🔴 And a bundle cannot carry n tranche dates as one line, so **bundles must be
  split into n order lines**, changing the bundle total calculation
  ([OI-144](notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)).
  🟢🔑 **[OI-49](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md) is
  RESOLVED, and the 17/09 finding is superseded.** On 18/09 Sabatino Rinaldi
  rejected the merged `add-to-cart` link — the shop builds carts with **Funnel
  Kit** — and gave the real anatomy: **the funnel name, not a product id**. He also
  answered both questions he had been owing since 16/09 by removing their premise
  (**one product or bundle per link**; multi-product deferred). Rebuilt two hours
  later in `479d076`, merged in PR #50, and **proved end to end with the client on
  21/09**: an order reached Salesforce and linked to its Opportunity. 🔴 The
  failures on the way are the finding — **products with no SKU and SKUs absent from
  Salesforce**, and the green path ran on a zero-price gift article.
  🔑 **UAT is booked and confirmed.** Proposal 18/09, client confirmation 21/09,
  **six invitations sent 21/09 16:43–16:53Z**: 24/09 Lead e Opportunità · 25/09
  Preventivi · 30/09 Biglietti, Campagne ed Eventi · 02/10 Flussi MKT · 05/10
  Performance Plus + date pagamento · 06/10 Integrazione Mexal. **Approval by
  13/10, go-live 21/10.** 🔴 **The seventh topic — WooCommerce and the checkout
  link — was never booked**
  ([OI-158](notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)).
  🔴 **There is no full UAT sandbox.** Aurel Mrruku, 18/09: _"non abbiamo una
  full"_ — everything called UAT is a **Partial Copy**, and the order-to-Mexal
  chain is switched off in every sandbox
  ([OI-153](notes/items/OI-153%20There%20is%20no%20full%20UAT%20sandbox.md),
  [OI-137](notes/items/OI-137%20The%20order%20to%20Mexal%20chain%20is%20disabled%20in%20every%20sandbox.md)).
  🟢🔴 **The client delivered the Zoho migration data** on 21/09 — eight tables
  including **Lead** and **Locali**, the gaps six sessions had left open — **and
  the `ARTICOLI` classification is empty**: no ticket flag, no bundle flag. Aurel
  Mrruku: _"Non ha fatto niente, praticamente."_ 40 of 43 ticket products stay
  unmapped with ticket UAT on 30/09
  ([OI-154](notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)).
  🔴 **`QuoteTriggerHandler` is now `public without sharing` on `DevMain`** — one
  line inside a 1,068-line commit about something else, no requirement, no
  description, adjacent to a guest-user permission failure nobody connected to it
  ([OI-156](notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)).
  🟢 **DocuSign metadata reached source** (PR #54, open) with **no secret** — and
  against the demo environment, so a production swap is owed. The client's DocuSign
  contract arrived 21/09; credentials still owed.
  🔴 **`Standart` is still misspelt** in six places on `DevMain` including the
  record-type API name. **UAT opens in three days.**
  🟢 **Order lines finally have a booking** — `Logiche Spacchettamento Righe`,
  22/09 11:00 — and `Test Mexal` with Mirko Merendi follows at 15:00. **Those two
  hours decide the tranche design.**
  🟢 **PR #49 was closed unmerged**, so `main` stays clean; ⚠ **PR #53 repeated the
  mistake** on 21/09 and was closed seconds later.
  — [trace](notes/traces/Source%20trace%202026-09-21.md)

- 🔑 **2026-09-17 (evening) — the busiest build day of the project, and the
  internal session that drove it.**
  🔑 **[`[PIENISSIMO] - Follow-up Interno`](notes/meetings/2026-09-17%20Follow-up%20Interno.md)**
  (17/09 14:15 CEST, **ROMI only**, ~1h22m against a one-hour booking; Aurel
  Mrruku, Elena Spini, Fabrizio Mastracci — **Andrea Di Cicco declined**)
  produced **six agreed rulings**: Data Cloud bypassed in favour of the
  `event invitation` object, rinuncia blocked once an asset is filled in,
  **three Opportunity record types**, **a bundle product locks the rest of the
  order**, **fractional product records** for instalment-paying high-value
  courses, and **a Contract record created automatically for Performance Plus
  and attivazione/rinnovo orders**. ⚠ **No Pienissimo attendee** — the
  constraints are explicitly held for client validation on Friday's call.
  🟢🔴 **The build moved further in one afternoon than in any previous day.**
  **PR #48 merged 14:29Z** — `4132dab` is on `DevMain`, so the
  **guest-reachable `Incassato` write is gone from source**
  ([OI-136](notes/items/OI-136%20Public%20participant%20link%20can%20mark%20an%20order%20Incassato.md));
  the _question_ nobody answered is not. **PR #47 merged 15:01Z** — the
  **WooCommerce link generator** and the **three record types**
  ([OI-140](notes/items/OI-140%20Three%20Opportunity%20record%20types.md)) landed.
  🔴 **But the link generator emits the anatomy the 27/08 session replaced** —
  `?add-to-cart=…&sf_opportunity_id=…` with the Woo product id **typed by hand**,
  where the record says the link carries the opportunity id alone and the tutor
  never types an id
  ([OI-49](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)).
  🔴 `Standart` is misspelt in both the API name and the label, before UAT.
  🟢 **Friday is not double-booked and Monday has a pre-UAT test session** —
  `Temi Mexal` 10:00 with Andrea Di Cicco, Parte 6 11:00, and
  `Test Interni Pre-UAT` Mon 16:00–18:00
  ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)).
  🔴 Order lines **still have no booking**; the design diagram moved a **tenth**
  time at 17:20Z and was not re-read.
  — [trace](notes/traces/Source%20trace%202026-09-17%20evening.md)

- 🔑 **2026-09-17 (nightly) — a second cited source turns out to document a
  design the build left behind.**
  🔑 **[`Integrazione_Salesforce_WooCommerce.docx`](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)
  was edited this morning at 07:40Z** and no run had recorded it — the timestamp
  sat inside the window the 11:00Z run swept. Read in full: **nothing in it was
  answered.** The same **five points to agree** are still open, it still
  specifies the **mu-plugin v1.0.0** and the **long comma-concatenated URL** that
  27/08 superseded, and **neither answer owed by Sabatino Rinaldi since 16/09 is
  in it**. Its _Esempio 2_ is a multi-product offer built the old way, so the
  file is a record of the abandoned design, not an answer. Who edited it is
  **unknown** — Drive returns no last-modifying user.
  🔴 **So two cited `source:` documents now describe superseded mechanisms** —
  this one and [the design diagram](notes/The%20newest%20design%20diagram.md)
  (`DGM-2`). The difference: **this one is still being touched.**
  🟢 Everything else is quiet. **Zero Pienissimo across Slack, Gmail, Fathom and
  the build** in the ninety minutes swept; **one commit, the interactive run's
  own.** ⚠ **`[PIENISSIMO] - Follow-up Interno` was still running** as this
  sweep executed, so its artifact — if any — belongs to the next run.
  🔴 Standing and a day worse: client silent by mail an **eighth** day,
  `#tproj-pienissimo` **fourteen** days stale and still saying 6 October,
  `4132dab` still PR-less, order lines still unbooked with Parte 6 tomorrow.
  — [trace](notes/traces/Source%20trace%202026-09-17%20nightly.md)

- 🟢 **2026-09-17 — the mail gap closed with nothing in it, and two sources
  that had gone unread for weeks were finally read.**
  🟢 **Gmail was reconnected**, and the five unswept days (11–17/09) contain
  **zero client mail** — the last message from `@pienissimo.com` is 09/09. The
  feared unread answer to the four blocking decisions of 08/09 does not exist;
  the client has simply been **silent for eight days**, with the Mexal
  credentials, the event list, the article codes and the prices all still owed.
  🟢 **The data-model workbook was read** at its Parte 5 version: the product
  rulings are in it and `LIVELLO_0` has values at last, but
  [`Tipologia Attività`](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md)
  is now **mandatory, global and empty**, its TO-DO marker deleted without the
  values arriving. **The four gaps — Ordine, Utenti, Profili, the initial-load
  plan — are untouched for a sixth session.**
  🔴 **[The design diagram](notes/The%20newest%20design%20diagram.md) was decoded
  after five skipped runs, and it has absorbed nothing in three weeks.** Not one
  ruling from Parte 1–Parte 5 is in it, the participant link still carries the
  **Account ID** that `BIG-18` was superseded for, and both cells stale since
  26/08 are still stale. It is still cited as `DGM-2`, the `source:` of several
  register rows.
  🟢 **Friday is not double-booked** — Parte 6 (Campagne/Lead) holds the slot
  alone, so the Lead table finally gets its session and **order lines have no
  booking at all**.
  ⚠ An **internal dev sync on 16/09 15:00** surfaced only from the calendar mail,
  so the previous run's "that is the entire evidence" on the `Incassato` removal
  was wrong — a venue existed, though no artifact from it does.
  🔴 Still open: `4132dab` has **no PR**, so the guest-reachable write stays on
  `DevMain`; **five** questions now sit behind
  [Andrea Di Cicco](notes/items/OI-139%20Andrea%20Di%20Cicco%20is%20winding%20down%20with%20four%20integration%20questions%20unanswered.md),
  who declined today's internal.
  — [trace](notes/traces/Source%20trace%202026-09-17.md)

- 🟢🔴 **2026-09-16 — the client opened the product and quote registries, and the
  most severe finding of the night before disappeared from the code without a
  decision.**
  🟢 **[Data Model Parte 5](notes/meetings/2026-09-16%20Data%20Model%20Parte%205.md)**
  (client-facing, 11:00 CEST, **2h21m30s** against a two-hour booking; Elena
  Spini, Elisa Migliano, Aurel Mrruku throughout — **Fabrizio Paganelli left at
  ~00:06**, **Sabatino Rinaldi absent**) produced **ten rulings**, the most any
  single session has. Products: superfluous fields deleted (**San Marino has no
  VAT** and Mexal uses fixed exemption codes), unit of measure `NR` whole
  numbers, **product active state owned by Salesforce and never overwritten by
  Mexal**, and **`natura` mapping to `genera biglietto` + `is bundle`** through
  a custom transformation.
  🔑 **A won quote and its accepted order freeze** — no line, price or article
  code changes after acceptance
  ([OI-138](notes/items/OI-138%20Quotes%20and%20orders%20freeze%20once%20the%20order%20is%20accepted.md)).
  **Nothing builds it, no register row says it**, and it cannot be a blanket
  lock: the tranche roll-up that merged the same morning must keep writing.
  🔑 **`Codice agente`, `classificatore rete` and `codice zona` are historicised
  on the quote and the order** — the **third** independent statement of the
  freeze rule, now binding the preventivo too — while `Creazione Ordine cliente`
  still has **nowhere on the wire to put them**
  ([OI-110](notes/items/OI-110%20Agent%20and%20network%20fields%20are%20missing%20from%20the%20Mexal%20order%20call.md)).
  🟢 **`Tipologia attività` gets a source at last** — a global picklist on the
  **Locale** Account, pre-filling the quote
  ([OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md));
  🔴 selecting a locale becomes mandatory on the quote and most Accounts have no
  child yet.
  🔴 **Complex tutor quotes have no tranche mechanism.** Elisa Migliano: tutors
  build multi-line quotes whose due dates do not match Mexal's monthly invoices
  and **explain the instalments by hand in the quote PDF's notes field**. The
  record had been assuming tranches are a bundle property; the client corrected
  it. Deferred to Friday ([OI-50](notes/items/OI-50%20Tranche%20object.md)).
  🔴 **Sixth session with no Utenti, no Profili, no initial-load plan and no Lead
  table** ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)); order
  **lines** deferred. ⚠ **Friday 18/09 is double-booked** — Parte 4 put
  Campagne/Lead with Rebecca Marmo there, Parte 5 put order lines.
  🟢 **PR #45 merged 08:21:19Z (`0d2b779`)** — the ORD-03/AC-06 tranche roll-up is
  on `DevMain`. ✅ **And the 15/09 claim that nothing granted
  `Edit_Mexal_Synced_Admin_Fields` was wrong**: `400c195` granted it in the same
  commit, outside the diff hunks that were read. 🔴 The real defect is narrower —
  **only `Full_Permission` grants it**, the all-access developer set, so
  amministrazione is served by neither option available
  ([OI-117](notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)).
  🟢🔴 **The `Incassato` button is gone — `4132dab` (Rexhina Hysi, 09:24:55 CEST),
  3 insertions / 122 deletions, a complete removal of the write path.** 🔴 **It is
  on `DEV_ComponentBundle` only, with no pull request**, so the guest-reachable
  write to `Order.Status` is still on `DevMain` and still in UAT. ⚠ **Why is
  recorded nowhere**: the 15/09 report landed 23:51 CEST, the commit is 09:24 the
  next morning, and **that ordering is the whole of the evidence**. A person
  acted; **no person ruled**, and Elisa Migliano still has not been asked
  ([OI-136](notes/items/OI-136%20Public%20participant%20link%20can%20mark%20an%20order%20Incassato.md)).
  🔴 **`QuoteAcceptanceController` is untouched** — a working
  `/gestione-preventivo?quoteId=…` URL on a raw record id was pasted into Slack
  at 14:21 CEST.
  🔴 **Both integration counterparts went off the board the same day.** Andrea Di
  Cicco was told he could _"lentamente staccare"_ at 18:04 CEST with **four**
  questions behind him — OI-110 (14 days), OI-102 (8 days), OI-125, OI-135, three
  of them answerable by nobody else at ROMI
  ([OI-139](notes/items/OI-139%20Andrea%20Di%20Cicco%20is%20winding%20down%20with%20four%20integration%20questions%20unanswered.md)).
  **Sabatino Rinaldi is on tour and not answering WhatsApp** — and he owes two new
  answers on the checkout link
  ([OI-49](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)). **UAT opens
  in seven days.**
  ⚠ **PR #47 open** (`7cabe51`, Anita Aga, +883, no description) — Indirizzo
  Spedizione endpoint and a Nuovo Preventivo action. `DEV_ComponentBundle` adds
  quote PDF generation and an acceptance-email action, **hard-coding quote status
  spellings in two more classes** — four since 09/09, and
  [OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md) is unruled for
  a seventh day.
  🔴 **Gmail unreachable for a third consecutive run** — the mail watermark stays
  at **2026-09-11T22:00Z**, now a **five-day** unswept window on the channel every
  substantive client event has arrived through.

- 🟢🔴 **2026-09-15 — three pull requests in one day, and the integration stopped
  being runnable in the environment meant to accept it.**
  🟢 **PR #43 merged 08:07:04Z (`23f1375`)** — the whole order-to-Mexal chain, the
  OI-117 lock, the article sync and both named credentials are on `DevMain`. The
  same morning's org check reports **all 48 repository Apex classes deployed, 44
  token-equivalent to UAT**, and `MexalHttpClient` absent from both sides, so the
  14/09 orphan question resolves as **no orphan**.
  [The custody risk is closed](notes/risks/Risk%20-%20the%20Mexal%20order%20integration%20exists%20only%20in%20the%20org.md);
  🔴 DocuSign credentials remain org-only.
  🔴 **`1830fce` switches the chain off in every sandbox** — an unconditional
  `if (isSandbox()) return;` at the entry point, merged five minutes before PR #43.
  **UAT is a sandbox, UAT opens 23 September, acceptance is due 13 October** — so
  the first end-to-end order run would be **in production, after acceptance**
  ([OI-137](notes/items/OI-137%20The%20order%20to%20Mexal%20chain%20is%20disabled%20in%20every%20sandbox.md)).
  🟢 It is a real answer to the production-ERP risk; ⚠ the reason is **inferred** —
  no commit message, PR description or message says so. 🔴 It is asymmetric: a
  sandbox can still write **customers** to Mexal production.
  🟢🔴 **PR #44 merged 13:43:52Z (`f51365b`, Rexhina Hysi, +2,487)** — the
  invitation and participant stack reaches source, and the public link moves from
  raw Account/Campaign ids to a **64-hex per-invitation token**, superseding
  **BIG-18** in practice (register and both prose documents updated).
  🔑🔴 **But the same public page can set `Order.Status = 'Incassato'`** —
  `ParticipantRegistrationController` is `public without sharing` and the guest
  page renders a "Segna ordine incassato" button. Strong token, unbounded
  authority: no expiry, no revocation, no attribution, **no requirement authorises
  it and nobody has discussed it**
  ([OI-136](notes/items/OI-136%20Public%20participant%20link%20can%20mark%20an%20order%20Incassato.md)).
  🟢 **PR #45 opened 16:07:59Z (`400c195`, Anita Aga, +2,290, still open)** — the
  **tranche roll-up exists at last**: `Pagata` only when every line is `Paid`,
  which is `ORD-03`/`AC-06` verbatim, fed by the Mexal scadenzario
  ([the build](notes/objects/The%20Mexal%20payment%20return%20and%20tranche%20roll-up.md)).
  🟢 It also fixes **OI-117's principal** — a custom permission instead of a
  literal profile name — 🔴 which nothing yet grants.
  🔴 **A third unscheduled batch** joins the scheduler nobody has called.
  🔴 **First test run in 42 days: 37 pass, 4 fail**, all four blocked by OI-121's
  missing edition mappings; **0 covered / 5,095 uncovered / 0%**, measured before
  the day's 4,777 new lines.

- 🟢🔴 **2026-09-14 evening — the whole org-only chain reached source control
  seven hours later, and brought the missing lock with it.** **`e06a1b4`**
  (Anita Aga, 18:05 CEST, `DevAnita`) — **PR #43, open and unmerged**: **40 files,
  +2,057 / −143**
  ([the build](notes/objects/The%20order%20to%20Mexal%20integration%20chain.md),
  [the risk](notes/risks/Risk%20-%20the%20Mexal%20order%20integration%20exists%20only%20in%20the%20org.md)).
  🟢 **Eight of the nine org-only classes, both `Order` fields, and a rewritten
  `OrderTriggerHandler` that calls the Mexal chain** — `AnticipayOrderAutomation`
  deleted. The "a `DevMain` deploy silently reverts the chain" failure ends when
  this merges.
  🟢 **[OI-117](notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)'s
  lock exists after all** — an active `Lock_Mexal_Synced_Admin_Fields` validation
  rule on thirteen administrative fields, **and** a re-entrancy guard
  (`setBypassMexalCustomerUpdate`) so the nightly read cannot bounce back out.
  The morning's "they built the opposite" reading is **superseded: they built
  both.** 🔴 But the principal is a literal profile name, not amministrazione, and
  the lock covers thirteen fields while the push covers four — **nine can still
  diverge silently by the admin path.**
  🟢 **[OI-116](notes/items/OI-116%20Nightly%20Mexal%20to%20Salesforce%20anagrafica%20sync.md)
  has its watermark storage** — four new `Integration_Configuration2__c` fields —
  **and a twin**: an article sync upserting Mexal articles onto `Product2`
  ([the build](notes/objects/The%20Mexal%20article%20sync%20to%20Product2.md)).
  🔴 **Still nothing scheduled.** Committing a `Schedulable` does not schedule it.
  🟢 **`namedCredentials/` exists at last** — `Mexal` and `Anticipay`, with the
  secrets left in the org as merge-field references. 🔴 `DocuSign` still org-only.
  🔴 **`MexalHttpClient` is in neither the commit nor any reference in it**, while
  the org has it — so what landed is a reconciled version, not a raw retrieve.
  ⚠ Inferred from two records; **the org was not opened this evening**.
  🔴 **None of it is on `DevMain`**, and PR #43 has no description and no review.

- 🟢🔴 **2026-09-14 — the Mexal customer PUT was executed from Salesforce, and
  there is no PATCH.** Slack DM Aurel Mrruku ↔ Andrea Di Cicco
  ([OI-125](notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md)).
  🟢 _"ho testato direttamente da SF e va todos bien"_ (12:07:44) — the update
  works; `PUT /clienti/{codice}` returns **204 No Content** with the data in the
  headers, exactly as the built code assumes.
  🔴 **_"Non c'è la patch"_** (15:18:38) — every update is a full-body replace, and
  Aurel's own objection, that a full PUT may overwrite Mexal's auto-populated
  fields, **is unanswered**.
  🔑🔴 **It was run against Mexal production.** _"ricordati che è sempre
  produzione"_ (12:07:03), after a customer record had already been created there
  from Salesforce
  ([the risk](notes/risks/Risk%20-%20the%20Mexal%20integration%20is%20developed%20against%20the%20production%20ERP.md)).
  **No Mexal test environment appears anywhere in this record**, and the nightly
  scheduler is one `System.schedule` call from running against it.
  🔴 **_"poi per la creazione di un ordine chi devo avvisare ?"_ (12:08) went
  unanswered** — new
  [OI-135](notes/items/OI-135%20Who%20must%20be%20told%20when%20Salesforce%20starts%20creating%20Mexal%20orders.md).

- 🔴🟢 **2026-09-14 — an org-status-check found the entire
  order-to-Mexal integration built in the org and in no branch of this
  repository.** **Nine Apex classes**, roughly **28,000 characters**, created
  between **09:12 and 10:33 UTC** that morning by Aurel Mrruku, plus two `Order`
  fields ([the build](notes/objects/The%20order%20to%20Mexal%20integration%20chain.md),
  [the risk](notes/risks/Risk%20-%20the%20Mexal%20order%20integration%20exists%20only%20in%20the%20org.md)).
  🟢 **The chain implements the agreed sequence exactly** — Mark Running →
  Anticipay (first order only) → Mexal Customer → Mexal Order. "First order" is
  resolved by query, the Anticipay failure is non-blocking, and every step logs.
  [The 11 September sequencing decision](notes/decisions/Decision%20-%20first%20order%20runs%20Anticipay%20before%20Mexal%20customer%20creation.md)
  is built.
  🟢 **[OI-125](notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md)
  has its caller** — `updateForAccount`, the PUT, fires for an already-linked
  Account. The block comment is gone.
  🟢 **[OI-116](notes/items/OI-116%20Nightly%20Mexal%20to%20Salesforce%20anagrafica%20sync.md)
  got its batch, its scheduler AND its watermark** — `MexalCustomerSyncBatch`,
  `MexalCustomerSyncScheduler`, `MexalSyncCursorService`. The window it was
  blocked on since 3 September is answered in code.
  🟢 **`Integration_Configuration2__c` holds SIX rows, not zero** — all four
  needed by exact name, plus two more. **Every "zero rows" line in this file
  before today was stale**; the scaffolding note is superseded.
  🔴 **Nothing is scheduled.** All **7** `CronTrigger` rows are Salesforce
  platform jobs. OI-116 keeps its diagnosis: **a sync with no schedule** — but it
  is now one `System.schedule` call, not a decision.
  🔴 **The chain has never run.** All **30** Orders carry an empty
  `Mexal_Integration_Status__c`; **2** Accounts have a Mexal code.
  🔴 **A deploy from `DevMain` today would silently revert it.** The repository's
  `OrderTriggerHandler` still calls `AnticipayOrderAutomation`; the org's calls
  the Mexal chain. Nine classes would be orphaned.
  🔴 **[OI-117](notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)
  was answered by building the opposite.** Agreed 3 September as a **lock**; the
  org **pushes** admin edits to Mexal instead. Defensible, unminuted, and it
  leaves two writers on the same fields with no conflict rule.
  🔴 **Coverage: 0 covered, 4,737 uncovered, 0%** — up from 2,957 six days ago,
  the steepest rise recorded. Last test run still 4 August (brief only).
  🔴 **Two permission sets now reference credentials absent from the repo**, not
  one — `Full_Permission` and `Integration_Management`. A clean deploy fails twice.
  ⚠ **Unchanged:** 40 of 43 ticket-generating products still unmapped
  ([OI-121](notes/items/OI-121%20The%20edition%20mapping%20table%20has%20no%20rows%20and%20no%20owner.md)),
  3 invitations still without a recipient, 15 Assets still without a QR.

- 🟢🔴 **2026-09-11 — the Mexal integration started writing, and both pull
  requests were merged the same day.** **PR #39** merged 10:27 CEST, then
  **PR #41** / **`80420cf`** (Anita Aga) opened 17:58 and **merged 18:05** —
  **seven minutes, no description, no review**: **32 files, +1,326 / −193**
  ([the build](notes/objects/The%20Mexal%20customer%20create%20and%20update%20path.md)).
  🟢 **The first code in the project that writes to Mexal.** `POST /clienti` with
  `codice = '501.AUTO'`, the generated code read back from the response headers
  and **written onto `Account.Codice_Cliente_Mexal__c`**.
  🟢 **The read-only guard was extended, not removed** — `READ_ONLY_ACTIONS` still
  refuses write endpoints, and a separate `WRITE_ACTIONS` allow-list holds exactly
  two named actions. Named Credential auth unchanged; the secret still never
  reaches the log.
  🟢 **The duplicate `partita IVA` failure is parsed at last** — the error now
  returns the colliding customer's existing Mexal code instead of an opaque throw.
  🟢🔴 **[OI-116](notes/items/OI-116%20Nightly%20Mexal%20to%20Salesforce%20anagrafica%20sync.md)
  gets its DML** — partial-success `insert`/`update` on `Account`, `Azienda` record
  type stamped, ambiguous matches skipped — but **the nightly job is still
  commented out with the identical blocker**. It moves from _"a read, not a sync"_
  to **"a sync with no schedule"**; the sync window has been unspecified since
  3 September and is now the only thing left.
  🔴 **[OI-125](notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md):
  the PUT is built and nothing calls it** — an already-linked Account throws, and
  the update call sits above it as a block comment.
  🔴 **[OI-117](notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)
  is the day's real exposure.** Two writers now set the Mexal code and **the lock
  is still unbuilt** — the divergence that row predicted, arrived.
  🔴 **`Integration_Configuration__c` → `Integration_Configuration2__c`**, Hierarchy
  → List custom setting, the `SetupOwnerId` resolution deleted. **The `2` suffix is
  permanent**, still **zero rows**, and **four are now needed by exact name**.
  🔴 **The undeployable credential reference reached `DevMain`.**
  `Full_Permission` grants `Mexal_External_Credential-Mexal_Principal` and the repo
  still has **no `namedCredentials/` directory** — yesterday on a branch, today on
  the line everything is built from
  ([the risk](notes/risks/Risk%20-%20integration%20credentials%20exist%20only%20in%20the%20org.md)).
  ⚠ **A decision arrived outside the sweep**, committed straight into the repo:
  [Anticipay before Mexal customer creation](notes/decisions/Decision%20-%20first%20order%20runs%20Anticipay%20before%20Mexal%20customer%20creation.md)
  — first Order runs a **queued** Anticipay → Account update → Mexal create chain.
  **What shipped is a synchronous button on the Account with no Anticipay step**;
  the rule is recorded, not built.
  🔴 **30 Apex classes, 8,193 lines, last test run still 4 August** — and the brief
  now includes a class that **creates records in an external ERP** (brief only).

- 🟢🔴 **2026-09-10 — Fase 1 development was due to end today, and it ends with
  the first Mexal Apex sitting unreviewed on an open pull request.** **PR #39**
  / **`bc2ed5d`** (Anita Aga, pushed 17:58 CEST, PR opened 18:00): **17 files,
  +682 lines, +496 new Apex** — and, as at that evening, **not merged**
  ([the build](notes/objects/The%20first%20Mexal%20integration%20Apex.md)).
  ✅ **It merged at 10:27 CEST the next morning**, and the read-only and no-DML
  readings below were **superseded the same day** — see the 11 September entry.
  🟢 **The first Mexal transport this repository has ever held.**
  `MexalSearchCalloutService` is authenticated by **Named Credential**, keeps the
  secret out of `Integration_Log__c` on purpose, and is **hard-guarded read-only**
  by three independent checks — an action allow-list, a `/ricerca`-suffix refusal
  and POST-only. It cannot write to Mexal by construction. After the sixty-year
  JWT, the first integration built the right way round.
  🟢🔴 **[OI-116](notes/items/OI-116%20Nightly%20Mexal%20to%20Salesforce%20anagrafica%20sync.md)
  gets a read, not a sync.** Fourteen customer fields map onto `Account`, but
  there is **no DML anywhere** — the mapped records are returned in memory and
  stop there — and **the nightly job is commented out by design**, with the code
  naming its own blocker: _"paused while the Mexal sync schedule and date window
  are finalized."_ That window has been unspecified since 3 September.
  🔴 **A permission set now ships a reference to an org-only credential.**
  `Full_Permission` grants `Mexal_External_Credential-Mexal_Principal` and the
  repo has **no `namedCredentials/` directory at all** — so the org-only pattern
  has stopped being an absence and started **breaking deploys**
  ([the risk](notes/risks/Risk%20-%20integration%20credentials%20exist%20only%20in%20the%20org.md)).
  🔴 **`Integration_Configuration__c` still holds zero rows**, and two are now
  needed by exact name. Second OI-121-shaped table in a week.
  🟢 **The unpriced Italianisation decision of 3 September is being built** — every
  user-facing string in the two LWCs, the quick action and two Apex exceptions.
  🔴 **+496 uncovered Apex lines**, estimate past **4,182**, last test run still
  **4 August**, and the brief now includes an **HTTP callout class** for the first
  time (brief only).

- 🔑🔴 **2026-09-10 — the Mexal WEBAPI credential was pasted into Slack, and three
  hours later the code that uses it did the right thing.** Aurel Mrruku sent Anita
  Aga **`Mexal Dev v.2.postman_collection`** by DM at **14:45:51 CEST**; **all
  fourteen requests carry the live Passepartout `Authorization` header**
  ([the risk](notes/risks/Risk%20-%20Salesforce%20integration%20credentials%20were%20circulated%20in%20plaintext.md)).
  **Third credential circulated in plaintext in seven days**, after the WooCommerce
  JWT (04/09) and the sandbox password spoken into a transcript (08/09) — three
  secrets, three channels, three people. **The value is not in this repository and
  must never be.** ⚠ The collection is also the first readable statement of the
  Mexal contract, and it moves five records:
  ✅ **`azienda` is `PIE`, not `PE`** — the 07/09 minute was a transcription slip,
  and this file said `PIE` all along in its 15 July line.
  🔴 **`anno` is now wrong in two directions**: the collection hardcodes
  **`Anno=2025`**, the code sends **`Date.today().year()`** — so `2026` — and
  **nobody has decided**; the original question, whether it is a fiscal-year
  selector, is still unasked.
  🟢 **[OI-125](notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md)
  is answered**: `PUT /clienti/{codice}`, full body, keyed on the Mexal code. It
  stays open — the built code is guarded to POST-on-`/ricerca` and **cannot issue
  it**.
  🔴 **[OI-110](notes/items/OI-110%20Agent%20and%20network%20fields%20are%20missing%20from%20the%20Mexal%20order%20call.md)
  is answered negatively**: the order header carries **no `cod_agente`, `zona` or
  `classificatore rete`** — only the customer does. That **contradicts the
  freeze-on-order commission rule** agreed 3 September. **Ask Mirko Merendi.**
  🟢 **The tranche has a Mexal mechanism at last** — instalments are `FT`
  _evasioni_ of named order rows on a date, not a due-date field, 🔴 and the order
  body carries **no per-line `data di scadenza`**, which is what PR #37 just built
  ([OI-50](notes/items/OI-50%20Tranche%20object.md)).
  🟢 **[OI-109](notes/items/OI-109%20Codice%20destinatario%20SDI%20as%20a%20twelfth%20Anticipay%20field.md)'s
  24-hour ambiguity is settled by build** — `Account.Codice_Destinatario_SDI__c`,
  described as _"restituito da Mexal"_. Mexal, not Anticipay.

- ⚠ **2026-09-10 — a second day of silence on the WooCommerce collection, and this
  time he was in the room.** Andrea Di Cicco was active in the same DM at
  **14:44–14:47 CEST** on other clients and did not answer Aurel Mrruku's 09/09
  chase. Sabatino Rinaldi still holds the **pre-filter** collection, **the
  sixty-year JWT is still unrotated**, no test result has come back, and **UAT
  begins in thirteen days**
  ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).
  ⚠ A different collection did move that afternoon — the Mexal one. Do not confuse
  them.

- 🟢🔴 **2026-09-09 evening — the commercial process automation shipped, and an
  accepted quote finally generates its order.** PR **#37** / **`a53345a`**
  (Anita Aga, merged by Aurel Mrruku **18:41 CEST**): **30 files, +1,499 lines,
  +729 net Apex** ([the build](notes/objects/The%20commercial%20process%20automation.md)).
  It landed **after** the morning's interactive sweep, so no earlier record holds it.
  🟢 **[OI-50](notes/items/OI-50%20Tranche%20object.md)'s central gap since 25 August
  closes**: `QuoteTriggerHandler` copies `Tranche__c` **and** `Data_Scadenza__c`
  from quote line to order line, so `OrderItem.Tranche__c` has a writer at last —
  and the Mexal tracciato gets the `data di scadenza` it demands. **Only
  quote-born orders get one**; WooCommerce and hand-made orders still carry none,
  and **tranche payment aggregation is still the one genuinely unbuilt gap**.
  🟢 **The Opportunity lifecycle exists** — `Qualificato` → `In trattativa (Prev
inviato)` on quote creation, → `Chiusa/Vinta` when the Order hits `Incassato`,
  with an `opportunityCustomPath` LWC. 🟢 **The five values match the register
  character for character** and the close-won rule is the register's own — the
  looser spelling in OI-59's table came from the 06/08 diagram and is the stale
  copy. 🔴 **The Quote states are the disagreement**: the register has never
  matched the built code, **disagrees with itself** (`build_state` carries the code
  spelling), and this commit hard-codes that spelling in a third class
  ([OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md)).
  🟢 **[The Azienda/Locale decision](notes/decisions/Decision%20-%20Account%20record%20types%20split%20Azienda%20and%20Locale.md)
  is now built end to end** — `Locale__c` on Opportunity/Quote/Order, the parent
  normalisation before save, a hierarchy validation rule, and WooCommerce stamping
  the `Azienda` record type.
  🔴 **DocuSign is absent from the entire diff.** The agreed design signs, then
  orders; this orders with no envelope, seven days after
  [OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md)
  found nobody has confirmed the client owns DocuSign. **Ask, do not infer.**
  🔴 **The unauthenticated community page now creates commercial records.** The
  same anonymous click on a bare quote id that used to flip a picklist now inserts
  an Order and its lines and moves the Opportunity
  ([the auth risk](notes/risks/Risk%20-%20the%20community%20pages%20have%20no%20application-level%20authentication.md)).
  Nothing shows this being considered.
  🔴 **+729 uncovered Apex lines**, taking the estimate past **3,686**; two new
  classes carry commercial write paths with no tests, and `OrderTriggerHandlerTest`
  was not updated for the class it covers
  ([the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md),
  brief only). ⚠ **Read from the repository, not the org** — the last org check
  (08/09 16:31Z) predates both this merge and `c877631`.

- ⚠ **2026-09-09 — the filtered WooCommerce collection was chased again and did not
  come.** Aurel Mrruku, 12:26 CEST: _"alla fine non mhai passato la collectioon"_.
  **Andrea Di Cicco has not replied ~11 hours later**, having promised it
  17:00–18:00 the day before. Sabatino Rinaldi still holds the **pre-filter**
  version and **the sixty-year JWT is still unrotated**
  ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).
  The 9–11 September offsite is a sufficient explanation for one day's silence.

- 🟢 **2026-09-09 — the client acknowledged the 21 October plan, the register
  finally moved, and Daniela Morgese is on the thread.** Fabrizio Paganelli replied
  at 07:08Z with four words — _"presa visione e aggiungo Daniela in cc, per sua
  conoscenza"_ — and they do three things.
  ✅ **The date is acknowledged**, in verbatim the phrase Elena Spini asked for, so
  **the register moved to 21 October** in ten places across the YAML,
  `REQUIREMENTS.md` and `REQUISITI.it.md`, in one session, register **`v1.5`**
  ([OI-124](notes/items/OI-124%20Go-live%20moved%20from%206%20to%2021%20October.md)
  is **resolved**).
  🟢 **Daniela Morgese was drawn in by the client, unprompted** — the first
  movement on [the Fase 2 dispute](notes/risks/Risk%20-%20the%20phase%202%20scope%20dispute%20is%20unresolved.md)
  in **sixty-one days**, since the record's standing diagnosis has been that it
  cannot close because it never reached her. ⚠ But _"per sua conoscenza"_ is for
  information, she is cc not addressee, and **there is still no Fase 2 quotation**
  ([OI-83](notes/items/OI-83%20No%20phase%202%20estimate.md) does not move).
  🔴 **The perimeter was not accepted.** A bare acknowledgement settles the date
  and nothing else — exactly what the 08/09 record predicted
  ([OI-128](notes/items/OI-128%20Client%20confirmation%20of%20the%2021%20October%20plan%20and%20the%20Fase%202%20perimeter.md)).
  🔴 **Three of four addressees are silent** — Sabatino Rinaldi, Elisa Migliano,
  Marco Montesi — and **the four blocking decisions got no answer at all**.
  DocuSign blocks the quote flow and **UAT begins in fourteen days**.

- 🔴 **2026-09-08 — the go-live moved to 21 October, the client was told, and the
  answer to yesterday's puzzle is that Gemini dropped the months.** Elena Spini's
  `[ROMI-PIENISSIMO] - Stato Avanzamento Progetto` (14:15Z, to Sabatino Rinaldi,
  Fabrizio Paganelli, Elisa Migliano and Marco Montesi) sets **go-live 21 October**,
  **UAT ready 23 September**, **UAT 23/09–13/10**, **approval by 13/10**
  ([the decision](notes/decisions/Decision%20-%20go-live%20moves%20to%2021%20October%20and%20Fase%202%20is%20declared%20out%20of%20perimeter.md)).
  ✅ **This corrects the 07/09 record**: the internal session's "21 September /
  13 September" were **21 and 13 October** with the month dropped from Gemini's
  paraphrase — a _slittamento_ adding development weeks now fits.
  🔴 **The register is unchanged and was left unchanged deliberately** — the client
  has been asked for written acknowledgement and has not replied
  ([OI-128](notes/items/OI-128%20Client%20confirmation%20of%20the%2021%20October%20plan%20and%20the%20Fase%202%20perimeter.md)).
  🔴 **Fase 2 is declared out of perimeter in writing** — Slide 4 names **GLS**,
  **Teachable** and **Ordini Pienissimo Pro → Zoho**, the last being exactly what
  the client disputed and escalated to Daniela Morgese, **who is not a recipient**
  ([the dispute](notes/risks/Risk%20-%20the%20phase%202%20scope%20dispute%20is%20unresolved.md)).
  🔴 **The Zoho margin halves to ten days**, and 🔴 **UAT starts in fifteen days on
  a build that has never been UAT-tested** — Aurel Mrruku, the same afternoon:
  _"non abbiamo ancora fatto dei UAT noi"_, production release _"almeno un paio di
  settimane"_ ([OI-134](notes/items/OI-134%20The%20marketing%20flows%20cannot%20be%20tested%20before%20a%20production%20release.md)).
  Four blockers were put to the client: **DocuSign licences**, the **form review**,
  the **data model**, and **data migration held in stand-by**.

- 🟢 **2026-09-08 — the locale got a home, the client agreed it, and it was built
  the same evening.** [Data Model Parte 4](notes/meetings/2026-09-08%20Data%20Model%20Parte%204.md)
  (client-facing, 12:01 CEST, **1h25m58s**; Elena Spini, Elisa Migliano, Aurel
  Mrruku — **Andrea Di Cicco absent for the second session**) agreed **locali are
  Account children of the billing company, and only parent companies go to Mexal**.
  That **resolves [OI-123](notes/items/OI-123%20The%20Zoho%20questionnaire%20fields%20have%20no%20home.md)**
  — and cheaply: a record type on an existing object, not the new object the row
  feared. **PR #35 / `c877631`** (Anita Aga, merged 18:21 CEST) shipped
  `Azienda`/`Locale` record types, both hierarchy validation rules,
  `AccountTriggerHandler`, `CommercialAccountResolver` and ten Account fields
  ([the decision](notes/decisions/Decision%20-%20Account%20record%20types%20split%20Azienda%20and%20Locale.md)).
  🟢 Also settled: **contracts and tickets go only to the billing company's
  contatto principale**, **duplicate control moves to the Lead on email AND phone
  in combo**, and the **Opportunity field list is cleaned**. 🟢 **Parte 5 (16/09,
  Prodotti/Preventivi/Ordini) and Parte 6 (18/09, Campagne/Lead, with Rebecca
  Marmo)** are booked at two hours each.
  🔴 **The Lead table is deferred a fifth time**; **Utenti, Profili and the
  initial-load plan are in no booked session**
  ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)). Five sessions, **three
  objects**.

- 🔴 **2026-09-08 — a sandbox password was read aloud into a Gemini transcript,
  and a shared login was handed over.** In
  [Flussi MKT Parte 2](notes/meetings/2026-09-08%20Flussi%20MKT%20Parte%202.md)
  (ROMI-internal, 14:32 CEST, 42m21s) Elena Spini spoke Aurel Mrruku's **UAT
  sandbox password** to unblock One Password, and Fabrizio Mastracci signed in
  **as Aurel Mrruku**. It is transcribed verbatim on Drive and in the recording
  ([the risk](notes/risks/Risk%20-%20a%20sandbox%20password%20was%20spoken%20aloud%20and%20preserved%20in%20a%20meeting%20transcript.md)).
  **The value is not in this repository.** Second credential disclosure in five
  days, fourth authentication finding in six. The durable half is that Fabrizio
  Mastracci **has no user of his own** — and Utenti/Profili is the workbook section
  nobody has opened in five sessions.
  🟢 The session also settled the marketing contract: **`data evento` and `data
invio` go on the invitation record**, so Marketing Cloud never queries the
  Campaign ([the flow](notes/flows/Proposed%20event%20invitations%20for%20participant%20registration.md)).
  🔴 The cost Aurel Mrruku named himself — **triggers to propagate a changed
  Campaign date onto every invitation** — is unbuilt and unestimated.
  🟢 **The tag vocabulary is complete**: `<EVENT>`, `<EVENT>_I`, `<EVENT>CP` and a
  fourth, **`<EVENT>_R` for rinuncia**; only `_R` is a real tag, the rest are CRM-written
  contact properties. 🔴 **The exit rule is a contact-level aggregate, not an asset
  flag** — a holder of three tickets who fills one leaves the funnel
  ([OI-126](notes/items/OI-126%20An%20asset%20flag%20for%20incomplete%20participant%20data.md)).
  🔴 **The WhatsApp templates are not in Rebecca Marmo's material**
  ([OI-133](notes/items/OI-133%20The%20WhatsApp%20templates%20are%20missing%20from%20the%20marketing%20material.md)).

- ✅ **2026-09-08 — the WooCommerce endpoint finally reached the client.** Aurel
  Mrruku mailed Sabatino Rinaldi the Postman collection at 14:17Z, twelve days
  after the client's side was ready and after a Slack reminder from Elena Spini
  that morning ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).
  🔴 **The credentials were not rotated first**, as this record twice asked —
  the sixty-year JWT went to the client unchanged. ⚠ **A newer collection exists
  and this is not it**: forty minutes after sending, Aurel Mrruku asked Andrea Di
  Cicco for the updated one, still missing its filters.

- ⚠ **2026-09-08 — a full-scope org check ran, published nothing, and was
  overtaken by a merge ninety minutes later.** Posted to the dev group 16:31–16:39
  CEST against live UAT versus `c81578f`, **report mode**. Its org-only drift
  findings — `AccountTriggerHandler`, `CommercialAccountResolver`, the record types,
  ten Account fields — **were committed at 17:53 and merged at 18:21**. _An org
  check is a photograph of a moving branch; diff `DevMain` first._ What stands:
  🔴 **40 of 43 ticket-generating products have no active edition mapping** (this
  corrects the older 226/229 denominator), **22 of 27 orders on `Incassato`**
  ([OI-121](notes/items/OI-121%20The%20edition%20mapping%20table%20has%20no%20rows%20and%20no%20owner.md));
  🔴 **0 of 32 order lines carry a tranche** against 34 quote lines, no writer found
  ([OI-50](notes/items/OI-50%20Tranche%20object.md)); 🔴 **0 Assets carry a QR
  value**, 15 Assets, and neither controller invokes signature processing;
  🔴 **the Anticipay failure mail still goes to a hardcoded ROMI address**, 36
  error-flagged logs ([OI-119](notes/items/OI-119%20The%20Anticipay%20error%20notification%20goes%20to%20a%20hardcoded%20ROMI%20address.md));
  🔴 **coverage 0 of 2,957 lines**, last test run still 4 August
  ([the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md));
  and **zero Flows**, confirmed three ways.

- 🔴 **2026-09-07 — the go-live date moved in a room with no client in it, and
  Fase 2 was parked.** The ROMI-internal
  [`Follow-up Interno`](notes/meetings/2026-09-07%20Follow-up%20Interno.md)
  (17:01 CEST; Elena Spini, Aurel Mrruku, Andrea Di Cicco, Fabrizio Mastracci)
  agreed **go-live 21 September 2026, approval by 13 September**, against a
  register that says **6 October** in `CTX-02`, both milestone tables, the `M`
  priority definition and the Fase 2 escalation rule. **Fifteen days earlier**,
  yet described as a _slittamento_ adding development weeks — which only fits a
  plan this repository does not hold. **Nothing was changed in the register.**
  🔴 **Fase 2 is parked until the client confirms payment** — the first movement
  on [the dispute](notes/risks/Risk%20-%20the%20phase%202%20scope%20dispute%20is%20unresolved.md)
  since 24 July, and a ROMI posture rather than a client answer, taken in the same
  session that **deferred the Mexal scadenzario correction path into that parked
  phase**.
  🟢 **Six Mexal decisions make the integration buildable**
  ([the flow](notes/flows/The%20Mexal%20integration.md)): static `azienda = PE` /
  `anno = 2025` header coordinates with basic auth — 🔴 **`anno = 2025` is
  hardcoded against a 2026 go-live and nobody raised it**; a **field filter** on
  the modified-customers POST so the JSON stops breaching size limits; 🔴 **PUT or
  PATCH is required because POST on an existing account fails on a duplicate
  partita IVA**, while the customer is pushed on **every** order creation as an
  empty update ([OI-125](notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md));
  **invoices generated by hand** on Mexal with Salesforce polling non-final ones by
  GET; **manual agent lookup**, chosen to route around Salesforce licence and
  permission problems; and **the shipping address never read back** — so the Parte
  2 mirror is one-directional by design
  ([OI-113](notes/items/OI-113%20Whether%20Mexal%20requires%20both%20addresses%20to%20create%20an%20account.md)).
  🟢 **The edition mapping finally has a _when_**: products loaded from Excel
  first, mapping entered by hand in the days immediately before go-live — still
  **not by whom**, and those days just moved
  ([OI-121](notes/items/OI-121%20The%20edition%20mapping%20table%20has%20no%20rows%20and%20no%20owner.md)).

- 🟢🔴 **2026-09-07 — Data Model Parte 3 ran on Monday, and finished the contact
  registry.** Client-facing, 11:06 CEST, **1h12m02s**
  ([the minute](notes/meetings/2026-09-07%20Data%20Model%20Parte%203.md)). Present:
  Elena Spini, Aurel Mrruku, Elisa Migliano, with **Rebecca Marmo by telephone for
  two minutes**. **Andrea Di Cicco did not attend** — he said so in the group DM at
  09:12:53 CEST — which resolves
  [OI-99](notes/items/OI-99%20Customer%20registry%20deep%20mapping%20session.md)'s
  calendar ambiguity the **first** way: not cancelled, held with a reduced cast.
  🟢 **Consents stay on the Contact; edition participation moves to
  Campaign/CampaignMember**
  ([the decision](notes/decisions/Decision%20-%20consents%20live%20on%20the%20contact%20and%20editions%20on%20the%20campaign.md)) —
  `Autorizzo` / `Non autorizzo` picklists defaulting blank. Rebecca Marmo confirmed
  that in Zoho consent carries forward automatically and only the **edition** is
  overwritten, which is precisely what the split fixes.
  🟢 **The Zoho tag vocabulary is decoded and retired** — `<EVENT>_I` is _iscritto_,
  `<EVENT>CP` is _contatto principale_; both become CampaignMember status. That
  retires the tag machinery
  [OI-81](notes/items/OI-81%20Event%20communication%20funnel.md)'s funnel drives off.
  🟢 **The primary-contact rule is sharpened**: the participant link goes to whoever
  the **preventivo** was made out to — possibly an assistant, not the titolare — and
  the `contatto principale` flag is set by hand and **is sometimes absent**. So the
  form field is **mandatory, freely selectable, pre-filled where a principale
  exists, editable**.
  🔴 **A dozen Contact fields turned out to be a verbal tutor questionnaire whose
  natural owner is a _locale_ — an object that does not exist** in the model, the
  register, the workbook or the diagram. Deleted with no destination and no date
  ([OI-123](notes/items/OI-123%20The%20Zoho%20questionnaire%20fields%20have%20no%20home.md)).
  🔴 **The four gaps survive a fourth session** — Utenti, Profili, the Ordine field
  list, the initial-load plan, and the Lead table
  ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)). Four sessions, **two
  objects**. Parte 4 is Tuesday 8 Sept 12:00 and is the last one booked.

- 🟢🔴 **2026-09-07 — the marketing session ran, `30 vs 60` closed, and rinuncia
  left the email.** ROMI-internal, 10:00 CEST
  ([the minute](notes/meetings/2026-09-07%20Interna%20Flussi%20MKT.md)); Elena
  Spini, Aurel Mrruku, Fabrizio Mastracci.
  🟢 **`30 vs 60` is settled as a window** — 30–60 days out, data-collection mail
  ~60 days — corroborated by Fabrizio Mastracci's own **20 August recap**, ⚠ though
  the single figure is still **ROMI choosing for the client**, exactly as
  [OI-81](notes/items/OI-81%20Event%20communication%20funnel.md) warned it would be.
  🔴 **Rinuncia moves off the marketing email onto the community page**
  ([the decision](notes/decisions/Decision%20-%20rinuncia%20moves%20from%20the%20marketing%20email%20to%20the%20community.md)),
  because Marketing Cloud cannot resolve which assets an email button means. That
  is unbuilt work on a page merged 3 September
  ([OI-78](notes/items/OI-78%20Participant%20data%20collection.md)).
  New: [OI-126](notes/items/OI-126%20An%20asset%20flag%20for%20incomplete%20participant%20data.md)
  — a flag for tickets whose participant data is unfilled — and
  [OI-127](notes/items/OI-127%20What%20a%20total%20rinuncia%20does%20to%20orders%20and%20assets.md)
  — what a total rinuncia does to the **order** and to a credit nobody has modelled.
  ⚠ **The ticket half of OI-127 was already answered in writing three weeks ago**
  and was treated as open in a room containing the author of the answer.
  ⚠ **The plain-text style constraint was still not restated** to the person now
  building the first email.

- 🔴 **2026-09-07 — the 20 August marketing recap reached this record by forward,
  and it is a list of overdue client deliverables.** Elena Spini forwarded it at
  08:48Z with the body _"FYI"_; Fabrizio Mastracci had sent it to Marco Montesi,
  Matteo Distaso and Rebecca Marmo on 20 August. It itemises, with dates now **two
  to three weeks past**: **DNS records** (Matteo Distaso, due 21 Aug), **segment
  logic, criteria and mail detail** (Rebecca Marmo, due 21 Aug), and a
  **landing-page and hidden-field document** due 26 Aug at a named Google Sheet
  ([OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md)). ⚠ The sheet's
  link is **corrupted in transit** and the file was **not opened this run**; it is
  the specification for hidden fields on a page that is already built.

- ⚠ **2026-09-07 — an org check ran and published nothing, and it corrects two
  records.** Reported by Aurel Mrruku in the ROMI Salesforce group DM at 10:04
  CEST, read-only against UAT at repo `012d49d`, **report mode — no reconciliation,
  no publication**. 🔴 **`Mappatura_Edizione__c` holds 4 rows, 3 active, covering 3
  products** — so the "no rows" reading is wrong and **the substance is worse**:
  **226 of 229 products unmapped** against **17 of 22 orders already on
  `Incassato`**. 🔴 **Apex coverage measures 0 of 2,741 lines**, last test run still
  **4 August** — and that count predates `d562af0`, which added ~290 more. ⚠ **This
  sweep did not open the org**; the figures are ROMI's own check as posted, and
  `STATUS.md`, the Notion mirror and the register's `build_state` carry none of it.

- **2026-09-07 — local source:** [event invitations](notes/flows/Proposed%20event%20invitations%20for%20participant%20registration.md)
  now have Account-Campaign storage, runtime community URL resolution and a Flow
  refresh action. Check-only validation passed; not deployed, no sends activated.
  [Marketing Cloud Growth and Digital Engagement for Facebook/WhatsApp](notes/The%20confirmed%20Salesforce%20and%20marketing%20products.md)
  are user-confirmed. The earlier Journey Builder assumption is superseded.
  Production coverage remains gating in OI-64/OI-66 and the deploy risk; the
  brief now includes the three new invitation classes and trigger.

- 🔴 **Development on Fase 1 must end 10 September**, per ROMI's own project
  plan — not 6 October, which is go-live. With the team back ~24–26 August that
  is **two weeks of build** for everything below.
  🔴 **And ROMI is at a company event 9–11 September**, said in passing by Elena
  Spini while booking meetings on 2 September. **The deadline falls inside the
  offsite**, nobody in the room connected the two, and that leaves **four working
  days**, three of them carrying a client session
  ([the compressed calendar](notes/risks/Risk%20-%20the%20whole%20remaining%20build%20lands%20after%20Ferragosto.md)).

- 🟢🔴 **2026-09-04 — Data Model Parte 2 ran, kept to its hour, and finished the
  contact registry.** Client-facing, 16:04 CEST, **1h01m33s**; drilled from the
  full transcript
  ([the minute](notes/meetings/2026-09-04%20Data%20Model%20Parte%202.md)).
  Present: Elena Spini, Aurel Mrruku, Andrea Di Cicco, Elisa Migliano.
  🟢 **The shipping address becomes a hidden mirror of billing** — both sets in
  the data model, shipping auto-populated and hidden on screen, both passed to
  Mexal. That is a workaround adopted **before**
  [OI-113](notes/items/OI-113%20Whether%20Mexal%20requires%20both%20addresses%20to%20create%20an%20account.md)
  was answered; a mirrored address that is genuinely wrong now passes validation
  silently.
  🟢 **Contacts get a role picklist instead of duplicate records** —
  `commerciale` / `amministrativo` / `amministrativo e commerciale`, and
  **commercial contacts are the ticket recipients**. 🔴 **The workbook, saved
  during the same call, says `Amministrativo/Commerciale/Piattaforma` instead**
  ([OI-120](notes/items/OI-120%20The%20contact%20role%20picklist%20values%20disagree%20between%20the%20workbook%20and%20the%20session.md)).
  🟢 **The reference contact becomes editable on the quote**, with a
  self-deactivating `contatto principale` flag — Aurel Mrruku's case was chains
  and franchises. 🟢 `Origine lead`, `Telefono abitazione`, `Segreteria`,
  `Tipologia attività` and `Contatto obsoleto` are deleted from the Contact; the
  `Tipologia attività` deletion is the **Contact** field and does **not** reverse
  [OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md).
  🟢 **[OI-112](notes/items/OI-112%20Whether%20Anticipay%20returns%20the%20ATECO%20code.md)
  is resolved and the answer is yes** — Anticipay will return the ATECO code, its
  description **and** the codice fiscale, in the same call. Elisa Migliano asked
  Andrea Parmeggiani herself. ⚠ **The two mails confirming it are not in the
  swept mailbox.**
  🟢 **DocuSign moved verbally**: _"tutto confermato"_, the delay was DocuSign's
  own sales team on holiday, and **Massimo** owes an update next week
  ([OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md)).
  Still nothing written.
  🔴 **The calendar disagrees with the room.** The group agreed to move to
  Tuesday; what was booked is a **new `Parte 4`** (Tue 8 Sept 12:00) while
  **`Parte 3` stays on Monday 7 Sept 11:00 with Andrea Di Cicco invited to a slot
  he said he cannot attend**. No cancellation on any source
  ([OI-99](notes/items/OI-99%20Customer%20registry%20deep%20mapping%20session.md)).
  🔴 **The same four gaps survive a third session** — Utenti, Profili, the
  initial-load plan and the Ordine field mapping; `Flussi` still holds F-1 and
  F-2 only. The **Lead table was not opened** and Sabatino Rinaldi is unavailable
  from Tuesday, when the client's tour starts.

- 🟢🔴 **2026-09-04 — the edition mapping table shipped, and it is empty.**
  PR **#34** (Anita Aga, merged 16:06 CEST) builds
  **`Mappatura_Edizione__c`** — [OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)
  as specified, and better ([the build](notes/objects/The%20Mappatura%20Edizione%20object.md)).
  🟢 **All three properties OI-96 called easy to get wrong are honoured**:
  resolution is **per order line and per bundle component**, the windows match
  `Order.EffectiveDate`, and _colonna G_ exists as `Data_Evento__c`. 🟢 **Two
  unspecified improvements**: the product key is a **lookup to `Product2`**, not a
  text article code, and **overlapping active windows are refused** by a
  before-save trigger.
  🟢 **Campaign record types `Campagna_Padre` / `Campagna_Figlio` exist at last**
  ([the model](notes/objects/The%20campaign%20parent%20and%20child%20model.md)),
  with validation rules, and the mapping's lookup is filtered to active children.
  🔴 **`assignCampaigns` throws when no mapping matches**, and it runs when an
  Order moves to **`Incassato`** — a state 12 of 15 orders were already in. The
  table is hand-maintained, has **no rows and no named owner**, and the ~1000
  article codes are about to be re-created underneath it
  ([OI-121](notes/items/OI-121%20The%20edition%20mapping%20table%20has%20no%20rows%20and%20no%20owner.md)).

- ✅🔴 **2026-09-04 — a `git diff` found two records that had been wrong for two
  sweeps.** Both were fixed on **2 September** in commit `9b38d1a` and were
  already in `DevMain` at the 3 September trace's own commit.
  ✅ **[OI-107](notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md)'s
  three code defects are all fixed.** `Is_Error__c` is now set from the HTTP
  status; `Response_State__c` is set **before** the deserialize so the catch
  keeps it; and a non-JSON body — **the HTML `404` from a wrong hostname** —
  short-circuits to a clean log instead of throwing. Only the client-side half
  remains: the **error bodies are still owed** and no lookup has ever run.
  ✅ **[The Anticipay field build risk is resolved](notes/risks/Risk%20-%20the%20Anticipay%20field%20build%20has%20not%20started.md)** —
  `Account` carries **ten** custom fields including PEC and all five
  legal-representative fields, exactly the
  [OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md)
  design. The 02/09 org check that raised it ran **hours before the commit** and
  was stale by that evening.
  ⚠ **The method lesson is the 03/09 one again, from the other side**: an org
  check is a photograph of a moving branch. **Diff `DevMain` before trusting any
  build claim.**

- 🟢🔴 **2026-09-04 — the WooCommerce endpoint and its authentication exist, and
  the client has not been given them.** Anita Aga sent Aurel Mrruku a Postman
  collection by mail (16:23, 16:37) and Slack DM (17:08) carrying a working call
  against the inbound Apex REST route.
  🟢 **The authentication is stronger than the record feared** — **OAuth 2.0 JWT
  bearer**, not the static shared secret `INT-16` warns about
  ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).
  🔴 **Sabatino Rinaldi still has neither.** His side has been ready since
  27 August and the integration tests were set for the week of 31 August.
  🔴 **Both credentials were circulated in plaintext on two channels, and the JWT
  assertion's `exp` is roughly sixty years out** — effectively a permanent
  credential for a UAT integration user
  ([the risk](notes/risks/Risk%20-%20Salesforce%20integration%20credentials%20were%20circulated%20in%20plaintext.md)).
  Rotate before this pattern reaches production, which is now closer:
  `pienissimo.my.salesforce.com` was provisioned 3 September.
  ⚠ `INT-16` is **not** closed by this — platform authentication is not the
  class checking its caller, and the org was not opened this run.

- ⚠ **2026-09-04 — three smaller things.** The **Anticipay failure mail is built
  and addressed to a hardcoded ROMI developer address**, where the agreed design
  sends it to `amministrazione@pienissimo.com`
  ([OI-119](notes/items/OI-119%20The%20Anticipay%20error%20notification%20goes%20to%20a%20hardcoded%20ROMI%20address.md)).
  An **external Gmail address requested access to the internal Notion status
  page** and the request is unanswered
  ([OI-122](notes/items/OI-122%20An%20external%20address%20requested%20access%20to%20the%20internal%20status%20page.md)).
  And **`#tproj-pienissimo` broke its silence** after a week — but its red-flag
  block is **copied verbatim from 28/08 and five earlier posts**, so the only new
  content is that the data-model sessions are the current activity and **Sabatino
  Rinaldi has stopped answering his phone** because of the client's event. The
  **canvas is unchanged and now nine client sessions behind**.

- 🟢🔴 **2026-09-03 — Data Model Parte 1 ran, and the customer registry finally has
  an owner.** Client-facing, 10:59 CEST, **booked for one hour and run to 2h08m**;
  drilled from the full transcript
  ([the minute](notes/meetings/2026-09-03%20Data%20Model%20Parte%201.md)). Present:
  Elena Spini, Aurel Mrruku, Andrea Di Cicco, Elisa Migliano, Fabrizio Paganelli.
  🟢 **The ownership model is settled and was not in the record before**:
  Salesforce creates the account and pushes it to Mexal **immediately before the
  order**; **Mexal then owns the anagrafica**; a **nightly batch** returns its
  changes ([OI-116](notes/items/OI-116%20Nightly%20Mexal%20to%20Salesforce%20anagrafica%20sync.md));
  and Salesforce **locks its administrative fields** once `Codice Cliente Mexal`
  is populated ([OI-117](notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)).
  **Both are unbuilt, unestimated, and Fase 1 development ends 10 September.**
  🟢 **[OI-110](notes/items/OI-110%20Agent%20and%20network%20fields%20are%20missing%20from%20the%20Mexal%20order%20call.md)
  is half answered from the opposite direction** — `codice agente`, `zona` and
  `classificatore rete` are **inherited from the tutor**, freeze on the order for
  commission attribution, and **Mexal reconciles mismatches itself**. Only the
  wire question is left.
  🟢 **[OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md)
  improves sharply**: the client struck the **whole legal-representative block**
  from their template and Aurel Mrruku will map **whatever the live Anticipay
  response returns** — the field list stops being a guess.
  🔴 **A whole-system decision passed unpriced: every label and state on
  Salesforce will be translated into Italian.**
  🔴 **Two hours produced one object.** The **Lead table was deliberately
  skipped** for Sabatino Rinaldi, and Utenti, Profili, the Ordine field list and
  the initial-load plan were not opened at all
  ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)) — the same four gaps as
  2 September. Parte 2 (4 Sept) and Parte 3 (7 Sept) have an hour each.
  New rows: [OI-112](notes/items/OI-112%20Whether%20Anticipay%20returns%20the%20ATECO%20code.md)
  · [OI-113](notes/items/OI-113%20Whether%20Mexal%20requires%20both%20addresses%20to%20create%20an%20account.md)
  · [OI-114](notes/items/OI-114%20Whether%20the%20RFM%20company%20state%20migrates.md)
  · [OI-115](notes/items/OI-115%20Tipologia%20Attivita%20values%20and%20its%20move%20to%20the%20quote.md)
  · [OI-118](notes/items/OI-118%20Ragione%20sociale%20continuity%20on%20the%20customer%20registry.md).
  ⚠ **The SDI is back**, kept and fed from **Mexal** the day after
  [OI-109](notes/items/OI-109%20Codice%20destinatario%20SDI%20as%20a%20twelfth%20Anticipay%20field.md)
  was withdrawn as an **Anticipay** field — two people, opposite reasons, neither
  aware of the other. ⚠ **Credit Safe was the predecessor VAT provider**, named
  for the first time. 🟢 Elena Spini rebuilt the shared workbook **four minutes
  after the call ended**.

- 🔴🟢 **2026-09-03 — an entire Experience Cloud community was merged to
  `DevMain`, and it is in no tracker.** PR **#31**, written by **Rexhina Hysi**
  one day after a one-line Slack assignment, opened 14:21Z and **merged by Aurel
  Mrruku 41 minutes later**: **82 files, +4,402 lines** — a `Landing Page` site,
  its network and profile, a 67-file experience bundle, and two LWCs with their
  controllers, `participantRegistrationPage` / `ParticipantRegistrationController`
  (576 lines) and `quoteAcceptancePage` / `QuoteAcceptanceController` (268 lines)
  ([the build](notes/objects/The%20Landing%20Page%20community.md)). **Published to
  the UAT sandbox at 13:48Z and 14:10Z — before it was merged.**
  🟢 **It builds [OI-68](notes/items/OI-68%20Quote%20acceptance%20landing%20page.md)
  and [OI-78](notes/items/OI-78%20Participant%20data%20collection.md) on one shared
  site**, answering the question both rows left open, and the quote page carries
  the **agreed** `In Trattativa` / `In Attesa Accettazione` → `Accettato` /
  `Rifiutato` lifecycle — the first time built code has matched
  [OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md).
  🔴 **[OI-86](notes/items/OI-86%20Who%20hosts%20the%20participant%20landing%20page.md)
  is answered by build and still open in the record** — Rebecca Marmo’s deciding
  call was never scheduled, nothing minuted it, the PR has no description, and
  **Rebecca Marmo has not been told**.
  🔴 **The quote page skips DocuSign entirely** — `submitAction` sets the status
  on the click; no envelope, no order generation, where the agreed design has
  both. It landed the day after
  [OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md),
  and **nothing anywhere connects the two. Ask, do not infer.**
  🔴 **Neither page has application-level authentication** — a bare quote id
  accepts or rejects a quote; a bare account id lists a customer’s tickets and
  their holders’ personal data. The whole check is that the ids parse and the
  records exist. **Third instance of the pattern** after `INT-16` and the
  checkout link that carries the opportunity id in clear
  ([the risk](notes/risks/Risk%20-%20the%20community%20pages%20have%20no%20application-level%20authentication.md)).
  ⚠ **+844 uncovered Apex lines in one day** — recorded, not acted on.

- 🔴 **2026-09-03 — the 9–11 September offsite is corroborated in writing, and
  a second absence appears.** Gianpaolo Motta, mailing an external contact on an
  unrelated subject: _"(da mercoledì a venerdì saremo out)"_ — the record had the
  offsite only from Elena Spini’s passing remark. **Fase 1 development ends
  10 September, inside it.** ⚠ **Elena Spini is also off 14 and 15 September**;
  she moved the internal follow-up to **Thu 17 Sept 14:15–15:15 CEST** and
  lengthened it to an hour. **Between 9 and 17 September there is one working day
  with the full team available**
  ([the compressed calendar](notes/risks/Risk%20-%20the%20whole%20remaining%20build%20lands%20after%20Ferragosto.md)).

- ⚠ **2026-09-03 — three smaller things.** The **production My Domain
  `pienissimo.my.salesforce.com` is provisioned and "ready to be deployed"**
  (08:06Z) and has not been — first movement on the production org in the record.
  **`Flows & Objects.drawio` moved a fifth time** at 09:20Z, ~100 minutes before
  the session, and **was not decoded** — the Drive reader cannot render the
  format ([the master](notes/The%20newest%20design%20diagram.md)). And the **Slack
  canvas is now eight client sessions behind**, re-read directly this run.

- 🟢🔴 **2026-09-02 — the Anagrafica Articoli session was drilled from its
  transcript, and it is a much bigger meeting than the morning's action list
  said.** The Gemini document became readable at 10:36Z carrying the **full
  1h16m37s transcript**; the note is now
  [a minute, not an action list](notes/meetings/2026-09-02%20Follow-up%20Anagrafica%20Articoli.md).
  Present: Elisa Migliano **and Fabrizio Paganelli in one room**, Andrea Di
  Cicco, Aurel Mrruku, Elena Spini.
  🟢 **The client's two unwritten questions were asked verbally and both
  answered**: `tipo biglietto` does **not** get a Mexal field
  ([OI-76](notes/items/OI-76%20Ticket%20type%20picklist%20on%20the%20product.md)),
  and the ten bundle-only codes **keep their real list price**, with the bundle
  price set on the association
  ([OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md),
  [OI-93](notes/items/OI-93%20Bundle%20components%20should%20be%20priced%20articles.md)).
  ⚠ **The workbook is Elisa Migliano's, not Fabrizio Paganelli's** — sent from
  his mailbox, written by her; ask her about it.
  🟢 **[OI-97](notes/items/OI-97%20Fiscal%20residence%20on%20the%20customer%20registry.md)
  is resolved** — fiscal residence is **derived automatically from the country
  code** into five values. 🟢 **[OI-109](notes/items/OI-109%20Codice%20destinatario%20SDI%20as%20a%20twelfth%20Anticipay%20field.md)
  is resolved by withdrawal** — Elisa Migliano dropped the SDI field herself the
  next day, _"comunque non ci serve"_.
  🔴 **Anticipay is called for EVERY account, foreign ones included** — the
  opposite of what the 1 September reading implied, and chosen deliberately
  because a foreign or mistyped VAT returning an error **is** the validation. On
  failure a mail goes to `amministrazione@pienissimo.com` **carrying a direct
  link to the Salesforce record** ([OI-73](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)).
  🔴 **That design cannot fire as the code stands**: `Is_Error__c` is never set on
  an HTTP error, so the agreed mail would be silent for exactly the `404` it is
  built on — and **the foreign-company error body is not in the documentation**,
  found live by Elena Spini: _"la cosa estera in effetti non c'è negli errori"_
  ([OI-107 §3](notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md)).
  🟢 **The Mexal order tracciato is written down for the first time** —
  `OC` services / **`BC` books**, causali 1–3 and 4–6 by fiscal residence,
  warehouse 1/2, cost centre 3/1, and 🔴 **a `data di scadenza` on every order
  line that is the tranche due date**, managed by neither side today
  ([the integration](notes/flows/The%20Mexal%20integration.md),
  [OI-50](notes/items/OI-50%20Tranche%20object.md)).
  🔴 New: [OI-110](notes/items/OI-110%20Agent%20and%20network%20fields%20are%20missing%20from%20the%20Mexal%20order%20call.md)
  — `codice agente`, `zona` and `classificatore rete` are needed on the order
  header and Andrea Di Cicco **cannot find them** in the Mexal call's field set.
  🟢 `Stato_Bundle__c`'s **PROVISIONAL caveat is retired** — the transcript
  confirms the values and the host object; the transition logic is still unbuilt
  and the session never chose between a button and a manual change.

- 🟢🔴 **2026-09-02 — the shared data-model workbook was filled in by the client
  and read.** `Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`,
  modified **14:05:38Z**, mailed a minute later — _"Abbiamo aggiornata la tabella
  condivisa. A domani"_. **[OI-24](notes/items/OI-24%20Data%20model%20workbook.md),
  open since 2 July and gating, has substantially arrived**: Zoho field lists for
  Lead, Account, Referente, Opportunità, Offerta and Articoli, with the **Account
  sheet sectioned** — including a large **`NON UTILIZZATO O OBSOLETO`** block,
  which is the client saying what not to migrate.
  🔴 **Still missing: the Ordine field list, Utenti, Profili and the initial-load
  plan**, all empty; `Flussi` carries only F-1 and F-2.
  🔴 **It contradicts a decision taken on 1 September**: the legal
  representative's residence is **already split into street/town/province/postcode/country
  in Zoho**, while [OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md)
  agreed to model it as **one free-text field** on Account. Migrating structured
  into unstructured is lossy. **Raise it at Parte 1.**
  ⚠ **The file is populated with live customer records** — a real company with
  VAT, PEC and IBAN, a named legal representative with codice fiscale and date of
  birth, a named lead and contact. **Recorded, never copied.** ⚠ Nothing says
  which sheets arrived yesterday: ROMI last opened it on 3 August and no earlier
  extract exists, so this is a state, not a diff.

- 🟢 **2026-09-02 — the deep customer-registry mapping finally has a forum, and
  three dates.** Elisa Migliano asked for it herself — the Zoho customer registry
  has **150 fields** and _"sono andata in confusione io da sola con me stessa, su
  un'anagrafica che conosco"_ — and Elena Spini sent the invitations the same
  morning: **`Data Model: Parte 1` 3 Sept 11:00**, **`Parte 2` 4 Sept 16:00**,
  **`Parte 3` 7 Sept 11:00**, client-facing
  ([OI-99](notes/items/OI-99%20Customer%20registry%20deep%20mapping%20session.md)).
  ⚠ **Three ROMI-internal `PIENISSIMO - DM TBD` holds sit on the same three
  slots** with different event ids, so they are duplicates rather than the same
  events renamed — somebody should clear them. ⚠ **`Parte 3` carries no Google
  Meet link** while Parte 1 and 2 do.

- 🔴 **2026-09-02 — nobody has confirmed the client owns DocuSign.** Aurel Mrruku
  asked Elena Spini outright; she answered _"si DocuSign per la firma del
  preventivo lo vogliono"_ and, on whether there is a contract, **_"richiedo
  conferma, ma mi aspetto di sì"_**
  ([OI-111](notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md)).
  A licence purchase was claimed in July and never confirmed; `BIG-13` is still
  `open` in the register, the org already carries an org-only `DocuSign` named
  credential, and **the sandbox is free while production needs a signed
  agreement** — five weeks before go-live.

- 🟢🔴 **2026-09-02 — an org check ran, published everything, and the picture
  moved in both directions.** Read-only against `00DMA000004nMMr2AM` at repo
  `4a49376`, 08:05–08:14Z; 165 repository components vs 1,072 org components.
  Full gap table in
  [the tracker's org-verification block](meetings/open-items.md) and
  [§25 of the recap](meetings/DEVELOPMENT-RECAP.md); the register's
  `build_state` is rewritten and `validate:strict` passes.
  🟢 **Everything in `force-app/` is deployed**, and **the WooCommerce
  orphan-route risk is closed** — `WoocommerceOrderService` is committed and
  **byte-identical** to the deployed class, the duplicate endpoint is gone, one
  class serves one route
  ([resolved](notes/risks/Risk%20-%20a%20clean%20deploy%20would%20orphan%20the%20live%20WooCommerce%20endpoint.md)).
  🟢 **`OrderItem.Tranche__c` is granted at last**
  ([resolved](notes/risks/Risk%20-%20OrderItem%20Tranche%20is%20invisible%20to%20every%20user.md))
  — though **no Apex in `force-app/` writes it**, so propagation is still
  unbuilt. (The empty rows are no longer the evidence:
  [UAT data is disposable](notes/decisions/Decision%20-%20UAT%20data%20is%20disposable%20in%20Fase%201.md).) 🟢 **The order lifecycle is live and in use**, `Incassato` on 12 of 15.
  🔴 **The eleven Anticipay fields agreed 1 September are NOT built** — Account
  carries three custom fields, no PEC, no legal-rep fields
  ([the risk](notes/risks/Risk%20-%20the%20Anticipay%20field%20build%20has%20not%20started.md)).
  **Eight days to the Fase 1 deadline, and they need no endpoint or token to
  build.**
  🔴 **Zero project Flows**, verified twice — and one of the two present on
  28 August **was never in this repository**, so it is gone unnamed
  ([the risk](notes/risks/Risk%20-%20a%20second%20Flow%20was%20deleted%20with%20no%20source%20copy.md)).
  🔴 **Named credentials `Anticipay` and `DocuSign` exist only in the org**,
  with three permission sets — the org-only pattern's third instance in six days
  ([the risk](notes/risks/Risk%20-%20integration%20credentials%20exist%20only%20in%20the%20org.md)).
  ⏸ **Coverage is 0% of 1,646 lines and is deliberately deferred** — Aurel
  Mrruku, 2 September:
  [not a Fase 1 concern](notes/decisions/Decision%20-%20Apex%20coverage%20is%20not%20a%20Fase%201%20concern.md).
  It still gates the **production** deploy and the suite is still unscheduled
  ([the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md),
  which stays gating). ⚠ The figure is **UNMEASURED, not measured at zero** — the
  last Apex test run is **4 August**, before most of the current code.
  ⚠ **Two record defects fixed**: the register cited `QUO-01`/`QUO-06`, ids that
  never existed, and the check's own tooling reported zero email templates when
  the org holds 88 — folder-scoped types cannot be listed without a folder
  ([the method note](notes/How%20to%20read%20the%20org%20schema%20without%20a%20false%20negative.md)).
  🔴 **Permission sets still reach one user each** against 8 active; **Asset holds
  5 records, not 41** — the Biglietto dataset was never migrated.

- 🔴🔴 **2026-08-31 — `Biglietto__c` was deleted from the org with all 37 records,
  and seven Apex components went with it that were never in source control.**
  Found by an org check at 09:36–09:52Z that, for the **second run in a row**,
  **published nothing**. The deletion was deliberate — commit `5d8cdb3`
  (Anita Aga, 28 Aug 18:10 CEST) carries a destructive-changes manifest — but
  **nothing anywhere says an export was taken first**.
  ✅ **The records were not migrated, and that is now settled as fine** — Asset
  went 4 → 5, not 4 → 41, but
  [UAT data is disposable](notes/decisions/Decision%20-%20UAT%20data%20is%20disposable%20in%20Fase%201.md)
  (Aurel Mrruku, 2 September), so the dataset needs no recovery and nobody need
  ask whether an export was taken
  ([the dataset risk, resolved](notes/risks/Risk%20-%20the%20Biglietto%20UAT%20ticket%20dataset%20was%20deleted.md)).
  **Biglietto__c → Asset is a build from scratch, not a migration.** ⚠ Nothing in
  this file decays on a date any more.
  🔴 **The code is worse and is not recoverable the same way.** `git log --all`
  proves not one of `BigliettoTriggerHandler`, `BigliettoDocuSignService`,
  `BigliettoDocuSignQueueable`, `BigliettoPdfService`, `BigliettoPdfQueueable`,
  `BigliettoPdfBatch`, `BigliettoTrigger` or `BigliettoPdf` **ever existed in
  this repository on any branch** — ~270 lines of the DocuSign and PDF stack,
  which had demonstrably run (19 of the 37 records carried an envelope id), gone
  from its only copy. The org check called this "drift resolved by deletion from
  both sides"; **there were never two sides**
  ([the code risk](notes/risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md)).
  ⚠ The project now has **neither** ticket implementation — the old one removed,
  standard Asset unbuilt — eleven days before Fase 1 development ends.
  🔴 **The same pattern is live again**: the deployed WooCommerce class
  `WoocommerceOrderService` (23,087 chars, modified 31 Aug, taking real traffic)
  **is not in source control**, while the repo's unshipped
  `WooCommerceOrderEndpoint` claims the same `urlMapping` — so a clean deploy
  would publish a second class on a live route and orphan the working one
  ([the deploy risk](notes/risks/Risk%20-%20a%20clean%20deploy%20would%20orphan%20the%20live%20WooCommerce%20endpoint.md)).
  Also 31 Aug: the **duplicate-order contract changed silently** from `409` to
  `200 + duplicate: true`, and Sabatino Rinaldi has not been told
  ([OI-104](notes/items/OI-104%20The%20WooCommerce%20payload%20has%20no%20idempotency%20key.md));
  `INT-16` **survived a full rewrite still unauthenticated**
  ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md));
  coverage **0% of 1,571 lines across 21 classes** — the fall from 1,769 is
  **only** the deleted code, no test was written; a **half-deployed bundle-price
  feature silently shows the spread total** instead of the calculated price; and
  the register's `build_state` cites **`QUO-01` and `QUO-06`, which are not among
  the 154 requirement ids**.

- 🟢 **2026-09-02 — the Anticipay endpoint moved, and for the first time it
  works.** `integration.pienissimo.com` **never resolved**: Aurel Mrruku tried it
  at 08:21Z and got `HTTP/1.1 404` with `Content-Type: text/html`. Andrea
  Parmeggiani stood up **`romi.pienissimo.com`**, sent a **v3** of the
  documentation at 10:18Z, and Aurel Mrruku confirmed at 10:40Z —
  _"adesso funziona"_. **v3 changes the host and nothing else**, verified by diff
  ([the contract](notes/The%20Anticipay%20middleware%20API%20contract.md)).
  🔴 **Reachability is not the contract** — no lookup has ever run, so no `200`,
  no `404` and no error body has been seen.
  🔴 **The dead host handed us a finding worth more than the fix.** An HTML `404`
  from a wrong hostname is a **third meaning** for `404`, on top of _VAT unknown_
  and _not cached under `env=test`_ — and `API_Callout_Engine` would parse the
  HTML into the `200` wrapper, throw, and log **an Apex parse error with no
  status code**. A total outage recorded as a code bug
  ([OI-107 §2b](notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md)).
  ⚠ **The org's `Anticipay` named credential predates the move** — found at
  08:05–08:14Z, before the new host existed, so it very probably carries the dead
  one ([the credential risk](notes/risks/Risk%20-%20integration%20credentials%20exist%20only%20in%20the%20org.md)).
  ⚠ **Three revisions in three days and the `data_di_dascita` typo survived all
  of them**, because nobody has asked
  ([OI-105](notes/items/OI-105%20The%20Anticipay%20date%20of%20birth%20field%20name%20is%20misspelled.md)).
  The token is also unchanged since 31 August.

- 🟢 **2026-09-01 — the follow-up call ran, was drilled the same night, and it
  closed the item three sweeps could not.**
  [The minute](notes/meetings/2026-09-01%20Follow-up%20Integrazione%20Anticipay.md)
  — Gemini notes, full transcript and recording, all read. Twenty minutes from
  10:02 CEST: Elena Spini, Aurel Mrruku, Andrea Parmeggiani, Elisa Migliano.
  🟢 **[OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md)
  is resolved — all eleven fields land on `Account`**, PEC and the five
  legal-representative fields as new custom fields, the representative's address
  as **one free-text field**. Elisa Migliano put the legal rep **on the Account
  rather than a Contact** — _"fondamentale per la firma dei contratti"_ — over
  Aurel Mrruku's recorded reservation. The undated client action open since
  25 August is gone, and **the VAT build can start**.
  🟢 **The `:env` split was invented in this call** by Aurel Mrruku and mailed by
  Andrea Parmeggiani 2.5 hours later — the v2-as-outcome reading is now confirmed,
  not inferred. **Test is free and uncapped; production config is identical.**
  🔴 **One token for both environments is deliberate** — asked outright, answered
  _"sì, sì"_ ([OI-106](notes/items/OI-106%20One%20static%20bearer%20token%20serves%20both%20Anticipay%20environments.md)),
  so only rotation-before-go-live is still worth asking.
  🔴 **Anticipay serves Italian companies only.** `nazione` is deliberately absent
  and a foreign VAT always returns `404` — which now carries **three meanings** on
  one status code. ⚠ **That answers the foreign-VAT half of `INT-18` in the
  negative** and nobody in the room noticed
  ([OI-73](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)).
  🔴 **Only three of the six open questions are left**: the **error response
  bodies** (the last technical blocker,
  [OI-107](notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md)),
  the date `env=test` starts forwarding, and the
  [`dascita` typo](notes/items/OI-105%20The%20Anticipay%20date%20of%20birth%20field%20name%20is%20misspelled.md)
  — whose escape hatch closed, because the date of birth **is** being stored and
  nobody mentioned the misspelling. 🔴 **The personal-data question was never
  raised**: the room took all five legal-rep fields, and
  [OI-108](notes/items/OI-108%20The%20Anticipay%20payload%20carries%20personal%20data%20of%20the%20legale%20rappresentante.md)
  now has a purpose for **one** of them and none for the other four.
  New: [OI-109](notes/items/OI-109%20Codice%20destinatario%20SDI%20as%20a%20twelfth%20Anticipay%20field.md)
  (codice destinatario SDI, Andrea Parmeggiani leaning "not available"), a
  **data-model call Elena Spini owes with no date**, and an untracked go-live
  action to switch the test call off.

- 🟢 **2026-09-01 → 09-02 — the bundle-only codes arrived, were read, and do
  not fit the org.** `Anagrafica Articoli.xlsx`, 14:04Z to Elena Spini, Aurel
  Mrruku and Andrea Di Cicco, **read 2 September** —
  [the decode](notes/The%20Anagrafica%20Articoli%20workbook.md). One sheet, 43
  course articles, built five minutes before it was sent.
  🟢 **[OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md)'s deliverable
  is in it** — **ten bundle-only codes**, `SFAC0001` through `SFSO0001`, flagged
  `Utilizzabile solo in bundle`. The mechanism is the one agreed on 26 August;
  🔴 **the naming is a third convention** — not the `(B)` suffix, not the
  `codice A`/`codice B` Fabrizio Paganelli named himself. **Nobody should search
  for a `B` code.**
  ✅ **Both org blockers are now fixed and the ten codes are loaded** — see the
  build bullet below. On arrival, **17 of the 43 rows named an event the picklist
  could not accept** and org and repository agreed exactly, so it was a
  specification gap and not drift
  ([OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)): the Happy
  Team defect was **one of five**, the largest being **`Pienissimo Intensive`**,
  which had no articles on 7 August and now has eight.
  🔴 **The article-code risk stopped being theoretical** — the sheet holds
  **three code pairs** that a normalising upsert would merge, two of them across
  different events and one merging a paid ticket with its free twin. `Code__c` is
  an external id, so such an upsert **overwrites silently**
  ([the risk](notes/risks/Risk%20-%20normalising%20an%20article%20code%20merges%20two%20products.md)).
  ⚠ **The "paio di domande" are not in the file** — no comment, note or question
  anywhere in it. They were put verbally in the meeting.
  ⚠ Three cheap questions are open for Fabrizio Paganelli: the ten codes are
  **unpriced**, `SFPL0001` is named `PIENISSIMO LIVE LIVE`, and **Pienissimo
  Intensive has no bundle twin** despite being the largest event block.

- ✅ **2026-09-02 — the article-registry build landed the same day it was
  specified.** Deployed to Pienissimo UAT **and committed**, so it adds no
  org-only drift: `Evento__c` corrected to the client's own event names (**11
  values**; `Happy Team` and `Pienissimo Intensive` added, `Camerieri` →
  `Camerieri Venditori`, `Odb Live` → `Odb`), the new **`Tipo_Biglietto__c`**
  (`Executive`/`Diamond`/`Gold`) and **`Stato_Bundle__c`**, a
  **`Product_Registry_Admin`** permission set carrying the "administrators only"
  rule in source control, and **the ten bundle-only articles**
  ([OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md) delivery closed,
  [OI-76](notes/items/OI-76%20Ticket%20type%20picklist%20on%20the%20product.md)
  resolved).
  ⚠ **`Stato_Bundle__c` is provisional** — its values and its host object are
  inferred from a Gemini summary, and the field's own description says so.
  🔴 **All ten records carry `Anno Solare 2026` on ROMI's assumption alone.**
  The workbook has no year column, but `Evento__c` is a dependent picklist and
  will not take a value without its controlling field. So the field
  [OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md) questions the
  existence of is now **load-bearing for data that exists**.
  🔴 **The load exposed a live code mismatch — and an earlier reading of it
  here was wrong and is corrected.** `Code__c` is **not** unused: it is populated
  on **259 of 291** products and is the key `WoocommerceOrderService` matches
  incoming orders against. **29 of the workbook's 33 Mexal articles are already
  in the org**, matched on it. 🔴 **`CS-00115` in the client's file is
  `CS000115` in the org** — the same article, spelled differently, which is
  [the normalisation risk](notes/risks/Risk%20-%20normalising%20an%20article%20code%20merges%20two%20products.md)
  as a live defect rather than a hypothesis. ⚠ **`Genera_Biglietto__c` is true on
  only 3 of the 29** though the workbook says `SI` for all 43 — not corrected,
  because it touches records this session did not create.
  ⚠ A new trap is written down:
  [adding a picklist value is not the same as making it usable](notes/How%20to%20add%20a%20picklist%20value%20that%20records%20can%20actually%20use.md)
  — a value must be assigned to **every record type**, and a metadata retrieve
  cannot tell you whether it is.

- ✅ **2026-09-02 — the article code has a unique external id again:
  `Product2.External_Product_Code__c`.** Text(255), **unique**,
  **case-insensitive**, **`externalId`**, and — unlike `Code__c` — **not
  required**, so it can carry field-level security. **All 227 coded products
  migrated from `ProductCode`, zero mismatches**; `ProductCode` stays as the
  human-facing code
  ([the note](notes/objects/ProductCode%20is%20kept%20in%20step%20with%20the%20external%20product%20code.md)).
  🟢 **This closes the parallel-batch hole.** A unique field is a database
  index enforced at commit, so two concurrent Bulk API batches cannot both write
  the same code — something **no trigger can guarantee**.
  🟢 **Upsert by article code works again** (`idLookup: True`), which
  `ProductCode` cannot do. The ~1000-article Mexal reload can be a keyed upsert.
  🔴 **The declarative duplicate rule remains impossible** — a matching-rule
  deploy is refused with _"The Product2 object is invalid"_; Salesforce Duplicate
  Management does not support `Product2`. Recorded so nobody retries.
  🟢 **`ProductCodeTrigger` no longer checks for duplicates** — that was
  redundant once the unique field existed. It now does one thing: **copies
  `External_Product_Code__c` into `ProductCode`** on before-insert and
  before-update, so the key and the human-facing code cannot drift. No SOQL, no
  DML. A blank external code leaves `ProductCode` alone, so it is a copy and not
  a mirror. ⚠ Still ~35 uncovered Apex lines against
  [the coverage deficit](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md).

- ✅ **2026-09-02 — `Product2.Code__c` is deleted; the article code is now the
  standard `ProductCode`.** Asked for, questioned, confirmed, done
  ([the note](notes/objects/The%20article%20code%20moved%20from%20Code__c%20to%20ProductCode.md)).
  It was **not** a straight delete: the field held the code for **207 of 230**
  products and was the key **`WoocommerceOrderService` matches live orders
  against**. So 207 codes were copied to `ProductCode` (**228 of 230 carry a
  code, none lost**), the WooCommerce class and three test classes were
  repointed, and it was removed from two layouts, two flexipages and
  `Bundle_Demo` before the destructive deploy.
  🟢 **Merging the two namespaces surfaced six codes that named two different
  articles each** — invisible while the fields were separate. In every pair the
  `Code__c` side was inactive; those six were deleted.
  🔴 **The uniqueness guard is gone.** `Code__c` was `unique` + `externalId`;
  `ProductCode` is a plain field. There are **zero duplicate codes today**, and
  **nothing now prevents one** — which matters against
  [the collision risk](notes/risks/Risk%20-%20normalising%20an%20article%20code%20merges%20two%20products.md)
  and the ~1000 codes about to be re-created. Worth restoring a constraint before
  the registry reload.

- ✅ **2026-09-02 — the article registry was cleaned out and reloaded from the
  client's workbook.** `Product2` **291 → 236**: **95 records deleted**, **40
  loaded**, three kept and updated in place. The end state is exactly the
  workbook — **43 products carry `Genera_Biglietto__c`**, **10** are
  `Solo_Bundle__c`, **13** carry a `Tipo_Biglietto__c`
  ([the detail](notes/objects/The%20three%20generations%20of%20bundle%20article%20code.md)).
  🟢 **A whole superseded generation is gone** — 49 `-B` records, the
  `codice A`/`codice B` convention built in the org and **never recorded in any
  note**. It was found only by inventorying the object.
  🟢 **The three Academy articles were kept, not destroyed** — they sit on
  **activated orders**, and checking them showed they already matched what the
  reload would produce. Updated in place instead.
  🟢 **The load follows the org's own key convention** (`Code__c`, not
  `ProductCode`), retiring the inconsistency the first pass introduced.
  ⚠ **All 40 still carry `Anno Solare 2026` on ROMI's assumption** — the
  workbook has no year and `Evento__c` cannot be set without its controlling
  field ([OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)).
  ⚠ **Four Assets and one OrderItem were deleted unnecessarily** before the
  activated-order constraint was understood; recoverable from the Recycle Bin
  for ~15 days.

- ✅ **2026-09-02 — `Full_Permission` granted 6 of Product2's 26 custom fields**,
  which is why an administrator could not see the article registry. Nineteen
  grants added, deployed, verified at **26 of 26**
  ([the note](notes/objects/Full%20Permission%20granted%20six%20of%20twenty-six%20product%20fields.md)).
  🟢 **It was org-only and is now in source control**, closing one of the three
  org-only permission sets; `DocuSign` and `Sales_User` remain.

- 🟢 **2026-09-02 — the Follow-up Anagrafica Articoli ran, and two build
  actions landed on Aurel Mrruku.**
  [The note](notes/meetings/2026-09-02%20Follow-up%20Anagrafica%20Articoli.md) is
  written from **Gemini notes alone** — no transcript or recording was read, so
  it is an action list, not a minute, and the full drill is still owed.
  🟢 **Manual management of article codes on Salesforce was defined**, and the
  **fiscal-residence mapping was approved**
  ([OI-97](notes/items/OI-97%20Fiscal%20residence%20on%20the%20customer%20registry.md)) —
  though the summary records **that** each was decided, not **what**.
  🔴 **`Tipo Biglietto` is now an assigned build action**, admin-editable only.
  🔴 **`Stato Bundle` is new and is in no tracker** — a bundle state "in
  lavorazione" with a transition on confirmation, a state machine nobody has
  specified. It needs a row.
  ⚠ **Three follow-up sessions were to be invited for 3, 4 and 7 September** and
  only the 7th is in the calendar below. ⚠ **Three of the eight actions produce
  files** — a mapping file, a data model file due "immediately after the call",
  and the JSON. **None has been looked for.**

- 🟢 **2026-09-01 → 09-02 — org access failed for both the technical lead and
  the PM, and is fixed.** Aurel Mrruku at 09:37 CEST: _"non posso accedere alla
  sandbox di pienissimo"_; Elena Spini at 10:22: _"anche io non accedo a PROD"_,
  alongside _"quella rottura di 1password"_. They moved to a call and nothing
  written said it was fixed for a day.
  🟢 **2026-09-02 — Aurel Mrruku: _"yes its working, we have fixed it"_**, and an
  org check the same morning authenticated and inventoried 1,072 components with
  no auth failure
  ([the access risk](notes/risks/Risk%20-%20the%20team%20lost%20access%20to%20the%20Pienissimo%20orgs%20on%201%20September.md),
  now resolved). ⚠ **Two things it did not settle**: which PROD Elena Spini
  meant — she never named the org — and **why** it broke; 1Password is still
  neither confirmed nor excluded. ~~The Biglietto recycle-bin window is workable
  again and still closes about **12 September**.~~ **Moot** — the dataset is
  disposable, see above.

- 🟢 **2026-08-31 → 09-01 — the Anticipay API contract arrived early, and has now
  been read.** Andrea Parmeggiani sent `Documentazione API - Salesforce.pdf` at
  31 Aug 16:15Z — owed by **4 September**, the first client commitment on this
  project met ahead of its date — then **a second version at 1 Sep 10:46Z**
  adding a `:env` path parameter (`test` | `prod`). Downloaded by hand and
  drilled the same morning:
  [the contract](notes/The%20Anticipay%20middleware%20API%20contract.md).
  `GET https://romi.pienissimo.com/salesforce/account/:env/:piva`, bearer
  token in the header, **eleven response fields**, four error codes.
  🟢 **The eleven fields exactly match the as-is Mexal lookup** Elisa Migliano
  described on 6 August, so accuracy is a known quantity — and the **reliability
  score Fabrizio Paganelli asked for is not among them.**
  🔴 **The real blocker is in ROMI's own code, not in the document.** The house
  `API_Callout_Engine` **cannot pass a path parameter at all** — for a `GET` it
  discards the caller's argument, and `Endpoint_Path__c` is a static custom-setting
  field — so `:piva`, which changes on every call, has nowhere to go. Either the
  shared engine gets extended or Anticipay needs its own client
  ([the contract](notes/The%20Anticipay%20middleware%20API%20contract.md)).
  🟢 **The error store is NOT a problem** — it is `Integration_Log__c`, already
  committed, already logging status code and raw body. But
  **[OI-107](notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md)**
  finds two defects in that engine: `Is_Error__c` is **never set for an HTTP
  error**, so the agreed internal notification would be silent for every `404`;
  and an error body that does not match the `200` wrapper throws, landing in a
  `catch` that **drops `Response_State__c`** — losing the HTTP code the whole
  agreement was about. Both are generic and affect Mexal too.
  [OI-108](notes/items/OI-108%20The%20Anticipay%20payload%20carries%20personal%20data%20of%20the%20legale%20rappresentante.md)
  — **six of the eleven fields identify a private individual** (name, codice
  fiscale, date and place of birth, home address), which is not what "trimmed to
  the needed fields" was understood to mean.
  [OI-106](notes/items/OI-106%20One%20static%20bearer%20token%20serves%20both%20Anticipay%20environments.md)
  — **one static token for both environments**, mailed twice to six addresses.
  [OI-105](notes/items/OI-105%20The%20Anticipay%20date%20of%20birth%20field%20name%20is%20misspelled.md)
  — `data_di_dascita` is a typo **in the wire format**; fix or freeze it before
  anyone codes against it.
  🟢 The **cache-only test mode** inferred from the 31 Aug mail body is confirmed
  in writing, and the **test environment Pienissimo Software owed since 25 August
  turns out to be `:env=test` on the same host, same token** — close that action
  explicitly or restate what is wanted.
  ⚠ Also undiscussed: **`400` and `401` are new error codes** meaning _our call
  is broken_, bucketed with _company unknown_; and there is **no rate limit,
  timeout, retry policy or cache TTL**, so the agreed manual re-check button has
  no documented way to escape a stale answer
  ([OI-94](notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md),
  [OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md),
  [OI-73](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)).

- **2026-08-06 settled the last open designs** — DocuSign in for
  quotes/contracts, out for tickets; order states
  `Ordinato → Fatturato → Incassato`; the
  [ticket lifecycle](notes/flows/The%20ticket%20lifecycle.md).
- **2026-08-24 settled the ticket object:** the target is the standard
  Salesforce **Asset**. [OI-41](notes/items/OI-41%20Asset%20and%20ticket%20data%20model.md)
  is resolved, but UAT still runs on custom `Biglietto__c`; mapping and migration
  are unbuilt and unestimated.
- **2026-08-26 org check vs Pienissimo UAT** — supersedes the 25 Aug run; gap
  table in [the tracker's org-verification block](meetings/open-items.md).
  🟢 **The tranche stack is in source control** (PR #12, one day after deploy —
  [OI-50](notes/items/OI-50%20Tranche%20object.md)); only the Tranche layout is
  still org-only. 🟢 **`Quote.Status` carries the agreed lifecycle at last** —
  the first state machine to reach the org, though 3 of 4 quotes were left on
  deactivated stock values ([OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md)).
  🔴 **Correction: `OrderItem.Tranche__c` is deployed, not missing** — the
  25 Aug finding was a false negative, because `sf sobject describe` hides
  fields the running user cannot see and this one is granted to **nobody**
  ([risk](notes/risks/Risk%20-%20OrderItem%20Tranche%20is%20invisible%20to%20every%20user.md),
  [method](notes/How%20to%20read%20the%20org%20schema%20without%20a%20false%20negative.md)).
  ~~Propagation still cannot run.~~ ~~🔴 **Still not one Flow**~~ 🔴 **The
  integration scaffolding holds zero configuration rows**, so no outbound
  integration has an endpoint
  ([note](notes/objects/The%20integration%20scaffolding%20has%20never%20been%20configured.md)).
  🔴 **37 tickets still parked in states deleted on 6 August**
  ([OI-74](notes/items/OI-74%20Asset%20state%20machine.md)); ~~**Asset** still has
  zero custom fields~~; coverage **0%**.
  ⚠ **The struck-through claims above were true on 26 August and are false on
  28 August** — see the 28 August org check below. The rest of this block still
  holds.
- 🔴 **2026-08-25 — the Anticipay integration changed counterparty.** The
  technical call ran and agreed that **Salesforce will not call Anticipay**: it
  calls a **middleware built and hosted by Pienissimo Software Srl**, which
  caches lookups and returns a standard payload
  ([OI-94](notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md),
  [the session](notes/meetings/2026-08-25%20Integrazione%20Anticipay.md)). Token
  in the header, `404`/`500` error codes stored in Salesforce for three months
  and used for internal notifications, returned values overwrite Salesforce, and
  the payload is trimmed to fields **nobody has chosen yet**
  ([OI-95](notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md)).
  Nothing is buildable until Andrea Parmeggiani sends the payload example, owed
  by **4 September**; follow-up **1 September 10:00**.
  ⚠ **A Fase 1 integration now depends on the entity at the centre of
  [the phase 2 dispute](notes/risks/Risk%20-%20the%20phase%202%20scope%20dispute%20is%20unresolved.md)**
  — nobody in the session said so.

- 🔴 **2026-08-26 — the Mexal review ran, and the edition mechanism changed
  again.** First Mexal session since 14 July; full transcript, Gemini notes and
  recording all recovered
  ([the session](notes/meetings/2026-08-26%20Review%20Temi%20Integrazione%20Mexal.md)).
  **The event edition now comes from a hand-maintained Salesforce table** — one
  row per `article code × order-date window → edizione`, matched **per order
  line**, with a separate hand-entered event date for the no-show logic
  ([OI-96](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)).
  🔴 **This kills the one-active-child-campaign rule** agreed 24 August — Elena
  Spini killed her own rule in session, because a bundle spanning two events
  cannot resolve to one active edition
  ([the campaign model](notes/objects/The%20campaign%20parent%20and%20child%20model.md)).
  🟢 **Mexal's three classification fields are assigned and tested on the wire** —
  `natura` → genera biglietto, `categoria statistica` → the event,
  `gruppo merceologico` → candidate for ticket type, plus `Gest. annullato` →
  product disabled ([the integration](notes/flows/The%20Mexal%20integration.md)).
  Values chosen at Pienissimo's direction on **31 August**.
  🔴 **Fabrizio Paganelli intends to close all ~1000 article codes and re-create
  them**, listini included
  ([OI-98](notes/items/OI-98%20The%20Mexal%20article%20registry%20is%20being%20re-created.md))
  — which makes `Prodotti e Bundle.xlsx`, the event list, the tier evidence and
  the 280 UAT products provisional, eleven days before Fase 1 development ends.
  🔴 **[OI-92](notes/items/OI-92%20Mexal%20Scadenziario%20as%20the%20trigger%20to%20reverse%20an%20asset.md)
  was the question this meeting existed to answer and was never asked** — the
  word _scadenziario_ is not in the transcript. It now has no forum.
  Also: a **bundle twin needs its own article code**, not just a flag
  ([OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md)); **only listino 1
  is used**; **invoicing stays Mexal-driven for ~6 months**; and
  `tipo nazionalità` is a **mandatory, undocumented** five-way fiscal residence
  ([OI-97](notes/items/OI-97%20Fiscal%20residence%20on%20the%20customer%20registry.md)).
  🔴 **Mexal's coded-value dictionaries are unknown to ROMI** — Andrea Di Cicco on
  Slack the same evening: _"loro hanno dei valori che sono tipo per valuta:
  1,2,3,4 — che lato nostro non sappiamo"_, asked for by email and unanswered
  ([OI-99](notes/items/OI-99%20Customer%20registry%20deep%20mapping%20session.md),
  booked for **2 Sept** but titled for the article registry).

- 🟢 **2026-08-27 — the WooCommerce integration is settled and half of it is built.**
  Two client sessions the same day, both fully minuted
  ([design, 10:00](notes/meetings/2026-08-27%20Integrazione%20WooCommerce.md) ·
  [test, 16:00](notes/meetings/2026-08-27%20Test%20Integrazione%20WooCommerce.md)).
  **WooCommerce writes into Salesforce** — stock webhooks were evaluated live and
  **rejected**, and the mechanism is a **custom WooCommerce plugin on a PHP
  order-status action hook**
  ([the flow](notes/flows/The%20WooCommerce%20order%20integration.md), `INT-14`
  open → agreed). 🟢 **Sabatino Rinaldi built it between the two meetings** —
  v1.3, always active, HTTP 200 on the wire against the production shop, with a
  manual re-send button. 🔴 **`ORD-12` is corrected**: an order reaches Salesforce
  at **`in lavorazione` OR `completato`**, any payment method — not only
  COMPLETATO — so every line arrives paid. 🔴 **Carts are Funnel Kit funnels**, so
  the checkout link carries the **opportunity id alone** and the link generator
  needs no product pickers; the mu-plugin in the 31 July spec is superseded
  ([OI-49](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)).
  🔴 **The owed credential reversed direction — ROMI now owes Pienissimo the
  Salesforce endpoint and token**
  ([OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)),
  and it blocks the integration tests set for the **week of 31 August**.
  ~~Nothing of the Salesforce side exists.~~ ⚠ **False as of 28 August** — the
  endpoint is deployed and taking live traffic; see below.
  🔴 **Fabrizio Paganelli: the €8,900+ "vendita da palco" is untested**, and it
  triggers contract generation downstream
  ([OI-101](notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md)).
  🔴 **Andrea Di Cicco's WooCommerce/Mexal field merge has no owner**
  ([OI-103](notes/items/OI-103%20WooCommerce%20and%20Mexal%20field%20overlap.md)).
  ⚠ The afternoon session had **two participants and no minute but Gemini's**, and
  it moved a **client-agreed VAT rule**: no P.IVA check on an inbound Woo order,
  validation stays on the Salesforce → Mexal leg
  ([OI-73](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)).
  Restate it with Elisa Migliano.

- 🟢 **2026-08-28 — the WooCommerce payload was finally read.** Aurel Mrruku
  downloaded Sabatino Rinaldi's 27 Aug attachment, which the record had been
  carrying as unreadable. Preserved as `Payload woo-salesforce.json`; decoded in
  [the payload contract](notes/The%20WooCommerce%20payload%20contract.md).
  ⚠ **It is one example order** — authoritative on the payload's structure and on
  nothing else, so nothing here rests on which fields it happened to fill in.
  🟢 **Two of OI-49's five open points close** — the parameter is
  `sf_opportunity_id`, the id is the **15-character** form. 🔴 **A third is
  answered against the register**: the id travels **in clear** and the envelope has
  no signature field at all, so the header token ROMI owes is the **entire**
  authentication, while `INT-16` still recommends a signed token.
  🔴 **The envelope also has no idempotency key**, beside a plugin with a manual
  re-send button and a trigger that fires on two states
  ([OI-104](notes/items/OI-104%20The%20WooCommerce%20payload%20has%20no%20idempotency%20key.md)).
  Still to ask Sabatino Rinaldi: the full `event` value set, whether `sku` carries
  the article code on the real catalogue, how a bundle line arrives and how a
  taxable order looks.

- ✅ **2026-08-27 — the Lead-conversion failure is closed, and the 27 Aug
  reading of it was wrong.** A Salesforce error mail at 15:08Z reported
  `LeadConversionQueueable` throwing _"No such column 'Servizio_Interesse__c' on
  entity 'Lead'"_, and the note written from it — **without org access** —
  inferred a two-way org/repo divergence. The 28 August org check found the
  field **present** and **neither** class selecting it
  ([the risk, now resolved](notes/risks/Risk%20-%20LeadConversionQueueable%20is%20broken%20in%20the%20Pienissimo%20sandbox.md)).
  🟢 It no longer blocks
  [OI-100](notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md),
  which still needs Aurel Mrruku on its own merits.

- 🟢 **2026-08-28 — an org check found the record materially out of date, and
  the build well ahead of it.** Run 14:45–14:56Z against `00DMA000004nMMr2AM`
  (partial sandbox, API 67.0) at repo `89e9bac`; 541 org components vs 169 in
  the repo. **Five claims in this file were verified false** and are struck
  through above: there are **2 Flows** (`Lead_Non_Risponde_Follow_Up` active),
  **Asset has 8 custom fields** and a Ticket record type, the **WooCommerce
  endpoint is deployed and taking live traffic**, `OrderItem.Tranche__c` is
  **granted to `Tranche_Management`**, and the Lead-conversion break is
  **resolved**. 🟢 **All four state machines** (Order, Quote, Asset, Lead) are
  active and byte-aligned with the repo, and **everything in the repo is
  deployed** — no repository-only drift for the first time in the record.
  🔴 Still gating: **coverage 0% of 1,769 lines across 28 classes** — the
  deficit is _growing_ as code lands (1,028 on 25 Aug), and the register's
  `current: "1%"` is stale. 🔴 **`Integration_Configuration__c` has 0 rows _and_
  0 object permissions** — nobody at all can read it, so Anticipay
  ([OI-94](notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md))
  and Mexal have neither endpoint nor principal. 🔴 **`INT-16`: the WooCommerce
  endpoint has no application-level auth** — `global without sharing`, no token
  or signature check anywhere in the class — so the token owed under
  [OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)
  is the **entire** authentication. 🟢 **[OI-104](notes/items/OI-104%20The%20WooCommerce%20payload%20has%20no%20idempotency%20key.md)
  is better than recorded** — the payload has no key but the code derives one
  (`Order.WooCommerce_Order_Key__c`, unique + external id, 409 on duplicate,
  exercised in 5 logged calls); the residual is a SOQL-then-insert race.
  🔴 **Permission sets reach one user each** against 8 active users, so business
  users cannot exercise UAT before the 31 Aug tests. ⚠ **That run published
  nothing** — no note or requirement was mutated by it. The corrections above
  were folded in by the 28 Aug requirements-check, which **did not itself open
  the org**; `STATUS.md`, its Notion mirror and the Flows page remain
  `org-status-check`'s to regenerate.

- The repo still runs ahead of the trackers and the org still holds Apex the
  repo does not — [build ahead of the record](notes/objects/The%20build%20ahead%20of%20the%20record.md),
  [missing stack](notes/risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md).
- **Nothing can deploy to production today, and that is accepted.** Apex
  coverage is **0%** against a 75% floor —
  [deliberately deferred out of Fase 1](notes/decisions/Decision%20-%20Apex%20coverage%20is%20not%20a%20Fase%201%20concern.md)
  (Aurel Mrruku, 2 September), so it is **not** a blocker on current build work
  and should not be reported as one. It still gates the production deploy, and
  the suite is still unscheduled. Last measured 2026-08-31 at **21 classes,
  1,571 uncovered lines, zero covered**
  ([OI-64](notes/items/OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md),
  [the deploy risk](notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)).
  ⚠ The fall from 1,769 is **entirely the deleted Biglietto classes** — no test
  was written, so it is not progress.
  [OI-66](notes/items/OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md)
  is **superseded**: its subject was deleted, not covered. The suite is written
  as one task, requested separately before the deploy.
- 🟢 **2026-08-24: four meetings came out of the dark at once.** The 19 and
  20 Aug sessions **did run and are fully minuted** — recovered on 24 Aug from a
  canvas update and a forwarded mail, after three sweeps reported them missing.
  Two further ROMI-internal sessions ran on 24 Aug itself.
  [19 Aug MKT funnel](notes/meetings/2026-08-19%20Flussi%20MKT%20Biglietti.md) ·
  [20 Aug asset flow](notes/meetings/2026-08-20%20Flusso%20Asset%20Biglietti.md)
  (Elena's own minute, sent **to the client**, so it is the strongest evidence in
  the record) ·
  [24 Aug Lead/Opty](notes/meetings/2026-08-24%20Interna%20per%20update%20flusso%20Lead-Opty.md) ·
  [24 Aug Follow-up Interno](notes/meetings/2026-08-24%20Follow-up%20Interno.md).

- 🔴 **The biggest thing they carry is a design conflict, not a decision.** The
  client states that **Mexal article codes are transversal across years** and the
  **edition is determined by the order date, not by the product**. The built
  `Product2.Anno_Solare__c` picklist and its dependency matrix assume the
  opposite — so the question is no longer what values it needs but whether the
  field should exist ([OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)).
  🟢 **26 Aug supplied the mechanism and makes this decidable:** the edition comes
  from [an order-date mapping table](notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md),
  per order line — so `Anno_Solare__c`'s job now belongs elsewhere and dropping it
  costs one record. The container is still
  [the campaign parent and child model](notes/objects/The%20campaign%20parent%20and%20child%20model.md)
  — Campagna Padre → Campagna Figlio → Campaign Member, agreed 20 Aug, **entirely
  unbuilt** — but its one-active-child rule is dead.

- ✅ **Settled by these minutes:** ticket type is a **manually maintained
  Salesforce field owned by amministrazione**, because Mexal cannot carry a
  fourth classification ([OI-76](notes/items/OI-76%20Ticket%20type%20picklist%20on%20the%20product.md));
  the **tranche is created by hand on the Quote before the order**
  ([OI-50](notes/items/OI-50%20Tranche%20object.md)); ticket availability follows
  the tranche **and every tranche before it**
  ([OI-75](notes/items/OI-75%20Ticket%20availability%20rule.md)); the quote
  lifecycle is fully specified, picklist values included
  ([OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md)); the VAT
  provider is **Anticipay** ([OI-73](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md));
  the asset-flow review is done ([OI-82](notes/items/OI-82%20Asset%20flow%20needs%20a%20dedicated%20review.md)).

- 🔴 **Two contradictions a human must settle.** The 20 Aug minute told the
  **client** that "Da ricontattare" generates **no automatic task** (a banner
  instead); the 24 Aug internal session specified a validation rule, a trigger and
  reminder notifications on the same state
  ([OI-59](notes/items/OI-59%20Quote%20workflow%20configuration.md)). And the
  19 Aug minute states the asset-creation rule **two incompatible ways in the same
  document** ([OI-53](notes/items/OI-53%20Asset%20generation%20rule.md)).

- **Calendar: 25 Aug** Anticipay ✅ ran · **26 Aug** Review Temi
  Integrazione Mexal ✅ ran, 1h25m, fully minuted · **27 Aug** WooCommerce ✅ **two sessions ran**, both fully
  minuted · **w/c 31 Aug** WooCommerce integration tests on Salesforce, **now
  live and still blocked** on
  [OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)
  · **1 Sept 10:00** [ROMI-PIENISSIMO] Follow-up Integrazione Anticipay,
  client-facing — ✅ **ran and is fully drilled**
  ([the minute](notes/meetings/2026-09-01%20Follow-up%20Integrazione%20Anticipay.md)).
  Of the six questions
  [OI-94](notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md)
  derived from the document, **two closed in the room** (the field selection, the
  token) and **four were never raised**. The `:env` v2 mail at 12:46 CEST is
  **confirmed** an outcome of the call. Chase three: the **error response bodies**,
  the pass-through date, the `dascita` typo · **2 Sept 10:00–11:30**
  [ROMI-PIENISSIMO] Follow-up Anagrafica Articoli, client-facing — ✅ **ran; the
  material was read the same day** and the session is noted from Gemini notes
  only ~~([the note](notes/meetings/2026-09-02%20Follow-up%20Anagrafica%20Articoli.md),~~
  [OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md)) — ⚠ **superseded:
  the transcript was read the same night and
  [the minute is complete](notes/meetings/2026-09-02%20Follow-up%20Anagrafica%20Articoli.md)**
  · **3 Sept 11:00–12:00** [ROMI-PIENISSIMO] Data Model: Parte 1 — ✅ **ran, overran to 2h08m, fully drilled** ([the minute](notes/meetings/2026-09-03%20Data%20Model%20Parte%201.md)); it covered **Account only** — the Lead table was held for a session with Sabatino Rinaldi, and Utenti, Profili, the Ordine field list and the initial-load plan were not opened · **4 Sept
  16:00–17:00** Parte 2 — ✅ **ran, 1h01m33s, fully drilled** · **7 Sept 11:00–12:00**
  Parte 3 — ✅ **ran 11:06 CEST, overran to 1h12m02s, fully drilled**
  ([the minute](notes/meetings/2026-09-07%20Data%20Model%20Parte%203.md)); **held
  without Andrea Di Cicco**, who had another kick-off, and Fabrizio Paganelli does
  not speak — so the 04/09 calendar ambiguity resolves as _not cancelled_ · **8 Sept
  12:00–13:00** Parte 4, **the last booked session**, Aurel Mrruku + Elisa Migliano
  - Fabrizio Paganelli — ⚠ **Andrea Di Cicco is not on it either** and the Ordine
    field mapping is his · **8 Sept 14:30–15:30** [PIENISSIMO] Flussi MKT Parte 2,
    ROMI-internal (Aurel Mrruku, Fabrizio Mastracci), invited 07/09 09:02Z — all
    **client-facing and confirmed**, invited 2 Sept 09:08–09:19Z (Elena Spini,
    Elisa Migliano, Fabrizio Paganelli, Andrea Di Cicco, Aurel Mrruku optional,
    Sabatino Rinaldi optional); ⚠ three internal `PIENISSIMO - DM TBD` holds
    duplicate the same slots and Parte 3 has no Meet link · **7 Sept 10:00–11:00** [PIENISSIMO] Interna
    Flussi MKT, ROMI-internal (Elena Spini, Aurel Mrruku, Fabrizio Mastracci),
    **invited 31 Aug 16:07Z** — ✅ **ran**, and closed
    [OI-81](notes/items/OI-81%20Event%20communication%20funnel.md)'s `30 vs 60` as a
    **30–60 day window** with the data-collection mail at ~60 days
    ([the minute](notes/meetings/2026-09-07%20Interna%20Flussi%20MKT.md)) · 🔴 **9–12 Sept ROMI company event** — described on 07/09 as
    **four days, Wednesday to Saturday morning**, a villa near Assisi for fifty
    people, where the record had it as 9–11. The Fase 1 development deadline of
    **10 September falls inside it**, Pienissimo is on tour 9–10, and **13 September
    is the approval date the same session proposed**
    ([OI-124](notes/items/OI-124%20Go-live%20moved%20from%206%20to%2021%20October.md))
    · **24 Sept** sales training and client demonstration meetings, Elena Spini to
    organise — ⚠ **after** the proposed 21 September go-live · **17 Sept 09:00–13:00** Elisa Migliano is on a first-aid course ·
    [PIENISSIMO] Follow-up Interno is a **weekly Monday 17:00 slot**, ⚠ **now an hour rather than 45 minutes**, and its **14 Sept occurrence moved to Thu 17 Sept 14:15–15:15 CEST** because **Elena Spini is off 14–15 September**.
    [The compressed calendar](notes/risks/Risk%20-%20the%20whole%20remaining%20build%20lands%20after%20Ferragosto.md)
    still governs.

- **The design file moved a fourth time, on 24 Aug — and for the first time the
  edit is minuted.** [The master](notes/The%20newest%20design%20diagram.md)
  re-decoded at its 2026-08-24T16:34:34Z version now carries the campaign lookup
  rule, the full Lead/Opty validation spec **with the picklist values**, and
  `Anticipay`. Earlier unminuted edits stand: `Rinuncia` in the master
  ([OI-74](notes/items/OI-74%20Asset%20state%20machine.md) — the 19 Aug minute
  calls it a marketing tag, so diagram and minute now disagree); both order
  vocabularies side by side
  ([OI-69](notes/items/OI-69%20Order%20state%20model.md)); the client's own
  [DGM-1](notes/The%20client%20Lead-Opty%20diagram%20moved%20on%2020%20August.md)
  unmoved since 20 Aug.

## The live chain

1. **Deployability** — ⏸ **deferred by decision, not a Fase 1 gate.** The
   coverage items gate the **production** deploy only, and are handled as one
   late task on Aurel's request:
   [not a Fase 1 concern](notes/decisions/Decision%20-%20Apex%20coverage%20is%20not%20a%20Fase%201%20concern.md).
   ⚠ Unscheduled, between the 10 September end of build and the 6 October
   go-live.
2. **Client inputs owed** — 🟢 **the biggest one landed and was read on 24 Aug.**
   [`Prodotti e Bundle.xlsx`](notes/The%20Prodotti%20e%20Bundle%20workbook.md),
   sent 7 Aug and unopened for seventeen days, delivered **real catalogue
   prices** ([OI-87](notes/items/OI-87%20Real%20catalogue%20prices%20still%20outstanding.md)
   resolved), the **event list**
   ([OI-46](notes/items/OI-46%20Bundle%20classification%20picklists.md)) and a
   **worked bundle** ([OI-48](notes/items/OI-48%20Bundle-only%20article%20codes.md)).
   A copy is now in the repository root. 🔴 **It broke more than it closed** —
   the built `Product2.Evento__c` picklist is wrong against the client's own
   list (**no `Happy Team` value**, though Happy Team is priced and sits in the
   Academy bundle at quantity 2), and the `Anno_Solare__c` dependency matrix has
   **no client source at all**. New:
   [OI-93](notes/items/OI-93%20Bundle%20components%20should%20be%20priced%20articles.md),
   a client change request nobody knew existed. ⚠ **And its shelf life is now short** —
   [OI-98](notes/items/OI-98%20The%20Mexal%20article%20registry%20is%20being%20re-created.md)
   re-creates the whole registry the workbook extracts. Still owed: the Zoho
   workbook
   ([OI-24](notes/items/OI-24%20Data%20model%20workbook.md)), and ROMI owes the
   [import template](notes/items/OI-88%20Zoho%20import%20template%20owed%20to%20Pienissimo.md)
   — both must carry the rule that
   [`_ARCOD` is an opaque string](notes/risks/Risk%20-%20normalising%20an%20article%20code%20merges%20two%20products.md).
3. **Dated but unbuilt** — the
   [standard Asset migration](notes/risks/Risk%20-%20the%20Biglietto%20object%20diverged%20from%20the%20approved%20proposal.md)
   (**a build from scratch, not a mapping exercise** — the source object was
   deleted on 28 Aug with its 37 records, and
   [that data is disposable by decision](notes/decisions/Decision%20-%20UAT%20data%20is%20disposable%20in%20Fase%201.md),
   so the scope is the Asset build itself),
   the [tranche](notes/items/OI-50%20Tranche%20object.md) **remainder**
   (object and Quote-side creation now built; propagation to Order Item,
   payment aggregation and tests are not),
   [participants](notes/items/OI-78%20Participant%20data%20collection.md),
   [WooCommerce](notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)
   (🟢 client side built 27 Aug; **the whole Salesforce side is unstarted** and
   waits on [OI-102](notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)),
   [VAT](notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)
   (**architecture settled 25 Aug — via the Pienissimo middleware, not Anticipay
   directly**; no endpoint, schema, token or test environment yet), and now
   the whole
   [campaign parent/child model](notes/objects/The%20campaign%20parent%20and%20child%20model.md)
   — Record Types, the product lookup and the one-active-child rule, none of it
   built.
4. **Commercial** — the
   [phase 2 dispute](notes/risks/Risk%20-%20the%20phase%202%20scope%20dispute%20is%20unresolved.md)
   has run four meetings, and
   [OI-83](notes/items/OI-83%20No%20phase%202%20estimate.md) records that the
   decision-maker was never told. 🔴 **2026-08-28: still nothing.** Elena Spini's
   status post carries the same red-flag paragraph **verbatim for the fifth
   week** — _"ci riaggiorneranno settimana prossima"_ unchanged since 24 July —
   prefixed with _"Non ho ancora avuto aggiornamenti su questo vedo di smarcare
   settimana prossima"_. **Thirty-five days** since the escalation to Daniela
   Morgese was promised, while a **Fase 1** integration now depends on the
   disputed entity.
5. **Marketing** — 🟢 **the two MKT flows are confirmed and Fabrizio Mastracci
   is building them** (Elena Spini, 28 Aug), the first movement on this stream
   since 19 August. 🔴 But the **100+ form review is confirmed still outstanding
   after nine weeks**, and the DNS records, funnel screenshots and graphics owed
   on 20–26 August remain unconfirmed on every source
   ([OI-14](notes/items/OI-14%20Marketing%20forms%20and%20subdomain.md)). The
   `30 vs 60` day trigger for the first flow is **still undecided while it is
   being built** ([OI-81](notes/items/OI-81%20Event%20communication%20funnel.md)).

## Map of the territory

| Area                           | Start here                                                                                                                               |
| ------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------- |
| Everything, indexed            | [INDEX.md](INDEX.md)                                                                                                                     |
| How to read/write              | [notes/Retrieval and write protocol.md](notes/Retrieval%20and%20write%20protocol.md)                                                     |
| Requirement ids                | [requirements/pienissimo-requirements.yaml](requirements/pienissimo-requirements.yaml)                                                   |
| Items · built · people · risks | [items](notes/items/) · [objects](notes/objects/) · [people](notes/people/) · [risks](notes/risks/)                                      |
| **What to do next**            | **[docs/task-status.md](docs/task-status.md)** — ROMI action board                                                                       |
| Status for humans              | **[STATUS.md](STATUS.md)** — ROMI internal · [Notion mirror](notes/The%20Notion%20mirror%20of%20the%20project%20status.md) (invite-only) |
| Session handoffs               | [JOURNAL.md](JOURNAL.md)                                                                                                                 |
| Publishing rules               | [docs/publishing.md](docs/publishing.md)                                                                                                 |

## Standing constraints

- **Daniela Morgese** decides and signs commercially; **Fabrizio Paganelli** is
  the day-to-day project referent **since 2026-09-21**, in place of **Sabatino
  Rinaldi**, who keeps the WooCommerce and marketing-forms workstreams; **Elisa Migliano** is the operational authority on administration,
  invoicing and the infopoint; **Fabrizio Paganelli** owns the product registry;
  **Marco Montesi** sales. **Elena Spini** chairs for ROMI, **Aurel Mrruku** is
  technical lead. Full list: [notes/people/](notes/people/).
- **The build is written by the Calm-Coders team working for ROMI.** Their work
  lands in the repository ahead of the trackers — check `git log` and
  `force-app/` before calling something unbuilt.
- **Never show placeholder prices to Pienissimo** — every catalogue price in UAT
  is a ROMI invention tagged `[PLACEHOLDER …]`.
- Requirements have two governing texts: `REQUISITI.it.md` is presented for
  signature, `REQUIREMENTS.md` mirrors it. Facts in English, agreed wording in
  Italian.
- The repository is private. [site/](site/) is public and must stay sanitized.
