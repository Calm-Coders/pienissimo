# [ROMI-PIENISSIMO] - Richieste Tutor/Fabrizio — 2026-12-21

**Sources:** [meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md](../2026-12-21-richieste-tutor-fabrizio-transcript.it.md) (original Italian transcript, 01:33:03, ~85 KB, read in full) · Gemini notes + transcript document, Drive `1RftArjgDa1nuT_Tf15f9zoT1ddBx7Ej3otDIpmUMb-I`, owner Elena Spini, shared 2026-12-21 12:41:17Z · the Gemini notes mail, Gmail `1a2989fc8874948b` 12:42:16Z · the requests sheet read before and after, Drive `1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8` (last modified 17:51:06Z) · the Kreosoft field-name thread, Gmail `1a299934ae6d62fc` 17:08–17:32Z

**Attendees:** ROMI — Elena Spini, Aurel Mrruku. Pienissimo — Fabrizio Paganelli, Elisa Migliano (via the `amministrazione@pienissimo.com` invite). 🔴 **Rebecca Marmo was not present** — the community date request reaches the room only through Elena Spini relaying her. Mirko Merendi and Daniela Morgese are referred to, not attending.

> **⚠ Attribution caveat, worse than usual.** Long stretches labelled **Elisa Migliano** are plainly Fabrizio Paganelli: at 00:55:39 Aurel Mrruku answers _"Pardon **Fabrizio**, ma non ho capito cosa intendi per scorrere"_ immediately after an `Elisa Migliano:` label, and the same block contains _"sono andato di la, mi sono messo di fianco ai tutor"_. **The Gemini auto-summary propagates the garbling**, crediting Elisa Migliano with the product-screen and Mastery-tranche requests, and it also places **Rebecca** in the meeting. Attribution below is reconstructed from content.

> **Context:** the triage call the 16 December request flood was deferred to — twelve client mails in three and a half hours on the third working day of the platform, parked for a week. Booked for an hour at 12:01; ran **01:33:03**, and both Elena Spini and Fabrizio Paganelli cut items for time at the end.

---

## The headline

🟢 **The sheet got priced.** Against **one priority in nineteen rows** on 17 December, the requests sheet now carries **seven High, three Low and two TBD** across twenty rows, and Elena Spini shared it afterwards as promised (17:51:06Z). That is what this call was for, and it worked.

🔑 **The contract-autonomy question got a definitive answer, and the client accepted it.** Contract PDFs are generated from Apex and HTML, so changing one comma needs AT/UAT → 75% test coverage → validation → release. Fabrizio Paganelli: _"e molto limitante, pero e chiarissimo."_ Elena Spini then committed ROMI to **training the client's internal IT at project close**, over Aurel Mrruku's explicit objection, twice stated, that the platform cannot be taught in two sessions.

🔑 **A design fact surfaced that the client had wrong**: bundles **can** be sold on a Vendita Standard. Approving two quote lines with the same product code therefore also lets a tutor pick the same bundle twice, and that was shipped knowingly, with the protection left to the tutors' attention.

🟢 **One item was delivered the same night.** The RID mandate and the Mexal statistical category were mapped, loaded across the whole customer base and deployed, and the client was told the numbers by mail at 17:32:52Z.

🔴 **And four High-priority rows came out of it with no owner, no estimate and no date** — because the sheet's `Owner` column was deleted to make room for `Priorita`.

---

## Decisions

### 1. Contract text changes stay with ROMI; the client's IT will be trained → [OI-457](../../notes/items/OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md)

> _Aurel Mrruku (00:09:55):_ **"su Sales Force tu non puoi fare modifiche direttamente in produzione a livello di codice … si applica la modifica su AT, si copre quella modifica tramite dei test … almeno al 75% … poi devi fare una richiesta di portare in produzione"**
>
> _Aurel Mrruku (00:16:53):_ **"se modifichi anche una virgola di questa frase, lo devi per forza fare in un ambiente di testa"**
>
> _Fabrizio Paganelli (00:19:46):_ **"gli scenari sono due … dobbiamo o chiamare a voi oppure se avessimo un IT interno, far fare all'IT interno questo tipo di modifica … e molto limitante, pero e chiarissimo"**
>
> _Elena Spini (00:21:22):_ **"a chiusura del progetto facciamo tutta la parte di passaggio di consegna, cosi che siete totalmente autonomi anche nel fare queste modifiche"**
>
> _Aurel Mrruku (00:22:25):_ **"non si puo fare formazione in due sessioni a qualcuno per spiegare una cosa cosi complessa, Elena?"** → _Elena Spini:_ **"Per me sara cosi, sara cosi, non preoccupatevi."**

⚠ **An undated obligation with no scope**: "ore di formazione" at a project close that is itself unsettled. 🔑 The 75% rule is now a **client-facing justification for ROMI's lead times**, and the suite it rests on is the one recorded as broken ([OI-64](../../notes/items/OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md), [OI-66](../../notes/items/OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md)). ⚠ Aurel Mrruku's alternative — move volatile passages onto quote/opportunity **fields**, editable in production with no release (00:18:02) — was explained, understood and never scoped.

### 2. Community sub-edition start **and** end date, High → [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)

On the **community page of the event sub-edition**, both dates rendered even when they coincide. Elena Spini estimated **half an hour**; priority High _"perche incide per l'Academy"_ — the **19 January** edition. 🟢 Tickets already sent are unaffected: the page is served live, so _"nel momento in cui faccio un rilascio in produzione in automatico, anche se lo stesso link vedra la data inizio data fine"_. Aurel Mrruku asked to build it there and then. ⚠ The **ticket mail** merge field, which this item was originally about, was not discussed.

### 3. Bundle component net price High, tranche total Low → [OI-444](../../notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)

> _Fabrizio Paganelli (00:30:32):_ **"Io qui vorrei vedere il prezzo netto totale di ogni singolo componente del bundle."** → _Aurel Mrruku:_ **"Corretto, e fattibile"**

Feasible at line level because price × quantity already exists. The **tranche** total needs a new aggregate field plus recalculation on every line save, so Fabrizio Paganelli deferred it: _"per il momento se mi mettete gia il prezzo netto dei componenti del bundle e gia sufficiente."_ The sheet split row 7 into **7.1 High** and **7.2 Low**.

### 4. Two lines with the same product code in Vendita Standard, High → [OI-436](../../notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)

The case: a €14,000 Mastery for two people, split into two €7,000 tranches due 28 February and 31 March. **Why the rule existed** — Aurel Mrruku, 01:00:08: _"questa e una cosa voluta … avevamo pensato ai prodotti plus che dovevano essere un prodotto solo e poi si espandeva in cinque tranche"_. **Estimate: half a day.**

🔑 **The side effect was known before approval.** Aurel Mrruku (01:02:55): _"vendita standard per la nostra sfortuna include anche i bundle … i tutor devono essere attenti a non selezionare due volte lo stesso bandle."_ Fabrizio Paganelli had believed the opposite (01:06:00): _"io ero convintissimo che nella vendita standard i tutor non potessero selezionare i bundle"_. Elena Spini corrected him — the WooCommerce type exists only to send a payment link, _"ma non l'abbiamo limitato sulla vendita standard"_. He shipped it anyway: _"questa cosa qua facciamola perche per il tutto e importante"_, and owes a later decision on blocking bundles outright.

### 5. `Iniziativa cliente` checkbox instead of a record type, High → [OI-441](../../notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)

The real requirement is **attributing a standard sale to marketing or to the customer's own initiative**. Elena Spini refused the record type — _"se tanto e la vendita e la stessa … piuttosto possiamo fare vendita standard e aggiungere qua un campo"_ — and the call settled on a **non-mandatory checkbox on the New Opportunity screen**, visible to the tutors, default false meaning marketing. ⚠ A picklist was proposed by both Elena Spini and Aurel Mrruku and **rejected by the client**; if a third origin appears the field cannot carry it. 🔴 Elena Spini named the weakness herself: _"poi pero e la bonta del tutor inserire questa indicazione."_

### 6. The acceptance email: text is the client's, template choice is ROMI's → [OI-445](../../notes/items/OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md) + [OI-460](../../notes/items/OI-460%20The%20acceptance%20email%20template%20must%20be%20chosen%20by%20product%20macrocode.md)

> _Aurel Mrruku (00:36:32):_ **"Parte alta c'e destinatario, oggetto e messaggio. Parte bassa c'e contenuto aggiunto automaticamente"**

Elena Spini walked them through Setup → Modelli email Classic → `Quote Acceptance Request` → _"modifica versione HTML"_ live, including pulling merge fields in. 🔑 **The mapping is keyed to the product, not the sale type**, and Elisa Migliano gave the reason (00:47:53): _"io andrei piu con il **macrocodice del prodotto** perche il servizio performance lo possiamo vendere anche con Wo-Commerce … non e una legge una tipologia di vendita."_ Elena Spini named the build: **custom metadata plus a flow**. ⚠ The mapping itself does not exist and Elisa Migliano owes it.

### 7. Per-tutor dashboard filter, Low → [OI-437](../../notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)

Duplicate the dashboards with a user filter; management keeps the unfiltered set. ⚠ Conditional on the dashboards being the right ones, which the client has never confirmed ([OI-377](../../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)).

### 8. Product management window, Low — _"una cosa estetica"_ → [OI-443](../../notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)

The longest argument over the smallest change. 🔑 **The layout complained about is one the client asked to have changed** — Elena Spini: _"Aurel vi sta dicendo era gia cosi, gliel'avete fatto modificare"_, answered with _"a sto punto rimettiamolo cosi"_. Closed by the client: _"non ho voglia di dibattere su questa cosa … mi sembra che stiamo soltanto perdendo tempo."_ ROMI will make the window taller and the buttons smaller.

### 9. Mexal: both fields mapped, whole history, that night → [OI-438](../../notes/items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)

**Why the tutors need them** — Fabrizio Paganelli (01:15:52, 01:23:57): the mandate _"pilota poi la modalita di pagamento"_, and the statistical category is where _"cliente insolvente"_ lives, so _"per il tutor e fondamentale sapere se quel cliente e solvente."_

🔑 **Aurel Mrruku read his own code comment aloud**: _"campo libero in attesa della sincronizzazione con il gestionale, categoria statistica maxal"_ — the field had been left unsynced deliberately. Rather than have Fabrizio Paganelli force a dummy edit on every Mexal customer to trigger the nightly sync, he took the whole job: _"stanotte li prendo prendo tutti i cambi su tutto il vostro database"_, from 2024 or the start of the database. Fabrizio Paganelli: _"non devo fare nessuna modifica io."_

🟢 **Done the same day**: 575 Accounts with a RID mandate, 251 with a statistical category, the nightly sync for both deployed to production, and the client told by mail at 17:32:52Z. Mirko Merendi named the Mexal field `cod_cat_sta` at 17:15:29Z, **seven minutes** after being asked.

---

## Action items

| # | Action | Owner | Status |
| --- | --- | --- | --- |
| 1 | Test the corrected **CORSI** contract and confirm | Fabrizio Paganelli | 🔴 Open — _"dopo magari faccio un test e vi do conferma"_, not received |
| 2 | Send the **PPLUS** contract corrections | Fabrizio Paganelli | 🔴 **Sixth day owed** — promised 15/12, re-promised here, no date |
| 3 | Decide whether to block **bundles** in Vendita Standard | Fabrizio Paganelli | 🔴 Open, no date |
| 4 | Mail ROMI to activate the **Performance Plus** user | Fabrizio Paganelli | 🔴 Open → [OI-461](../../notes/items/OI-461%20The%20Performance%20Plus%20user%20exists%20in%20production%20and%20was%20never%20used.md) |
| 5 | Ask Kreosoft for the Mexal **categoria statistica** field | Fabrizio Paganelli | 🟢 **Done 17:08:14Z**, answered `cod_cat_sta` 17:15:29Z |
| 6 | The **product → email template** mapping | Elisa Migliano | 🔴 Open → [OI-460](../../notes/items/OI-460%20The%20acceptance%20email%20template%20must%20be%20chosen%20by%20product%20macrocode.md) |
| 7 | Re-read the three example mails, confirm still valid | Elisa Migliano | 🟡 In progress — _"le riguardo perche sono passati un tot di mesi"_ |
| 8 | Edit the `Quote Acceptance Request` text herself | Elisa Migliano | 🟡 Shown how; no source says it was done |
| 9 | Share the priced sheet with all participants | Elena Spini | 🟢 **Done, 17:51:06Z** |
| 10 | Re-send the Performance email example to Elisa Migliano | Elena Spini | ⚠ Not established — the source PDF was touched at 11:49:02Z |
| 11 | Deliver IT training at project close | Elena Spini | 🔴 Open, undated → [OI-457](../../notes/items/OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md) |
| 12 | Community sub-edition start/end date | Aurel Mrruku | 🔴 Open, ~30 min, **High** |
| 13 | Bundle component net price on the line | Aurel Mrruku | 🔴 Open, **High** |
| 14 | Tranche net total in the list view | Aurel Mrruku | 🔴 Open, **Low** |
| 15 | Allow duplicate product codes in Vendita Standard | Aurel Mrruku | 🔴 Open, ~half a day, **High** |
| 16 | `Iniziativa cliente` checkbox | Aurel Mrruku | 🔴 Open, **High** |
| 17 | Map and backfill RID mandate + categoria statistica | Aurel Mrruku | 🟢 **Done and deployed the same day** |
| 18 | Make the product window taller, buttons smaller | Aurel Mrruku | 🔴 Open, **Low** |

---

## Open questions and risks

- 🔴 **The classification gap the call existed for was never closed.** Nothing in 1h33m separates Fase 1 from maintenance from chargeable change. No row carries a cost, a phase or a contract position, and the words did not come up. → [OI-434](../../notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)
- 🔴 **The sheet's `Owner` column was deleted.** Fifteen rows explicitly Aurel Mrruku's on 17/12 are now unowned on the only triage surface the project has.
- 🔴 **Two of twenty rows were never spoken about**, including row 20 (`Pienissimo Lab` in the Corsi subcategory picklist), marked **High** → [OI-458](../../notes/items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md). Row 17 (`Note e Tag`) has no status; whether **tags** were ever delivered is not established.
- 🔴 **`Nome referente` is the highest-priority defect in the batch and got 38 seconds.** Elena Spini narrowed it usefully — _"mancava la **lookup** sul preventivo del nome referente"_ — then her sentence broke off mid-clause and the call moved on. No reproduction, no owner, no date. → [OI-440](../../notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)
- 🔴 **Cambio ragione sociale was deferred a third time, for time, with no next occasion named**, and now carries `Low` — on a change that touches the customer registry, the Mexal code, signed contracts and open orders. → [OI-439](../../notes/items/OI-439%20There%20is%20no%20agreed%20handling%20for%20a%20change%20of%20ragione%20sociale.md)
- ⚠ **A second product-screen complaint has no row at all**: the **edit** screen of an existing quote hides the lines beyond one or two codes, raised with a real cause (_"i tutor … si rendono conto che hanno sbagliato, vanno in modifica"_) and answered only with _"capiamo anche su questo cosa riusciamo a fare"_.
- ⚠ **A shared Performance Plus login defeats both the `Iniziativa cliente` attribution and any per-user dashboard filter.** Nobody raised it.
- 🔴 **ROMI is off 24, 30 and 31 December**, with every High row unstarted and the Academy on **19 January**.
