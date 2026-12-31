# ROMI-PIENISSIMO — Recap di Sviluppo Salesforce

> Consolidato dalle 8 riunioni tracciate (27/05/2026 → 23/07/2026), **vince la decisione più recente**. Ogni voce cita la riunione di origine. Legenda stato: ✅ DECISO · 🟡 CONDIZIONATO (deciso, in attesa di una verifica) · 🔴 APERTO (blocca la build — vedi §9).
> ⚠ **Precedenza, dal più recente: §45 → §44 → §43 → §42 → §41 → §40 → §39 → §38 → §37 → §36 → §35 → §34 → §33 → §32 → §31 → §30 → §29 → §28 → §27 → §26 → §25 → §24 → §23 → §22 → §21 → §20 → §19 → §18 → §17 → §16 → §15 → §14 → §13 → §12 → [§11](#11-aggiornamento-06082026--sessione-di-chiusura-dei-punti-aperti) → [§10](#10-aggiornamento-03082026--sweep-multi-sorgente) → §1–§9.** §45 è la sezione di STATO DELLA BUILD più recente (23/09, Pienissimo UAT); §17, §19, §22, §25, §31, §36 e §45 sono tutte verifiche di stato della build e la più recente prevale su ciò che **esiste**, mai su ciò che è stato **concordato**.
> I §1–§9 sono aggiornati al 23/07/2026; il §10 porta il delta 24/07 → 03/08; il §11 la sessione del 06/08; il §12 lo sweep del 14/08; il §13 il file prodotti del 24/08; il §15 la scelta dell'Asset standard; il §16 le quattro riunioni recuperate il 24/08. **Il §14 è la decisione diretta di Aurel Mrruku sulle tranche e supera ogni formulazione precedente che le faceva nascere dalle righe d'Ordine o dai codici `BLO-`.** **Il §17, il §19, il §22 e il §25 sono verifiche dello stato del build sull'org UAT, del 25/08, 26/08, 31/08 e 02/09: dove contraddicono una sezione precedente su ciò che _esiste_, vince la più recente; dove una sezione precedente registra ciò che è stato _concordato_, quella sezione resta valida. Il §19 corregge integralmente una constatazione del §17; il §25 ritira l'affermazione del §19 secondo cui l'org non aveva template email — lo strumento non era in grado di vederli.** Il §18 è la call tecnica Anticipay del 25/08; il §20 la review Mexal del 26/08; il §21 l'integrazione WooCommerce del 27/08; il §23 e il §24 il contratto API Anticipay e la call di follow-up del 01/09. **Il §36 (14/09) è la verifica dello stato del build più recente: dove contraddice una sezione precedente su ciò che _esiste_, vince il §36; ritira ogni affermazione “zero righe” su `Integration_Configuration2__c` dal §25 al §35.** Il §26 e il §27 sono l'endpoint Anticipay e la sessione Anagrafica Articoli del 02/09; il §28 e il §29 il Data Model Parte 1 e 2; il §30 le tre sessioni del 07/09; il §31 la verifica org dell'08/09; il §32 e il §33 il 09/09; il §34 e il §35 il primo Apex Mexal del 10/09 e la scrittura Mexal dell'11/09.
> File collegati: recap per riunione in `results/`, tracker in `open-items.md`.

---

## 1. Cornice di progetto

| Fatto                                       | Valore                                                                                                                                                                                | Fonte               |
| ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------- |
| Scadenza contratto Zoho CRM                 | **31 ottobre 2026** (corregge il "fine settembre" del kickoff)                                                                                                                        | 08/06               |
| Finestra dual-run                           | Zoho + Salesforce in parallelo fino a fine ottobre; fatturazione vendite da palco resta su Zoho fino al Food Marketing; dati biglietti in doppio inserimento                          | 08/06               |
| Calendario vincolante                       | Tour (eventi gratuiti): 7–19/09 · Food Marketing Festival: 29/09 · Evento kickoff grande (1.500+): 29/10                                                                              | 27/05, 08/06        |
| Import dati in Salesforce                   | ~1 settembre, dopo dedup (~6.000 lead/account vs ~7.500 clienti paganti)                                                                                                              | 30/06, 07/07        |
| Fase 1 (entro fine settembre, utilizzabile) | Tutto ciò che fa oggi lo Zoho CRM: flusso lead/opty, preventivi/ordini, **magazzino biglietti + presenze** (priorità massima), integrazioni Mexal + WooCommerce                       | 27/05, 08/06        |
| Fase 2 (entro fine ottobre)                 | Vendita prodotti via WooCommerce/GLS (libri, videocorsi), flussi Pienissimo Pro, analytics Data Cloud, automazioni restanti                                                           | 30/06               |
| Metodo                                      | ROMI scrive il **blueprint** → Pienissimo approva → configurazione (in parte in parallelo) → review con i key user in ambiente di test                                                | 27/05               |
| Principi guida                              | Niente "accrocchi" — ridisegnare, non replicare; partire semplici/manuali, automatizzare ciò che si ripete; ogni decisione di design deve servire le **statistiche/dashboard finali** | 27/05, 16/06, 07/07 |
| Lingua org                                  | Italiano (tradurre le label custom nel translation workbench)                                                                                                                         | 03/06               |

## 2. Data model

| Oggetto                                  | Uso / decisioni                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | Stato                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| ---------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Lead**                                 | Solo azioni self-service senza intento d'acquisto (iscrizione diretta, video gratuito, quiz). Le fasi iniziali del workflow (in lavorazione, non risponde, primo contatto, da ricontattare, prequalifica) vivono qui. Proprietà del marketing.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | ✅ 30/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Account / Contatto**                   | Account = azienda (aggiungere campo **nome locale** accanto alla ragione sociale). L'opportunità richiede sempre un account: i form creano account+contatto "primordiali" in automatico; il commerciale completa l'anagrafica dopo la prima chiamata. Chiavi dedup: **email O telefono** (form), **email + P.IVA** (ordini WooCommerce). L'origine lead-convertito resta visibile.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | ✅ 16/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Opportunità**                          | Creata direttamente (saltando il Lead) per: form con richiesta esplicita di contatto (landing sponsorizzate, QR in diretta) e tutte le richieste dei clienti esistenti. 4 fasi (negoziazione con sottolivelli → rinviata / persa / vinta). Chiuso-vinto guidato dal **pagamento** (manuale amministrazione). Motivazione di perdita obbligatoria, **due set di picklist** (fase opportunità vs fase preventivo; "errato" non deve esistere sui preventivi). SLA: nuova → in lavorazione entro **48 ore lavorative**, altrimenti escalation al responsabile. Passaggi di stato manuali al go-live. I **Record Type** separano flusso commerciale vs e-commerce per statistiche pulite (deciso via drill-me 13/07; i form dinamici potranno integrare la visibilità dei campi dentro ogni tipo). Tracciare origine **cliente esistente vs new business** per opportunità (attribuzione spesa ads di Daniela).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | ✅ 16/06–30/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| **Preventivo (Quote)**                   | Sempre sotto un'opportunità; più preventivi per opportunità; validità 5 giorni → sottostato "scaduto" è routine; nuovo tentativo = **clonazione** del preventivo scaduto (mantiene lo storico). Gli stati seguono l'opportunità. Preventivo = "condizioni generali + riepilogo economico" in un unico PDF. Terminologia: l'"ordine" pre-accettazione di Zoho = **Quote** in Salesforce.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | ✅ 30/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Ordine**                               | UN solo oggetto ordine; **una riga per rata** con data scadenza (elimina il pattern ordini figli/"blocchi" di Zoho). Max **un bundle per ordine**, mai bundle + prodotto sfuso (due ordini). Immodificabile dopo la fatturazione (set ristretto di permessi admin per correzioni). Serve campo **tipologia ordine** (palco / tutor / libro / videocorso / attivazione PP / rinnovo PP…) che guida i processi amministrativi. Ordini/prodotti da Mexal in **sola lettura** su Salesforce.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | ✅ 30/06–07/07                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| **Bundle (custom)**                      | Record contenitore custom (NON Revenue Cloud/CPQ — non licenziato, sovradimensionato). Prezzo fisso definito in configurazione (solo sconto manuale extra); i componenti portano **prezzi spalmati/scontati** così la statistica per prodotto sopravvive (criterio di accettazione). Configurato per evento (3–5 a evento), identico per tutti, mai modificato dopo la vendita, mai riusato (attiva/disattiva). Codici BLO e righe omaggio a 0 € morti: codici reali scontati al 100%; i BLO non migrano. UI: bundle come una riga ordine, espandibile sui componenti. **Modello dati (16/07): oggetto ponte `BundleComponent__c` — il prezzo spalmato vive sul _collegamento_ bundle↔prodotto, non sul prodotto**, quindi lo stesso prodotto sta in più bundle con uno spalmato diverso in ciascuno (`Spread_Total__c` / `Spread_Variance__c` sul bundle devono riconciliare col prezzo fisso). Il precedente self-lookup `Parent__c` è ritirato: consentiva un solo bundle per prodotto, nessuno spalmato per bundle, e calcolava il prezzo _dal basso_ sommando i componenti. **Prezzo (23/07): consegnate sia un prezzo bundle fisso _sia_ un'opzione auto-calcolo dai componenti; il business sceglie per bundle (fisso → rate impostate a mano).** **Classificazione (23/07): tre campi — `Anno solare` (master) → `Evento` (picklist dipendente) + `Tipologia bundle` (indipendente). Seed eventi = 7 eventi canonici (Tour, Food Marketing Festival, Pienissimo Live, Academy, Sold Out, O.D.B. Live, Camerieri Venditori, Mastery). Valori ricreati puliti, NON migrati dalle colonne legacy LIVELLO_3/4.** | 🟢 16/07 — costruita e verde in UAT (`proposals/2026-07-16-bundle-spread-demo.md`), junction accettata internamente; file sorgente `anar_PIE_ricla.xlsx` decodificato e meccanismo bundle confermato con Fabrizio il 23/07; 🟡 resta da **mostrarla a Pienissimo** + stima effort di Andrea (#13, #46). La questione Revenue Cloud si riapre solo se la demo delude. 🟡 18/08 — la lista eventi e i codici bundle (#46, #48) risultano **consegnati il 07/08 come `Prodotti e Bundle.xlsx`**, emerso quando Elena ha inoltrato il thread il 18/08; **il file non è ancora stato aperto**, quindi i dati seed delle picklist non sono ancora configurabili |
| **Anagrafica prodotto / articolo**       | Importata da Mexal (`anar_PIE_ricla.xlsx` = l'estratto). Struttura legacy decodificata il 23/07: `_ARTIP` **A** = prodotto ordinario · **Z** = rata/blocco (codici `BLO-`, portano il prezzo rata) · **C** = bundle (codici `PACK-`). Tutto l'apparato C/Z/BLO/PACK **NON migra** — esisteva solo per costruire i bundle-di-rate su Mexal. I 7 livelli `LIVELLO_` sono legacy (solo L0 + L6 mantenuti; L3 ≈ evento, L4 ≈ tipo pacchetto, ma le picklist si ricostruiscono pulite, non migrate). Due flag gestiti da admin aggiunti in import: **`Genera biglietto` (sì/no)** — il set di codici che generano biglietto, attivabile senza dev; **`Solo bundle` (sì/no)** — codici solo-bundle che i tutor non possono vendere diretti (nessuna provvigione agente sui bundle). I codici articolo sono **unici e stabili** (non cambiano).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | ✅ 23/07                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Asset standard — movimento biglietto** | Riproduce il "magazzino biglietti" di Zoho: unisce ordine + contatti; gli stati tracciano il ciclo di vita (§3.4). **Decisione 24/08/2026: oggetto standard Salesforce Asset, un record Asset per biglietto.** L'istruzione diretta non indica chi ha preso la decisione. In UAT è ancora presente il custom `Biglietto__c`; campi, relazioni e automazioni devono essere mappati e poi migrati, riscritti o dismessi.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | ✅ Scelta oggetto chiusa 24/08 · ⚠ migrazione ad Asset non costruita e non stimata                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| **Campagna = evento**                    | Una campagna per edizione evento; membri campagna = partecipanti con stato check-in (partecipato / no-show) → alimenta analisi no-show e composizione sala. Codici prodotto trasversali agli anni; l'anno si gestisce con date campagna + campo anno di competenza sui movimenti.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | ✅ 08/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Contratto (Performance Plus)**         | Oggetto Contract standard + logica custom: contratti-come-database (date inizio/fine/rinnovo, importo, preventivo/fatture/incassi collegati), pannello rinnovi, fatturato-vs-incassato per contratto, flag blocco servizio su scaduto grave. Annuale, fatturato in N tranche (12× mensili = stesso codice prodotto; trimestrale = codice diverso). Contratto inviato manualmente (bottone) alla conferma d'intenzione del cliente. ~100/anno in crescita. Elena proporrà nome/tipo distinto per gli ordini rinnovabili (non "bundle").                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | ✅ 08/06–07/07 (sessione di analisi dedicata ancora da tenere)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| **Fattura (Invoice)**                    | Creata in Salesforce come guscio di riferimento alla chiusura dell'ordine → Mexal fattura → restituisce numero/stato in campi dedicati ricercabili. Stesso pattern per ogni origine ordine.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | ✅ 16/06                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| **Nota di credito**                      | ~30/anno, alcune consistenti. Verificare oggetto standard in licenza, altrimenti custom.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | 🔴 30/06 — verifica licenza pendente (Andrea)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

## 3. Flussi core da costruire

### 3.1 Ingresso Lead/Opportunità (routing dei form)

- Routing deciso dalla **fonte, non dal contenuto del form**: campi nascosti precompilati (fonte, categoria, sottocategoria, UTM). Fonte A → Lead; fonte B → Opportunità (+account/contatto automatici). I form cambiano ~ogni 15 giorni → processo ripetibile di mappatura campi; i campi nuovi devono preesistere; Pienissimo può autogestire le mappature; valutare form/landing Marketing Cloud. (16/06)
- L'interesse multi-selezione deve arrivare leggibile + reportizzabile sull'opportunità (multi-picklist o testo con `;` + report "contiene"; ogni valore conteggiabile singolarmente). (16/06)
- ⚠ Il flusso riscritto da Elena in ottica Salesforce (stati, azioni) è 🔴 **ancora non rivisto** — rimandato il 07/07; la direzione NON l'ha pre-accettato.

### 3.2 Flusso vendita (tutor)

- Preventivo inviato → stati come da §2; "da ricontattare" = task/alert (parcheggio 48h). SLA nuova opportunità 48h. Dashboard attività quotidiane del tutor + dashboard trasversale del responsabile (componenti standard individuati). Canale di notifica (campanella vs email) 🔴 da decidere da Pienissimo. (16/06, 30/06)
- Tutor su listino fisso, niente sconti discrezionali non autorizzati; le scadenze rate devono garantire che il cliente sia sempre saldato **prima** di partecipare. (30/06)

### 3.3 Flusso parallelo e-commerce (build in fase 2, design ora)

- Libro: ordine WooCommerce arriva chiuso → conferma consegna GLS (integrazione da zero) → **+15 giorni** → job notturno crea opportunità non commerciale. Videocorso: API completamento Teachable → opportunità immediata → SLA task **48 ore lavorative**. Scelta l'opportunità invece del solo task (reporting di funnel). (16/06) Architettura: **Record Type** (deciso via drill-me 13/07).

### 3.4 Ciclo di vita del biglietto — LA priorità (fase 1)

Tre stadi (riconcilia tutte le riunioni — esplicitarlo così nel blueprint):

1. **ORDINE** inserito → movimento _caricato_ (parcheggiato, non utilizzabile);
2. **PAGAMENTO** integrale della fattura collegata → movimento _disponibile_ (oggi: procedura notturna Mexal→Zoho; replicare via integrazione Mexal; verifica manuale fino ad allora — dolorosa a volumi Food Marketing, 100–150 fatture/giorno);
3. **FIRMA** dei documenti (privacy, non concorrenza, consenso foto/video) via DocuSign → **si genera il QR code (biglietto utilizzabile)**;
4. **CHECK-IN**: scansione QR (app interna su telefono oggi) → movimento di scarico → somma algebrica per cliente = 0; i biglietti non usati restano visibili (dato no-show).

- **Il set che genera i biglietti = un flag a livello prodotto `Genera biglietto`** (23/07), attivabile da admin, non una lettera letta dal codice; gli stessi quattro+ codici articolo generano un biglietto a prescindere che siano venduti in un bundle, da un tutor o sul sito. I codici sono unici e stabili. ⚠ L'**"anno accademico" (mag→set)** usato qui per la generazione biglietti è un **campo diverso** dall'**"anno solare"** del bundle — tenerli separati (23/07).
- Partecipanti ≠ contatti dell'account: mail post-pagamento al referente → compila la **lista partecipanti** → contatti auto-creati → firma per partecipante → QR. Funnel di reminder (60/30/15/1 giorni); **bottone fallback il giorno dell'evento** (mail istantanea / verifica identità → QR all'ingresso); acquisti last-minute accettati fino al giorno prima. (08/06)
- Pagamenti: carta = auto-completato; bonifico = conferma manuale amministrazione (resta manuale al go-live). (30/06)

### 3.5 Documenti e firme

- **DocuSign** (pacchetto AppExchange; mail utenti Salesforce = mail utenti DocuSign; UN solo utente mittente = casella padrona del funnel; invii asincroni N giorni prima dell'evento). Acquisto in trattativa (Sabatino). (07/07)
- 4+ template: ordine/contratto (con condizioni generali — inviato solo per pacchetti grossi ≥ ~10k€; mai per piccoli ordini), accettazione T&C partecipazione evento, **modulo RID** (~50% degli incassi; template dinamico, campi bancari compilati dal cliente, richiede codice cliente Mexal → flusso prospect→customer), stampa preventivo. Revisione riga per riga con ROMI; i documenti attuali non sono normalizzati. (07/07)
- Generazione PDF: front-end (bottone) pienamente stilizzabile; server-side limitata → pattern: genera il PDF su azione utente/flag di stato, invia il PDF archiviato via DocuSign in seguito. (07/07)
- Storage: l'org ha **35,2 GB**; prevedere batch di pulizia (es. 30 giorni post-evento previo backup cloud del cliente) o link SharePoint/Drive. (08/06, 07/07)
- 🔴 Doppia firma preventivo+contratto vs sequenziale — decisione interna Pienissimo pendente. Serve percorso fallback con firma manuale. (30/06)

### 3.6 Contratti Performance Plus → §2 Contract. Report mensile "cosa fatturare", esportabile + schedulabile via mail; proiezione fatturato a fine anno per la direzione (obiettivo 4–5 M€). (27/05, 07/07)

## 4. Mappa integrazioni

| #   | Integrazione                                        | Direzione / note                                                                                                                                                                                                                                                                                                                                                                                         | Stato                      |
| --- | --------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------- |
| 1   | **Mexal (Passepartout)**                            | **REST API** (ribaltata da CSV/FTP il 07/07). Inbound: clienti, agenti, condizioni di pagamento, destinazioni, fatture, ordini, prodotti, scoperto. Outbound: ordini (+ creazione account per i prospect, insieme all'ordine). API agenti mancante → copia manuale del codice a ogni assunzione. Contatto: Mirko (Creosoft) — Fabrizio lo mette in contatto con ROMI. Da progettare la sync in dual-run. | 🟡 in analisi              |
| 2   | **WooCommerce ×2** (eventi/palco + libri/marketing) | API (non plugin). Verificare se bastano le API standard Salesforce; chiavi CK/CS da Sabatino; dedup email+P.IVA; promo 2×1 = qtà 2 @50%.                                                                                                                                                                                                                                                                 | 🟡                         |
| 3   | **DocuSign**                                        | AppExchange; tracking stato envelope; tre tipologie di documenti firmati + template preventivo.                                                                                                                                                                                                                                                                                                          | 🟡 in attesa dell'acquisto |
| 4   | **Anticipay (ex CreditSafe)**                       | Lookup P.IVA che auto-compila anagrafica + legale rappresentante; deve scattare per TUTTI i nuovi account (non solo all'ordine); alert su P.IVA invalida; probabilmente solo P.IVA italiane (verificare skip estero). Decisione tempi (con Mexal per Pienissimo vs fase 2 per ROMI) 🔴 pendente.                                                                                                         | 🔴                         |
| 5   | **GLS**                                             | Eventi di conferma consegna (trigger flusso libro). Da zero.                                                                                                                                                                                                                                                                                                                                             | fase 2                     |
| 6   | **Teachable**                                       | API completamento corso (confermata facile).                                                                                                                                                                                                                                                                                                                                                             | fase 2                     |
| 7   | **Pienissimo Software SRL (Zoho)**                  | Ordini con prodotto P-Pro passano automaticamente alla software company (entità separata, mantiene Zoho). Discriminante = prodotto.                                                                                                                                                                                                                                                                      | 🟡 design                  |
| 8   | **Gmail/Outlook**                                   | Connettori nativi, sync email + calendario — urgente (agende cartacee).                                                                                                                                                                                                                                                                                                                                  | ✅ deciso, da configurare  |
| 9   | **3CX + AI interna**                                | Registrazione chiamate → CRM → insight di coaching. Stato del setup commerciale 3CX MAI riferito (aperto dal kickoff).                                                                                                                                                                                                                                                                                   | 🔴 fermo                   |
| 10  | **Meta/Google Ads**                                 | Costo di acquisizione + campagna di origine sul contatto (alimenta il pannello RFM).                                                                                                                                                                                                                                                                                                                     | dopo                       |

## 5. Requisiti analytics e reporting

- **Catena di tracciabilità in entrambe le direzioni**: fattura ↔ ordine ↔ preventivo ↔ opportunità ↔ campagna ↔ lead — ID a cascata; criterio di accettazione del blueprint. (16/06)
- **Matrice RFM ricostruita in Salesforce**: base data-ordine (non data-fattura — la fatturazione annuale falsifica), segmentata per linea di prodotto (corsi / piattaforma / PP), sulla pagina account con costo di acquisizione + campagna di origine. Sostituisce l'SQL-su-Mexal di Fabrizio. Workshop dedicato. (16/06)
- **Analisi no-show**: tag fonte di acquisto per cliente + propensione no-show per fonte + dashboard composizione sala (alimentate dagli stati check-in campagna). (27/05, 08/06)
- Dashboard: filtrate per commerciale di default; vista trasversale del responsabile; conteggi opportunità per fonte incl. split cliente esistente vs new business. (03/06)
- Report esportabili in Excel + schedulabili via mail. (27/05)

## 6. Sicurezza e visibilità

- ~6 commerciali; modello di sharing speculare all'organigramma (nella survey). Default **restringi-poi-amplia**, mai il contrario. Riassegnazione (clienti dormienti) manuale ora; regole automatiche quando Pienissimo definirà le soglie di dormienza (🔴 aperto dal kickoff). Blocco modifica ordini post-fatturazione con 1–2 eccezioni admin. (03/06, 30/06)

## 7. Decisioni di configurazione trasversali

- Traduzioni italiane per label/stati/guide custom. (03/06)
- Riferimento terminologico = Salesforce: lead → opportunità → preventivo → ordine. (30/06)
- Partire semplici: transizioni di stato manuali, automatizzare dopo. (16/06)
- Regole duplicati: form email O telefono; WooCommerce email + P.IVA; matching lead↔account per P.IVA/società in conversione. (16/06, 02/07)

## 8. Già risolto (non rimettere in discussione)

Morris AI scartata (AI interna) · fase demo conclusa · scadenza Zoho = 31/10 · NBA/Einstein parcheggiato (non licenziato) · QR vincolato alla firma approvato dalla direzione · fatturazione multi-tranche Mexal confermata possibile (scadenze per riga) · file-vs-API ribaltato su API · codici BLO pensionati · WooCommerce = API · un-bundle-per-ordine confermato · la "contraddizione" sul trigger biglietti era terminologia (ciclo a 3 stadi) · separazione flussi opportunità = **Record Type** (drill-me 13/07) · modello dati bundle = **oggetto ponte, spalmato sul collegamento**, quindi un prodotto può stare in più bundle (16/07) — self-lookup `Parent__c` ritirato · anagrafica prodotto `anar_PIE_ricla.xlsx` decodificata (23/07): `_ARTIP` A=prodotto / Z=rata BLO / C=bundle PACK; l'apparato C/Z/BLO/PACK **non migra**; classificazione bundle = anno-solare→evento (dipendente) + tipologia-bundle, ricostruita pulita; **"anno solare" (bundle) ≠ "anno accademico" (biglietti)**.

## 9. 🔴 Decisioni/input bloccanti — da chiudere prima del congelamento del blueprint

1. ~~**Review del flusso lead/opty** con Daniela (riscrittura di Elena + segmento registrato) — l'ultimo grande design non approvato; rimandato DI NUOVO oltre il 9/7, nessuna novità al 13/07 → sollecitare con forza. (#19)~~ → ✅ **CONFERMATO nella business review del 31/07**; restano solo voci di configurazione (#59). Vedi §10.
2. **Demo del bundle custom** — ✅ costruita e verde in UAT il 16/07 sull'oggetto ponte `BundleComponent__c`; il criterio di accettazione (statistica per prodotto via prezzi spalmati) è soddisfatto, incluso uno stesso prodotto in due bundle con spalmati diversi. Ora serve **mostrarla a Pienissimo** + la stima effort di Andrea. (#13)
3. **Risposte marketing su form + sottodominio** da Matteo — blocca l'intero filone marketing dal 23/06. (#14)
4. **Chiusura acquisto DocuSign**. (#16)
5. **Tempi Anticipay** (con integrazione Mexal vs fase 2) + documentazione + regola P.IVA estere. (#21)
6. **Decisione flusso firma preventivo+contratto** (interna Pienissimo). (#27)
7. **Lista key user** (mai consegnata dal kickoff) e **stato 3CX** (mai riferito). (#1, #3)
8. **Avvio workbook data model**: struttura ROMI + liste campi Pienissimo da Zoho. (#24) ⚠ **Deve riportare la regola del 24/08 per cui `_ARCOD` è una stringa opaca** — codici che differiscono per uno zero iniziale sono prodotti diversi, e `Product2.Code__c` è un external id unico. Vedi §13.6.
   8b. 🔴 **`Product2.Evento__c` è sbagliata rispetto all'elenco eventi del cliente** — manca il valore `Happy Team` benché Happy Team abbia un prezzo e stia nel bundle Academy in qtà 2; `Camerieri` troncato; un `ND` inventato; e la matrice di dipendenza `Anno_Solare__c` **non ha alcuna fonte lato cliente**. Correggere prima di qualsiasi import prodotti. (#46, §13.2)
9. Input Pienissimo ancora dovuti: template preventivi + mail reali (#26), Google Sheet dei form con campi fonte nascosti (#33), chiavi CK/CS WooCommerce (#22), regole di dormienza (#8), scelta canale di notifica.
10. Conferma di fattibilità: scope raggiungibile entro 29/09 / 31/10 con l'attuale lista integrazioni — ROMI ripianifica e si impegna. (#4)

---

## 10. Aggiornamento 03/08/2026 — sweep multi-sorgente

Compilato il 03/08/2026 da Slack `#tproj-pienissimo`, Gmail, Google Drive e Fathom, su cinque sessioni mai confluite nei §1–§9: **14/07** integrazione Mexal, **16/07** demo bundle + flusso ordini, **22/07** bundle + flusso biglietti, **29/07** follow-up temi aperti (nessuna minuta circolata), **31/07** business review. Dove questa sezione contraddice i §1–§9, prevale questa.

### 10.1 Tempistiche — la data è il 6 ottobre 2026

Elena pubblica la stessa riga in ogni status settimanale dal 26/06: **go-live 6 ottobre 2026, focus sulle integrazioni WooCommerce + Mexal**, con le integrazioni minori rimandate a una seconda fase. L'impostazione "Fase 1 entro fine settembre / Fase 2 entro fine ottobre" del §1 è precedente ed è superata — ma il contratto Zoho scade comunque il **31 ottobre**, quindi la finestra di dual-run si riduce a ~3 settimane. Nota di Elena del 31/07: la data di go-live "sta iniziando a non essere più una notizia positiva dati i tempi". È fissata una **sessione di chiusura giovedì 6 agosto, 15:00–17:00** ("Chiusura ultimi punti aperti") e diverse risposte lato cliente sono attese _prima_.

### 10.2 Cosa è stato approvato

- **Flusso Lead/Opportunity — CONFERMATO (31/07).** Il marketing converte i lead in opportunità; i tutor gestiscono il richiamo con task automatici e stati dedicati; i contatti qualificati bypassano le fasi iniziali per accelerare la trattativa. Il più grande design non approvato del progetto è chiuso. Resta la configurazione: stato "qualificato da ricontattare", pulsante di creazione manuale preventivo, scadenza come campo obbligatorio all'invio, alert automatici al secondo giorno e alla scadenza. Marco Montesi deve i tempi di validità preimpostati per categoria prodotto e linea di business.
- **Bundle — APPROVATO (22–24/07).** Confermato con Daniela: **si fattura il singolo prodotto elementare**, mai una cifra generica. Il nome del bundle diventa la descrizione portata su Mexal; codice e date di scadenza restano a livello di riga. **Solo l'amministrazione** crea i bundle su Salesforce; i singoli prodotti continuano a essere configurati su Mexal. Residui: la stima di effort di Andrea e un buco reale — nulla impedisce all'amministrazione di associare un articolo non coerente con la categoria del bundle (oggi solo attenzione manuale).

### 10.3 Flusso ordini — tranche, contratti, report

- **Le "rate" diventano "tranche"** (oggetto custom), costruite automaticamente dalle **date di scadenza delle righe d'ordine**: righe con la stessa scadenza formano una tranche. L'ordine intero passa da Salesforce a Mexal con il riferimento tranche **a livello di riga**, non come oggetto. Mexal aggiorna lo stato pagamento per riga; Salesforce aggrega verso la tranche — Mexal non scrive mai direttamente la tranche. In fatturazione: **n fatture Mexal → n fatture Salesforce**.
- **La generazione automatica del contratto è legata al codice prodotto, non allo stato ordine** — il contratto Performance Plus e le sue logiche (date, stato, totale, fatturato, incassato, insoluto) partono dal codice prodotto, esattamente come per i bundle. Ipotizzati i "tipi ordine" (bundle da palco, palco/performance) per separare flussi e reportistica.
- **Due report permanenti**: _insoluti_ settimanale (es. lunedì) a commerciale + amministrazione — fatture emesse e non pagate con scadenza antecedente alla data di controllo, produzione rimossa dalla distribuzione; e _tranche in scadenza_ all'amministrazione prima di fine mese per il mese successivo. Entrambi sempre disponibili e aggiornati, senza lancio manuale.
- **Performance Plus** può nascere da bundle da palco o da inserimento diretto dei tutor. La valutazione di Marco — un'opinione, non una certezza — è che la vendita da palco di questo servizio sia ormai remota, vista l'evoluzione verso un modello consulenziale via tutor; va comunque tenuta come casistica.

### 10.4 Biglietti e firma — dietrofront su DocuSign

- **Regola di generazione asset**: ogni ordine con un prodotto di tipo "evento" crea automaticamente una **Campagna** (se assente) e **un Asset per ciascun codice articolo evento** — anche con bundle multi-evento e ordini inseriti dai tutor. Terminologia fissata: l'**Asset è il record**, il **QR è un valore contenuto** in esso.
- 🔴 **DocuSign non è più certo.** Il 22/07 Sabatino ha comunicato che, in base all'ultimo confronto con Daniela, DocuSign potrebbe essere abbandonato mantenendo temporaneamente il **processo cartaceo** (PDF stampato, firmato e consegnato al check-in). Aurel ha proposto una via intermedia: firma cartacea con caricamento del documento scansionato/fotografato su una **pagina Community personalizzata**, evitando i ~**€1,80–2 a documento** ma con verifica umana necessaria (nessun controllo automatico possibile su un PDF). Scartata la firma "in link" — nessuna valenza legale/GDPR. Andrea ha segnalato che alcuni clienti non gestiranno scarico → firma → ricarico e si presenteranno comunque col cartaceo. **31/07: Sabatino deve trovare una soluzione valida entro il 6 agosto, altrimenti prepara la procedura per i contratti stampati.** L'ultimatum di Elena resta: senza news si tiene il cartaceo as-is. ⚠ L'incertezza tocca **solo la fase di raccolta firma** — creazione ordine/asset a monte e scansione QR/controllo accessi a valle non cambiano.
- **Note di credito** (il tema del §2 passa da questione di licenze a flusso vero): l'amministrazione crea la nota di credito e la collega **sia all'ordine sia alla riga d'ordine** — il livello riga serve per gli storni parziali su bundle multi-evento. Le note di credito su prodotti "evento" portano **automaticamente l'Asset corrispondente ad Annullato**. Il rimborso di norma è un credito per acquisti futuri anziché un bonifico, gestito dal tutor. Non urgente, ma Elena deve un diagramma dedicato.

### 10.5 Nuovo workstream — link di checkout WooCommerce (Salesforce → WooCommerce)

Deciso il 31/07, specificato in `Integrazione_Salesforce_WooCommerce.docx` (Sabatino, 31/07). Il tutor genera dall'Opportunity un URL di checkout che porta con sé l'id dell'Opportunity, così l'ordine risultante è attribuibile:

1. **Salesforce** costruisce `https://<sito>/checkout/?add-to-cart=<woo_product_id>&sf_opp_id=<opportunity_id>` (opzionali `quantity[...]` e `coupon`).
2. **WooCommerce** — un must-use plugin (`wp-content/mu-plugins/sf-opportunity-tracker.php`, deliberatamente _non_ `functions.php`) cattura `sf_opp_id` in sessione + cookie a 30 giorni, lo scrive alla creazione dell'ordine come meta `_sf_opportunity_id` e lo riespone via REST API come `sf_opportunity_id`.
3. **Salesforce** legge `/wp-json/wc/v3/orders/{id}` con Consumer Key/Secret, trova l'Opportunity per id, scrive `WooCommerce_Order_Id__c`, Amount e CloseDate e porta lo stage a **Closed Won**, innescando le automazioni a valle.

Da costruire — Salesforce: `WooCommerce_Product_Id__c` su Prodotto (popolato per ogni articolo a catalogo), `WooCommerce_Order_Id__c` su Opportunity, il pulsante generatore link con tendine prodotto/quantità (Aurel), la logica di lettura ordini. Pienissimo: installare il mu-plugin, generare le credenziali REST e consegnarle, creare il template email precompilato (Sabatino), fissare la call tecnica congiunta (Sabatino), poi test end-to-end (Aurel + Sabatino).

🔴 **Tre decisioni aperte**: job pull vs webhook WooCommerce (in produzione è consigliato il webhook); fonte di verità dei prezzi — listino WooCommerce vs prezzi negoziati Salesforce tramite **coupon dinamici monouso**; id in chiaro (indovinabile) o token firmato.

### 10.6 Mexal — sbloccato

**Le credenziali WEBAPI sono state consegnate il 15/07** da Mirko Merendi (Kreosoft): `https://services.passepartout.cloud/`, dominio **PIENISSIMO**, azienda **PIE**, utente dedicato, password inviata separatamente a Fabrizio. Meccanica concordata il 14/07:

| Tema              | Decisione                                                                                                                    |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| Fonte di verità   | **Salesforce** per le nuove creazioni; **Mexal** per le modifiche amministrative; riallineamenti periodici                   |
| Permessi          | Modifica dell'anagrafica cliente sincronizzata ristretta agli utenti admin — i commerciali non devono alterarla dopo la sync |
| Strategia di sync | **GET notturne** schedulate, solo delta, su "data ultima modifica"                                                           |
| Fatture           | ~**2.300 fatture nel 2025** → filtri temporali + paginazione, contro i limiti 6 MB sync / 12 MB async                        |
| Ordini            | Niente GET ripetute (l'id torna in creazione); invece un **pulsante "rinvio ordine"** per errori/modifiche                   |
| Prodotti          | Configurati su Mexal; **pulsante di importazione on-demand** (non solo notturna) per la disponibilità immediata alla vendita |
| Agenti            | Su Mexal sono **fornitori**, filtrati per mastro — codici che iniziano per **610** per l'azienda "P"                         |
| Ambiente di test  | **Non esiste** → va creata un'azienda di test per validare POST e ordini di prova senza toccare la contabilità reale         |
| Anagrafica        | Campo che referenzia codice/P.IVA precedente, così i **cambi di ragione sociale** non spezzano lo storico                    |

Sempre il 14/07: gli **ordini a zero euro** (biglietti gratuiti) restano nel CRM per attivare la generazione biglietti e **non** vanno a Mexal; la P.IVA è la chiave primaria del cliente e Anticipay oggi verifica solo in fase di importazione ordine, bloccando i trasferimenti Zoho→Mexal sui dati errati.

### 10.7 Analytics — percorso di ingestion Data 360

Risposta interna di Davide Bocchieri (29/06), non ancora progettata né mostrata al cliente: la catena as-is (CSV notturni Mexal → FTP su Work Drive Zoho → ETL Zoho Data Prep → data warehouse → Zoho Analytics) si traduce su Salesforce in **Mexal → Google Cloud Storage → ingestion Data 360 → trasformazione → report/dashboard standard su oggetti Data 360** — dati esterni utilizzabili per la reportistica senza caricarli tutti come record CRM. Le licenze sono coperte via MC Growth. Le capacità di trasformazione dentro Data 360 hanno però dei limiti: da testare prima di impegnarsi.

### 10.8 🔴 Contenzioso commerciale — perimetro fuori contratto

Elena segnala lo stesso punto rosso in tre status settimanali consecutivi: **GLS, Teachable e l'integrazione Salesforce↔Zoho** (ordini Pienissimo Pro della **Pienissimo Software Srl — società diversa dal cliente di questo progetto**) non sono stati discussi in prevendita, **non risultano a contratto** e andrebbero valutati e quotati come evolutiva separata, come concordato con Andrea G. Sabatino e Fabrizio non erano d'accordo, sostengono che di Zoho si fosse parlato, e hanno portato il tema a Daniela. ROMI deve una quotazione per lo sviluppo Salesforce↔Zoho se resta nel perimetro. **Non risolto al 03/08** — e contraddice direttamente la mappa integrazioni del §4, che elenca GLS e Teachable come normali deliverable di fase 2.

### 10.9 Altri fili aperti dallo sweep

- **Marketing parzialmente sbloccato**: sottodominio creato e informazioni consegnate; la titolarità lato ROMI passa a **Fabrizio Mastracci**. Resta l'attesa della review Pienissimo sull'Excel con **oltre 100 form**.
- **Data model workbook**: Sabatino si è impegnato il 22/07 a completarlo entro la settimana successiva — `Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx` nella cartella Drive `[Pienissimo] Fase Progettuale`. Pienissimo deve i campi Zoho per Account, Referente, Opportunity, Offerta, Ordine, Articoli.
- **Procedura accettazione ordine e contratti**: Marco Montesi + Elisa Migliano devono chiuderla con Daniela e comunicarla a Elena **entro giovedì 6 agosto**.
- **Pulsanti accetta/rifiuta nell'email del preventivo** che pilotano lo stato Preventivo/Opportunity: ROMI valuta fattibilità e rischio di modifica dati CRM da parte di clienti esterni.
- **Date evento**: "Camerieri Venditori" 3 novembre o rinvio ad aprile; **Pienissimo Live 24–26 novembre**, tempi di consegna biglietti (60 giorni as-is — si può posticipare?).
- **Il codice bundle viene comunicato a WooCommerce manualmente, a voce**, per scelta, così da mantenere flessibilità a ridosso degli eventi.

---

## 11. Aggiornamento 06/08/2026 — sessione di chiusura dei punti aperti

Compilato dalla sessione **06/08 "Chiusura ultimi punti aperti"** (2h30m, Google Meet + note Gemini), emersa il 07/08 dal canvas Slack `#tproj-pienissimo`. È la sessione che il §10.1 anticipava senza poterne riportare gli esiti. **Dove questa sezione contraddice i §1–§10, vince questa sezione.** È la riunione più densa di decisioni dal 22/07 e l'ultima sessione operativa sostanziale prima della pausa di agosto — tutti rientrano intorno al **24–26 agosto**.

⚠ Note sulla fonte: l'auto-summary di Gemini contiene almeno un errore netto (sostiene che gli asset restino _Disponibile_ fino all'utilizzo — Sabatino si è corretto 40 secondi dopo mantenendo _Assegnato_), e attribuisce in modo approssimativo gli interventi amministrativi e tecnici — l'autorità operativa è sempre **Elisa Migliano**, che gestisce lei stessa l'infopoint agli eventi e ha fatto le correzioni decisive su fatturazione e match. Da notare inoltre che **Fabrizio Mastracci, pur nell'invito, si è scollegato alle 00:01:30** senza contribuire. Questa sezione segue la trascrizione. **Date di rientro concordate in sessione:** Elisa 17/08 · Aurel 24/08 · Sabatino 25/08 (chiede di essere convocato dal 26) · Fabrizio Paganelli ~31/08 · Andrea Parmeggiani terza settimana di agosto. Finestra operativa: **26–29 agosto**. Dettaglio completo: [`results/2026-08-06-chiusura-punti-aperti.it.md`](results/2026-08-06-chiusura-punti-aperti.it.md).

### 11.1 Firma — DocuSign è risolto, separato in due

Il 🔴 "DocuSign potrebbe essere abbandonato" del §10.4 è **risolto**, separando la questione:

- ✅ **Preventivi / contratti → DocuSign C'È.** Flusso: mail con un **link, non bottoni** → landing page con preventivo + contratto + condizioni generali (**un unico PDF**) → il cliente clicca **Accetto / Rifiuto** → il rifiuto porta il preventivo in _Rifiutato_; l'accettazione invia i documenti **via DocuSign** → la firma porta il preventivo in _Accettato_ → **l'ordine si genera automaticamente**. Il preventivo parte mentre l'opportunità è _in trattativa_, ed **è da lì che partono i 5 giorni** di validità; scaduti, l'opportunità sta _in attesa accettazione_ e **la stessa landing page continua a funzionare** — il cliente può accettare settimane dopo e il flusso procede identico. La ragione per cui ROMI ha scartato i bottoni in mail proposti da Elisa: _"noi non abbiamo controllo su quello che mandiamo a livello di email, dobbiamo per forza rimanere sul CRM."_
- ✅ **Documentazione biglietti / partecipanti → DocuSign NON C'È.** Elena: _"la firma digitale c'è solo per i preventivi."_ I partecipanti firmano **su carta** al check-in. Il caso limite "mancata firma digitale" è stato eliminato dal disegno.

Questo **elimina anche l'idea dei pulsanti accetta/rifiuta in mail del §10.9** — la landing page la sostituisce, e con essa il rischio che clienti esterni modifichino direttamente dati CRM.

### 11.2 Modelli di stato ordine e opportunità

- ✅ **Stati ordine: Ordinato → Fatturato → Incassato.** Il vecchio **"Chiuso acquisito" è eliminato** (Fabrizio Paganelli: _"non serve più"_). 🟡 Un quarto stato **_Perso_**, legato alle note di credito, è stato ipotizzato e lasciato indeciso (_"Non lo so come funzionerà"_), ed Elena ha segnalato che l'insieme è scarno: _"mi sembrano troppo pochi"_.
- ✅ **L'Opportunity passa a Chiusa Vinta solo quando l'ordine raggiunge _Incassato_** — è il pagamento a chiudere l'opportunità, non la firma. Lega la regola "closed-won guidato dal pagamento" del §2 a uno stato esplicito.
- ✅ **Le opportunità Performance Plus vanno tipizzate dal tutor in creazione** — **attivazione** vs **rinnovo**, obbligatorio e manuale, perché la generazione del contratto ne dipende.
- ✅ **La data di inizio/fine servizio è dello Strategist, non del contratto.** Firma ≠ inizio servizio; i clienti vanno in coda giorni o settimane (Marco Montesi). Il responsabile di reparto inserisce la data reale all'avvio. ROMI svilupperà un **banner/alert o email quando il campo data inizio è vuoto**.

### 11.3 Biglietti e asset — la macchina a stati, definitiva al 06/08 e rimessa in discussione il 19/08 e il 20/08

| Stato                           | Trigger                                                                    |
| ------------------------------- | -------------------------------------------------------------------------- |
| **Ordinato**                    | Scende l'ordine (es. da WooCommerce); l'asset viene creato                 |
| **Disponibile**                 | La fattura che contiene quella riga d'ordine è **incassata integralmente** |
| **Assegnato**                   | Documentazione + QR code inviati via mail al partecipante nominativo       |
| **Utilizzato / Non utilizzato** | Impostati dalla scansione del QR all'evento                                |

_Assegnato_ stava per essere eliminato quando la firma è uscita dal flusso biglietti; **Sabatino l'ha mantenuto per il reporting** — _"ci fa statistica per capire quante persone hanno il biglietto nelle mani."_

🔴 **Rimessa in discussione il 19/08, e non ancora risolta.** Un nuovo `Flusso Biglietti.drawio` è comparso in `[Pienissimo] Fase Progettuale` il 19 agosto, disegnato da Elena Spini. La riga degli stati vi compare con **sette caselle**, con l'aggiunta di **`Rinuncia`** — annotata _"avviene nella comunicazione dei partecipanti o accetta o rinuncia"_ — come casella distinta da `Annullato`. Fino al 19/08 il record trattava _rinuncia_ come formulazione discorsiva per `Annullato`; in questo disegno sono due momenti diversi, il primo quando il referente rinuncia alla richiesta della lista partecipanti, il secondo su cambio nome o nota di credito. Lo stesso file aggiunge un pulsante **`Aggiornamento Incasso`**, riservato all'amministrazione, che riporta l'asset **all'indietro**, da `Disponibile` a `Ordinato`, quando un importo è stato imputato alla tranche sbagliata (#91). ⚠ **Nessun verbale, registrazione o messaggio accompagna il disegno**, quindi nulla di tutto ciò è concordato — la picklist non va riconfigurata su questa base. Vedi #74, #91.

🔴 **Aggravato il 20/08 — ora è nel master.** `Flows & Objects.drawio` è stato ri-decodificato il 20 agosto nella versione delle 15:36 UTC e la riga a sette caselle **è stata recepita nel file master**, nella pagina `Flusso Biglietti`, con la stessa annotazione — così come il pulsante `Aggiornamento Incasso`. `Rinuncia` non è quindi più confinato a un disegno separato: è ora nel **file su cui il registro dei requisiti viene validato**. Il registro non è stato comunque modificato, perché la modifica resta non verbalizzata, ma lo scarto fra il registro e la sua stessa fonte è ora reale. Lo stesso giorno, accanto al pulsante, è stata disegnata una **nuova domanda**: _"Scadenziario MEXAL - Check con Andrea. Capire se da fattura NON pagata (Scadenziario) è possibile aggiornare ASSET allo stato prima"_ — cioè se una fattura **non pagata** su Mexal possa pilotare automaticamente lo stesso ritorno indietro, il che ne farebbe un comportamento di integrazione e non un pulsante (#92). La sede c'è: la **review Mexal con il cliente di mer 26/08**. ⚠ Il meeting asset convocato da Elisa Migliano per il 20/08 non ha lasciato **registrazione, voce in canvas né messaggi**; se si sia tenuto non è a verbale. Vedi #74, #91, #92.

⚠ **La regola di disponibilità del §10 era ambigua; la formulazione concordata è "fattura pagata a livello di rata/tranche".** Elisa: _"quel biglietto è disponibile quando la fattura con la quale l'ho fatturato deve essere integralmente pagata, tutta pagata."_ Il pagamento parziale non libera **nulla**. Le righe d'ordine si raggruppano in tranche per **data di scadenza** (evento 1+2 → tranche 1 al 31 gen, evento 3+4 → tranche 2 al 28 feb, …); ogni tranche è fatturata separatamente, e quando _quella_ fattura è integralmente incassata _quei_ biglietti passano a Disponibile. ⚠ Punto critico: **la composizione delle tranche segue la gestione del pagamento del cliente, non gli eventi** — _"ci sono tot rate che vengono suddivise sulla base della gestione del cliente, non sulla base dell'evento"_ — quindi il biglietto di un evento può stare dietro voci non correlate nella stessa fattura.

**La fattura deve arrivare su Salesforce, e il match è sul numero di riga d'ordine — non sulla data, non sul prodotto.** Due chiavi candidate sono state testate e scartate in sessione, entrambe da Elisa:

- **Per data** — non funziona perché la data della tranche è la _data di presumibile incasso_ e Pienissimo fattura **in anticipo** (le tranche in scadenza il 31 gennaio si fatturano a inizio gennaio).
- **Per prodotto** — non funziona perché _"un tutor può mettere anche lo stesso codice due volte nello stesso ordine"_.

La fattura Mexal porta **cliente, numero documento, riferimento numero d'ordine, codice articolo e numero di riga d'ordine**; il match è sul **numero di riga d'ordine**, secondo il principio di Elisa: _"è bene lavorare su elementi che sono nascosti ai tutor."_ Aurel osservava che sarebbe bastato un segnale "righe pagate" senza la fattura; **Elena ha imposto il contrario** — la fattura serve per le logiche di reporting concordate.

Deciso inoltre:

- ✅ **Un prodotto evento creato su Mexal genera automaticamente la Campagna Salesforce corrispondente** con il sync notturno, così la presenza si indicizza sulla campagna alla scansione.
- ✅ **La tipologia biglietto diventa un menù a tendina nell'anagrafica prodotto** (Gold / Silver / Executive …). Posizione precisa: ogni tipologia **ha già un proprio codice prodotto** (Camerieri Venditori Silver ≠ Gold), ma un codice non è filtrabile in modo affidabile, quindi Elisa ha accettato di aggiungere il campo — _"mettiamo un campo in anagrafica, un menù a tendina tipo biglietto"_. Fabrizio Paganelli aggiunge inoltre un **flag evento** (distinto dai flag di eleggibilità bundle già esistenti).
- ✅ **Un bundle multi-evento crea automaticamente un asset per ogni evento.**
- ✅ **Raccolta dati partecipanti**: l'acquirente — sempre il titolare dell'azienda che ha pagato, e intestatario iniziale di **tutti** i biglietti — riceve una landing page con una riga per biglietto acquistato e inserisce **nome, cognome, email e telefono** di ogni partecipante → Salesforce collega il contatto all'asset, **crea il contatto se assente**, aggiunge il **Campaign Member**. Ogni partecipante riceve poi il proprio documento con QR e lo stampa. ⚠ Lo step "scegli l'evento" ipotizzato da ROMI è **eliminato** — Sabatino: _"No, non scelgono mai loro. Noi gli diciamo cosa devono fare."_
- ✅ **Due percorsi distinti per i casi limite — da non confondere.** _Cambio nominativo **prima** dell'evento_: un pulsante sull'account elenca gli asset di quell'account; annulla il vecchio nominativo, inserisce il nuovo, **si genera un nuovo QR** (il documento riporta nome partecipante ed evento sopra il codice) e la documentazione aggiornata viene inviata **all'indirizzo della nuova persona**. _Sostituzione o mancanza di documenti **al** check-in_: il personale verifica biglietto + ordine + pagamento all'infopoint, il partecipante **rifirma il modulo cartaceo**, il personale inserisce i dati a mano — **in questo percorso non si emette alcun QR**. Il caso più frequente non è la sostituzione ma chi non ha stampato o non ha ricevuto la mail; Elisa ha indicato una causa reale — clienti **disiscritti dalle mail marketing** smettevano di ricevere i biglietti, _"un cane che si mordeva la coda"_.
- 🔴 **Il percorso manuale ha un buco di tracciamento non chiuso**: un sostituto inserito a mano rischia di non risultare Campaign Member con il biglietto marcato utilizzato. Elena ha sollevato il punto; Elisa l'ha ridimensionato contando sulla competenza del personale. **La gestione del Campaign Member per gli inserimenti manuali resta non disegnata** — e l'analisi presenze/no-show è un obiettivo dichiarato del progetto.
- ✅ **Note di credito**: un pulsante a **livello di ordine** seleziona le righe d'ordine da stornare, parzialmente o totalmente; per i prodotti _evento_ annulla anche l'**asset** collegato.

### 11.4 Bundle — eliminata la duplicazione

✅ **I bundle si creano solo su Salesforce, solo dall'amministrazione**; i singoli prodotti continuano ad arrivare da Mexal. La duplicazione prevista per vendite da palco vs recall tutor sparisce — quella distinzione viaggia ora sulla **tipizzazione dell'Opportunity**. ✅ Confermato di nuovo: **nessuna validazione della composizione del singolo bundle**. Perimetro preciso — due flag a livello prodotto **esistono** (eleggibile da bundle, solo bundle, confermato da Aurel quando Fabrizio Paganelli ha contestato il punto); ciò che **non** esiste è la validazione che un prodotto eleggibile appartenga a _quello specifico_ bundle. Il gap del §10.2 è quindi **accettato, non risolto**.

### 11.5 WooCommerce — webhook, e una data di partenza

- ✅ **L'integrazione avviene via Webhook**, scelta contro il polling. Chiude la prima delle tre decisioni aperte del §10.5.
- ✅ **Pulsante "Crea link" sull'Opportunity per il tipo "Recall tutor"**, che genera il link di checkout contenente l'ID Opportunity Salesforce, inviato al cliente via mail.
- 📅 Scambio credenziali e test dei payload dal **26 agosto** (Sabatino + Aurel).
- 🔴 Le altre due decisioni del §10.5 — **fonte di verità dei prezzi** (listino WooCommerce vs prezzi negoziati Salesforce via coupon one-shot) e **id opportunità in chiaro vs token firmato** — **non** sono state discusse e restano aperte.

### 11.6 Qualità del dato e migrazione

- ✅ **La verifica P.IVA si sposta dentro Salesforce e gira alla generazione del PRIMO ordine di un account**, non alla creazione dell'account. L'as-is gira prima della fatturazione su Mexal: legge la P.IVA dell'ordine, controlla l'anagrafica Mexal e, se assente, chiama un **servizio di business information** che restituisce ragione sociale, indirizzo, PEC e legale rappresentante — un'anagrafica _"corretta al 99,5%"_. **Elisa ha proposto di spostare la chiamata su Salesforce alla generazione dell'ordine**, scrivendo i dati ufficiali direttamente su Salesforce _"per cui quando Salesforce passa i dati a Mexal siamo sicuri che i dati sono già puliti"_; Elena: _"Questo mi piace molto."_ Stessa regola per gli ordini WooCommerce. Argomento costi di Elisa: gli eventi gratuiti raccolgono 3.000–6.000 iscritti (6.000 al Food Marketing l'anno scorso) di cui forse 250 acquistano. Un account già verificato porta un **flag "consolidato"** e non viene riverificato; i fallimenti generano una **email di notifica a un indirizzo amministrazione che Pienissimo fornirà**; un **pulsante di ri-verifica manuale** sta sia sull'ordine sia sull'account (lato account manuale, stessa API). Oggi una P.IVA errata blocca la generazione dell'ordine su Mexal e l'amministrazione telefona al cliente per correggerla a mano. ⚠ Il fornitore **non è nominato in modo univoco** — l'audio lo storpia; i meeting precedenti citano **Anticipay**, compare anche **CreditSafe**. Elisa ha confermato che il servizio è **già attivo in Pienissimo** e può passare i riferimenti. Call tecnica con **Andrea Parmeggiani** (`a.parmeggiani@pienissimo.pro`), terza settimana di agosto.
- ✅ **La Partita IVA diventa obbligatoria nei form lead usati in diretta** — accettato sapendo che gli iscritti agli eventi gratuiti inseriranno dati spazzatura ("00"), corretti al pagamento. È la validazione all'ordine qui sopra a intercettarli davvero.
- ✅ **Volumi di migrazione corretti**: ~**17.000** record nell'anagrafica clienti Zoho, di cui solo ~**8.500** sono clienti veri con ragione sociale censita; il resto viene eliminato prima dell'import. Il filtro operativo di bonifica è il **codice cliente Mexal** — _"andremo a caricare solo i clienti che hanno il codice cliente Mexal."_ _(Supera il "~6.000 lead/account vs ~7.500 clienti paganti" del §1.)_
- ✅ **La mappatura campi mantiene le etichette originali Zoho** nel file condiviso. Il modulo cliente porta ~**150 campi di cui se ne usa circa un quarto**; Pienissimo elenca solo ciò che vale la pena spostare, e Aurel mappa in fase di inserimento dopo una **call congiunta campo per campo**. La mappatura era al ~95% in sessione, promessa per il giorno dopo. 🟡 **Lead e Referente/Contatti sono l'eccezione** — Elisa ha rifiutato di farli da sola (_"non sono sufficientemente competente"_); da fare a sei mani con Sabatino e Marco. 🟡 **Campi asset deliberatamente rimandati** alla revisione del flusso: oggi Pienissimo ha **evento/edizione, anno accademico, anno di competenza** (l'ultimo guida il movimento di "magazzino" del biglietto).
- 📅 Andrea Di Cicco invia un file con le **domande aperte sulla mappatura campi Mexal**; risponde Elisa, con escalation a Kreosoft se serve.

### 11.7 Marketing e lead

- ✅ **Il funnel di comunicazione evento si automatizza a 60 giorni dall'evento** (finestra 30–60 giorni, per ridurre i no-show), guidato dai tag account + data evento, con invio automatico del link per i dati partecipanti. I bundle multi-evento ricevono comunicazioni **per singolo evento**, ciascuna sul proprio conto alla rovescia — non tutte insieme.
- ✅ **Disegno del trigger**: un **job notturno** che legge la data di inizio della Campagna e seleziona gli account con ≥1 biglietto per quell'evento a data-inizio − 60 giorni. Il funnel parte da un **tag** applicato nel CRM agli account che hanno pagato e possiedono biglietti.
- ✅ **La mail con il QR per singolo partecipante parte da Salesforce, non da marketing**; solo la comunicazione iniziale del funnel è lato marketing. 🟡 **Non è deciso chi ospita la landing page dei dati partecipanti** (community Salesforce vs piattaforma marketing).
- 📅 Meeting dedicato ai funnel marketing dopo il **17 agosto** con **Rebecca Marmo** (`rebecca.m@pienissimo.com`, responsabile dei funnel biglietti), Marco e Matteo. Rebecca entra in **tutte** le call su flussi/campi/biglietti. Sabatino vuole **entrambi** i funnel già pronti puntati sui biglietti. ➖ La review dei 100+ form marketing è stata **depriorizzata dal cliente** in sessione.
- 🟡 **Assegnazione lead**: oggi Zoho distribuisce a rotazione un lead per tutor e Marco dice che non funziona più. La direzione concordata è **code per tipologia di servizio e/o geografia** con assegnazione automatica. ⚠ **L'assegnazione automatica basata sul carico non è disponibile con le loro licenze** (funzionalità orientata ai Case), quindi la risposta pratica è **regole + trasferimento massivo** — selezionare molti lead e riassegnarli in due click. **Marco deve fornire i desiderata concreti** una volta vista la piattaforma reale.

### 11.8 🔴 Programma e contestazione commerciale

- ✅ **Daniela ha approvato la timeline Fase 1 / Fase 2** così com'era — Sabatino: _"l'ha vista tutta, mi ha dato l'ok, non mi ha chiesto niente."_
- 🔴 **Ma non le è mai stato detto che esiste la contestazione di perimetro.** Sabatino, 02:24:17: _"Tutto questo è pienissimo pro, però **Daniela non sapeva questa informazione qui**, quindi tocca rifare un altro giro, ma questo giro me lo faccio dopo le ferie."_ La sua approvazione non può quindi essere letta come accettazione di perimetro o budget, e la conversazione correttiva è rimandata a dopo le ferie. La contestazione del §10.8 — **GLS, Teachable e l'integrazione Zoho per gli ordini Pienissimo Pro (Pienissimo Software Srl)** — richiede ancora _"valutazione economica contrattuale con Daniela per definire se il lavoro rientra in una fase aggiuntiva quotata o potrà essere gestita internamente da Pienissimo."_ Elena ha sollevato il punto; **Sabatino ha ammesso di non aver letto la minuta** che lo segnalava (_"Io non l'ho nemmeno letto quello, ho preso direttamente il link"_). Quarto meeting/status consecutivo che porta questa voce. **Rischio: l'approvazione della timeline venga citata più avanti come accettazione di perimetro.** Non esiste alcuna stima di costo/effort per la Fase 2 — esplicitamente rimandata "al rientro dalle ferie".
- 🔴 **Il rischio di planning è ora concentrato in una settimana.** Sabatino, Aurel e Andrea Parmeggiani sono fuori fino al ~24–26 agosto. Build dei webhook WooCommerce, integrazione servizio P.IVA, mappatura Zoho, revisione flusso asset e funnel marketing partono **tutti** nell'ultima settimana di agosto — contro un **go-live 6 ottobre** e una **scadenza Zoho al 31 ottobre**. Elena in sessione: _"a voi scade il contratto di Zoho."_
- 🟡 **Il flusso asset/biglietti richiede ancora una revisione dedicata** — sia Elisa sia Elena hanno detto che non è completamente specificato. Meeting dopo il 17 agosto, con Rebecca inclusa. Previsione di Sabatino stesso: _"vedrai che anche dopo lo sviluppo esce qualcosa che tocca cambiare."_

---

## 12. Aggiornamento 14/08/2026 — sweep documentale, nessuna riunione

Compilato da uno sweep completo di Gmail (67 thread fino ad aprile), dell'intera cartella Drive `[Pienissimo] Fase Progettuale`, di Slack e di Fathom. **Non si è tenuta alcuna riunione** — tutto ciò che segue proviene da documenti già esistenti e mai letti. **Dove questa sezione contraddice i §1–§11, prevale questa sezione.**

### 12.1 🔴 Gli sviluppi di Fase 1 finiscono il 10 settembre, non il 6 ottobre

`Pienissimo_Project Plan.pptx` (Elena Spini, 10 luglio, nella cartella Drive di progetto) fissa l'intera catena di milestone, e non era mai stato aperto:

| Data             | Milestone                                     |
| ---------------- | --------------------------------------------- |
| **10 settembre** | **Fine sviluppi Fase 1**                      |
| 25 settembre     | Approvazione Soluzione 1                      |
| 6 ottobre        | **GO-LIVE Fase 1**                            |
| 24 ottobre       | Fine sviluppi Fase 2                          |
| 31 ottobre       | Approvazione Soluzione 2 · scadenza Zoho      |
| **9 novembre**   | **GO-LIVE Fase 2**, poi supporto post go-live |

Il 6 ottobre che tutti citano è il **go-live**; UAT, fine tuning, bug fixing, formazione e l'import dati del ~1 settembre stanno tutti prima. Con il team di rientro il 24–26 agosto restano **circa due settimane di sviluppo**. **Il go-live di Fase 2 del 9 novembre non compare in alcun verbale, tracker o recap.** ⚠ Il piano è datato 10 luglio e potrebbe essere stato rivisto — confermare con Elena prima di pianificarci sopra.

### 12.2 La divisione in fasi è nel piano ROMI, e taglia da entrambe le parti

Lo stesso deck elenca **Fase 1**: WooCommerce → SFDC · Mexal ⇆ SFDC · Anticipay (ex CreditSafe) → SFDC. **Fase 2**: GLS → SFDC · Teachable → SFDC · Ordini Pienissimo Pro → Zoho Pienissimo Software SRL.

Sostiene la posizione ROMI della "fase separata". **Non** sostiene "fuori dal progetto": i tre elementi compaiono nel piano ROMI come perimetro, ed è quel piano che Sabatino dice sia stato approvato da Daniela. Vedi §12.3.

### 12.3 Il cliente ha messo per iscritto i tre punti contesi l'11 giugno

`Salesforce - Requisiti e Domande per Elena (16-06-2026).pdf` — documento di requisiti di Pienissimo, sette pagine, assente da ogni tracker fino ad oggi. Il §2.9 elenca **GLS** e **Teachball** sotto _"Integrazioni richieste"_; il §2.7 descrive **Pienissimo Pro** con _"instradamento diretto alla Software"_; la **domanda 10** riguarda GLS e Teachable, la **domanda 11** l'instradamento di Pienissimo Pro al team Software.

⚠ **Questo non decide la contestazione e non va presentato come se lo facesse.** L'11 giugno è _dopo_ il kickoff del 27 maggio, quindi non dice nulla sulla conversazione di prevendita su cui poggia la posizione ROMI. Spiega però perché Sabatino e Fabrizio sono sicuri, e significa che la discussione non si vince affermando che dei temi non si è mai parlato. La domanda che decide è più stretta: **erano a contratto.** Il record di prevendita non è nella casella di Aurel — la sua prima mail Pienissimo è del 24 giugno, un mese dopo il kickoff.

Lo stesso documento è all'origine di **"rinuncia al servizio"** (punto aperto interno con owner Fabrizio Paganelli) e di una domanda mai risposta sull'introduzione di uno stato **Prospect** (#90).

### 12.4 🔴 La chiave per il rilascio dei biglietti manca dalla mappatura Mexal

`Integrazioni pienissimo.xlsx` — la mappatura campi completata da Kreosoft, risposta da Mirko Merendi l'11 agosto — definisce **Get Fatture** come `numero_fattura`, `data_fattura`, `codice_cliente`, `codice_agente`, `note_testata`, `codice_prodotto`, `quantita`, `prezzo_unitario`, `sconto`, `totale_riga`, `aliquota_iva`, `codice_pagamento`, **`numero_ordine`**.

**Non c'è il numero di _riga_ d'ordine.** Il §11 ha fissato la disponibilità del biglietto sul _numero di riga d'ordine_ perché Elisa aveva escluso per data e per prodotto — quest'ultima proprio perché un tutor può mettere lo stesso codice due volte nello stesso ordine. Il solo numero d'ordine non distingue quelle righe.

Il dato esiste alla fonte (la chiamata per singolo documento restituisce le righe): è quindi una **lacuna di mappatura, non un limite di Mexal**. **Sollevarlo alla call del 27 agosto.** Fino ad allora il rilascio dei biglietti non è implementabile come specificato (#75).

Altri fatti ora noti dalla mappatura: tre chiamate mai registrate — **Condizioni pagamento** (p.122, giornaliera), **destinazioni / Indirizzi-spedizione** (p.180–188, _"da verificare"_), **ordini** (p.146); `totale_riga` **non è restituito** e va calcolato come (qta × prezzo) − sconto; `Get Scoperto` porta `stato_pagamento` (`P` = pagato, vuoto = non pagato) ed è la fonte migliore per lo stato di pagamento; gli agenti si filtrano dal prefisso codice **610**; ordini **serie 1 in produzione, serie 10 per i test** — una corsia di test dentro l'azienda di produzione, non l'azienda di test richiesta.

### 12.5 Macchine a stati — il registro era corretto; restano due lacune

`Flows & Objects.drawio` è stato decodificato integralmente. **Le macchine a stati estratte nel registro dei requisiti corrispondono al diagramma corrente** — sei stati asset incluso `Annullato`, gli stati tranche, la rinomina `preventivo scaduto → In attesa di accettazione` segnalata come etichetta ritirata, e `CHIUSO/ACQUISITO` documentato come **collisione di nome** deliberata tra Ordine e Tranche. Nessuna ri-estrazione necessaria.

Due lacune reali:

- 🔴 **`order.states` riporta ancora `[CREATO, CHIUSO/ACQUISITO]`** — i valori del diagramma, non `Ordinato → Fatturato → Incassato` del §11.2. **Nessuno ha detto se `Incassato` sia `CHIUSO/ACQUISITO` rinominato o una milestone diversa**, e la regola delle tranche dipende ancora dal vecchio nome. Ora marcato `status: conflict` nel registro, owner Elena Spini. **Da chiudere prima di configurare Ordine o Tranche** (#69, #50). **⚠ Aggiornato il 20/08 — il diagramma si è mosso, la domanda non si è chiusa.** `Flows & Objects.drawio` ora **disegna** `Ordinato · Fatturato · Incasato` (con una sola `s`, così come tracciato) nella pagina LEAD-OPTY come nuovo blocco `ORDINE` e di nuovo nella pagina Ordini, con la regola _"Status Order == Incassato >> Aggiornamento dell'Opty in **Chiusa Vinta**"_ — confermando che l'Opportunity si chiude sull'incasso e non sulla firma. **Ma non ha eliminato i valori precedenti**: `Order Status SF == CHIUSO/ACQUISITO` e `== CREATO` restano nella pagina Ordini e la regola tranche manda tuttora la prima tranche in `CHIUSO/ACQUISITO`. La fonte porta ora **entrambi i vocabolari insieme**, il che toglie l'attenuante che il disegno fosse semplicemente anteriore alla decisione — e continua a non dire se le due siano la stessa milestone. Sono disegnati solo tre stati; **nessun `Perso`** (#85). Il registro è stato deliberatamente lasciato invariato: la modifica non è verbalizzata.
- ✅ **`opportunity_types` non aveva `Plus + Attivazione o Rinnovo`** — aggiunto.

⚠ **Nomenclatura:** lo stato di annullamento dell'asset è **`Annullato`** sia nel diagramma sia nel registro. Il `PIENISSIMO - Project Status.docx` di Elena e il documento di giugno del cliente lo chiamano _"rinuncia al servizio"_. **Costruire `Annullato`**; è la prosa a essere l'eccezione.

📌 Il registro riportava entrambi i diagrammi come modificati il **31 luglio**; Drive dice **6 agosto** (DGM-2) e **4 agosto** (DGM-1). Date di provenienza corrette nel registro, in `README.md`, in `REQUIREMENTS.md` e in questo documento. Il contenuto estratto è stato verificato sulle versioni correnti e non è cambiato.

### 12.6 Il calendario di ripresa è fissato

**19 ago** funnel marketing, entrambi ora con focus biglietti · **20 ago** flusso asset, voluto da Elisa perché _"ci sono delle cose di cui non abbiamo mai parlato"_ · **25 ago** Anticipay con Andrea Parmeggiani · **27 ago** webhook WooCommerce e scambio credenziali.

⚠ **Due dei quattro sono scoperta di ambito, non sviluppo.** Entrambi i follow-up interni ROMI (10 e 17 agosto) sono stati cancellati il 7 agosto: non c'è alcun checkpoint prima del 19.

### 12.7 Persone — l'organigramma di aprile chiude quattro lacune e ne apre una

`Organigrammi Pienissimo (EV - SW) (APRILE 26).pdf`: **Matteo = Matteo Distaso, Responsabile Marketing** — detentore del blocco #14, cognome finora ignoto · **Sabatino Rinaldi = Growth Manager** · **Fabrizio Paganelli = Responsabile Amministrazione**, con Elisa Migliano in Accounting sotto di lui · **Rebecca Marmo = Content Creator**, non decisore benché due design siano in attesa della sua call.

Novità: **G. Lanzetti è CEO di entrambe, Pienissimo Srl e Pienissimo Software Srl**, con Daniela Morgese General Executive di entrambe — e non compare in alcun verbale. ⚠ **Andrea Parmeggiani lavora per Pienissimo Software Srl**, l'entità al centro della contestazione di perimetro, pur essendo il contatto tecnico designato per un'integrazione di Fase 1.

### 12.8 Altri punti emersi

- **#88 NUOVO** — il **template di import Zoho è un deliverable ROMI** senza riga in tracker, ed è l'unica voce di migrazione in carico a ROMI. Blocca l'import del ~1 settembre.
- **#89 NUOVO** — `BigliettoPdfQueueable` va in errore a runtime: _"Callout not allowed from this future method"_ (mail sandbox, 17 luglio). È il meccanismo dietro "17 envelope inviati, 0 QR generati" della verifica org del 03/08. La classe è in org ma non in `force-app/`.
- **#90 NUOVO** — se introdurre uno stato **Prospect**, aperto dall'11 giugno.
- **#49** — la specifica WooCommerce è stata letta integralmente. Si chiude con **cinque** punti da concordare; i tracker ne seguivano due. Ora registrati anche: il **nome del parametro URL** e il **formato dell'ID**. I coupon sono **esclusi dalla prima fase**, il che risolve la questione della fonte prezzi a favore del listino WooCommerce.

### 12.9 ⚠ Igiene del dato

Tre artefatti di progetto usano **dati di clienti reali** come esempi: il diagramma di design (`SO_Ordine Nr. SO-72216 … DUOMO 2.0 SRL`), il workbook di mappatura Mexal (un'anagrafica cliente completa con P.IVA, indirizzo, telefono, email e PEC) e il contenuto di `01 Documenti forniti dal cliente/Documenti inviati ai clienti/`. Nessuno di quei valori può entrare in `notes/`, in questi recap o in `site/`.

---

## 13. Aggiornamento 24/08/2026 — il file `Prodotti e Bundle`, finalmente letto

**Fonte:** `Prodotti e Bundle.xlsx`, Fabrizio Paganelli → Elena Spini, 07/08/2026 12:17 CEST, inoltrato il 18/08/2026, **aperto il 24/08/2026**. Una copia è ora nella radice del repository, accanto ad `anar_PIE_ricla.xlsx`. Decodifica: [notes/The Prodotti e Bundle workbook.md](../notes/The%20Prodotti%20e%20Bundle%20workbook.md). ⚠ **Contiene prezzi di listino reali — solo repository privato. Mai in `notes/`, in questi recap o in `site/`.**

Nessuna riunione ha prodotto questa sezione. È un documento del cliente che ha risposto a quattro domande ed è rimasto non letto per diciassette giorni.

### 13.1 I prezzi sono arrivati — #87 risolta, #42 no

`Lista Prodotti` contiene **29 articoli su 9 eventi, con `Prezzo Listino` valorizzato su ogni riga** — l'export dell'anagrafica del cliente. Questo chiude la **#87**.

**Non** chiude la **#42**: in UAT ci sono ancora i numeri `[PLACEHOLDER …]`. L'input è arrivato, il caricamento no, e finché non avviene ogni output che contiene prezzi resta interno.

⚠ **La copertura è parziale e questo pesa sulla demo.** **Non esiste alcun prezzo di bundle**: `Esempio di Bundle` mostra solo la composizione e `PACK-93` non ha prezzo. Un bundle non si può quindi ancora mostrare a un numero che Pienissimo riconosca, e la **#13 resta scoperta**.

### 13.2 🔴 L'elenco eventi è di undici eventi, e la picklist costruita è sbagliata

`Lista Eventi` è di **11 eventi in 4 tipologie**, contro i 7 del seed che il registro porta dal 23/07. Include anche una colonna `tipologia evento` che nessuno aveva chiesto e per cui non esiste alcun campo: `a pagamento` (7), `a pagamento/gratuito` (Food Marketing Festival — fruibile in entrambi i modi), `gratuito` (Sold Out, Tour), `annullato` (**Golden Numbers**), `in fase di ridefinizione` (**Pienissimo Intensive**).

**Golden Numbers e Pienissimo Intensive non compaiono da nessun'altra parte in tutto il registro del progetto.** Nessuno dei due ha articoli, coerentemente con il proprio stato. Se debbano entrare nella picklist non è deciso.

🔴 **"Happy Team non vende nulla" è una lettura errata, e ha lasciato un buco nel build.** La trascrizione del 23/07 dice _"c'è Happy Team, ma durante l'Happy Team non vendiamo niente"_ — **non vendiamo _durante_ l'Happy Team**. È stato registrato come "Happy Team non ha nulla da vendere". L'anagrafica dice il contrario: `CS-00154 HAPPY TEAM` ha un prezzo, ha il gemello omaggio ed è **componente del bundle Academy in quantità 2**.

`Product2.Evento__c` è una picklist **ristretta** e **non ha il valore `Happy Team`**. Un articolo Happy Team non è quindi classificabile e l'asset che genera resta senza evento. Altri due valori costruiti non corrispondono ai nomi del cliente — `Camerieri` (troncato da _Camerieri Venditori_) e `Odb Live` — più un `ND` inventato senza corrispondenza nell'elenco del cliente. I valori dovevano essere ricreati puliti dagli elenchi di Fabrizio, quindi vale la sua grafia.

⚠ **La matrice di dipendenza `Anno_Solare__c` → `Evento__c` non ha alcuna fonte lato cliente.** È già costruita con una mappatura precisa — FMF su 2026+2028, Mastery su 2026+2027, Pienissimo Live solo 2026. **Nel file non esiste alcuna colonna anno**; l'unico anno presente è il `2026` letterale dentro i sei nomi degli articoli Tour. La metà "master" del meccanismo che la #46 specifica è un'invenzione ROMI. Chiedere a Fabrizio quali eventi si tengono in quali anni solari.

### 13.3 Vocabolario delle tipologie chiarito — `Silver` e `Dinamond` cadono entrambi

Le tipologie reali dell'anagrafica sono **`EXECUTIVE`, `GOLD`, `DIAMOND`**. Il Food Marketing Festival le ha tutte e tre; Camerieri Venditori ha solo `EXECUTIVE`; gli altri sette eventi a catalogo nessuna.

Entrambi i valori contesi sono quindi sbagliati. **`Dinamond` è `Diamond` scritto male**: la modifica non verbalizzata al diagramma del 20/08 era un refuso, non una nuova tipologia. **`Silver` non esiste da nessuna parte nell'anagrafica**, e la frase verbalizzata il 06/08 _"camerieri venditori Silver ha un codice diverso da camerieri venditori gold"_ nomina due tipologie per un evento che non ne ha nessuna delle due. L'esempio era illustrativo ed è stato preso alla lettera.

⚠ **La tipologia non è un attributo uniforme.** Sette eventi a catalogo su nove non ne hanno, e uno solo ne ha più di una. Una picklist ristretta di tre valori su ogni prodotto resterebbe quasi sempre vuota e inviterebbe un amministratore a inventarne una.

**La #76 resta aperta, perché il campo non esiste.** `Lista Prodotti` ha quattro colonne — `LIVELLO_6`, `_ARCOD`, `Articolo`, `Prezzo Listino`. Nessuna tipologia biglietto, nessun flag evento. La tipologia si legge ancora solo interpretando il nome dell'articolo, esattamente la pratica che la #76 e la #47 vogliono eliminare.

**Di nuovo il build è avanti rispetto al registro:** `Product2.Genera_Biglietto__c` e `Solo_Bundle__c` esistono già in `force-app`, senza nulla a monte che li popoli.

### 13.4 Un bundle ha due livelli, e la junction è piatta

`Esempio di Bundle` è il primo bundle completo che il cliente abbia mai mostrato:

```
PACK-93   ACADEMY 2026 - UN ANNO CON PIENISSIMO (NUOVI)
  BLO-0299  BLOCCO I    → 2 articoli, qtà 1 ciascuno
  BLO-0300  BLOCCO II   → 2 articoli, qtà 2 ciascuno
  BLO-0301  BLOCCO III  → 1 articolo, qtà 2
  BLO-0302  BLOCCO IV   → 1 articolo, qtà 2
  BLO-0303  BLOCCO V    → 1 articolo, qtà 2
```

Le cinque righe `BLO-` sono **evidenziate in verde nel file originale**: il cliente le ha formattate deliberatamente come livello di raggruppamento. È la prima conferma da un documento indipendente della decodifica di `anar_PIE_ricla.xlsx` del 23/07 (`_ARTIP` **A** = prodotto, **Z** = `BLO-`, **C** = `PACK-`).

⚠ **Il 23/07 ROMI ha deciso di non migrare l'apparato C/Z/BLO/PACK.** Il deliverable del cliente del 07/08 descrive il proprio modello di bundle **con quello stesso apparato**, due settimane dopo.

**Il livello intermedio è la tranche — lo dicono le intestazioni stesse del foglio, _"i componenti delle tranche"_.** Questo dà alla **#50** un problema che il registro oggi non vede: quel raggruppamento esiste **a catalogo, prima di qualsiasi ordine**, con un proprio codice articolo, mentre la #50 deriva la tranche dalle **scadenze di riga dopo la vendita**. Due cose, un solo nome. **Decidere quale prima di costruire `Tranche__c`**: determina se l'oggetto nasce all'import dai codici `BLO-` o al momento dell'ordine dalle scadenze.

**`BundleComponent__c` è una junction piatta** (bundle → articolo, con uno `Spread_Price__c` per bundle). Oggi non può esprimere affatto `PACK-93 → BLO-0300 → CS-00003`. O il blocco si riduce a un campo sulla junction, o diventa un record. Non deciso.

**La quantità è per blocco, non per bundle.** Questo singolo bundle produce **dodici biglietti su sette articoli**. Qualsiasi regola di generazione asset che assuma un asset per riga componente è sbagliata (#53).

### 13.5 🆕 #93 — il cliente vuole che i componenti del bundle portino il loro prezzo

Il foglio disegna `PACK-93` **due volte**, e le due intestazioni sono l'intera richiesta: `BUNDLE COME SONO ADESSO` _(i componenti delle tranche sono articoli omaggio)_ contro `BUNDLE COME LO VORREMMO` _(… articoli non omaggio)_. Stesso bundle, stessi cinque blocchi, stesse quantità — cambiano solo i codici dei componenti, ogni `OMAGGIO` sostituito dal gemello a prezzo.

**Uno non cambia:** `CS-00002 SOLD OUT OMAGGIO` resta omaggio in entrambe le versioni, coerentemente con Sold Out che è un `Evento gratuito` senza alcun articolo a prezzo. La regola non è quindi "niente è gratuito", ma "un componente che _ha_ un prezzo deve portarlo".

**Nessuna motivazione dichiarata.** La mail non ha corpo e il file non ha commenti. La lettura in chiave di attribuzione del ricavo è plausibile ma è **un'inferenza ROMI: non va restituita a Pienissimo come se fosse la loro motivazione.**

⚠ **Potrebbe essere già costruito. Ma non darlo per scontato.** `BundleComponent__c.Spread_Price__c`, `Bundle_Selling_Price__c`, `Spread_Total__c` e `Spread_Variance__c` esistono esattamente per questo. **Ma non sono lo stesso meccanismo:** il cliente chiede di cambiare _quale codice articolo_ sta nel bundle; ROMI mantiene il codice e attacca uno spread alla junction. Stesso risultato a ricavo, **dati diversi** — e quale codice arrivi a Mexal, e da quale si generi l'asset, è un'altra domanda.

Restano aperti anche: il totale di listino dei componenti non è il prezzo del bundle (che non è stato fornito) e la sostituzione usa gli articoli **base**, mai gli `AGGIUNTIVO`, anche dove un blocco prende quantità 2 — quindi a cosa serva `AGGIUNTIVO` resta inspiegato.

### 13.6 ⚠ `_ARCOD` è una stringa opaca — una regola per l'import di settembre

In un solo foglio da 29 righe coesistono tre formati di codice: `CS` + 6 cifre (`CS000114`, 9 casi), `CS-` + 5 cifre (`CS-00001`, 18), `CS-` + 4 cifre (`CS-0118`, 2). Non c'è alcuna regola dietro l'attribuzione.

**Due coppie differiscono solo per un separatore o per uno zero iniziale:**

- `CS-00061` e `CS-0061` — **eventi diversi, prezzi diversi**, a uno zero iniziale di distanza.
- `CS000058` e `CS-00058` — i gemelli a prezzo e omaggio dello stesso prodotto, a un separatore di distanza. Fonderli distrugge esattamente la distinzione su cui verte la **#93**.

`Product2.Code__c` è `unique`, `externalId` **e `caseSensitive=false`**: un import che normalizza non fallisce in modo pulito. O **sovrascrive** silenziosamente un prodotto, o solleva un errore opaco di valore duplicato **in fase di caricamento** — intorno all'import del ~1° settembre, lontano dalla trasformazione che l'ha causato.

**La regola: confrontare `_ARCOD` byte per byte. Nessun trim, padding, rimozione del separatore o normalizzazione del case, in nessuna mappatura di import, regola di match, deduplica o riconciliazione Mexal.** Se serve una forma leggibile, va tenuta in un campo separato e non usata mai come chiave. Questo vincola il **template di import (#88)** e il **workbook del data model (#24)**, entrambi ancora in scrittura ed entrambi correggibili ora a costo nullo.

### 13.7 Il Tour è sei articoli, uno per città

Padova, Brescia, Milano, Pescara, Roma, Catania — sei codici, tutti gratuiti, ciascuno chiamato `TOUR PIENISSIMO 2026 <CITTA>`. Un evento, sei istanze vendibili, con **anno e città leggibili solo dalla stringa del nome**. Impatta la creazione automatica della Campaign (#77) — sei prodotti per un evento — e il fatto che `Evento__c` porti un unico valore `Tour`.

### 13.8 Ancora dovuto

La sessione del 22/07 abbinava al file un'azione su Aurel Mrruku: **partecipare a una riunione di approfondimento sull'anagrafica prodotti dopo aver ricevuto il file**. Il file è arrivato il 07/08. **La riunione non si è tenuta.** #46, #48, #76 e #93 vogliono tutte la stessa sede: la **review Mexal con il cliente del 26/08**, dove Fabrizio Paganelli è invitato e che è la prima sessione client-facing da quando il file è arrivato.

## 14. Aggiornamento 24/08/2026 — creazione tranche decisa da Aurel Mrruku

È una decisione architetturale diretta di Aurel Mrruku, non una frase
ricostruita da una riunione.

- La tranche operativa di pagamento viene creata **nel Preventivo, dopo la
  selezione dei prodotti**.
- Un'azione guidata richiede quali righe di Preventivo appartengono alla tranche
  e la data prevista di pagamento. Ogni riga selezionata conserva riferimento e
  data della tranche; una riga appartiene a una sola tranche.
- Quando il Preventivo accettato genera l'Ordine, entrambi i valori si propagano
  alle corrispondenti righe d'Ordine. L'Ordine eredita il piano; non ricrea le
  tranche limitandosi a raggruppare date uguali.
- Mexal aggiorna il pagamento per riga d'Ordine/fattura. Salesforce aggrega gli
  stati e la tranche raggiunge lo stato finale di pagamento soltanto quando
  **tutte le righe incluse sono integralmente pagate**. Il pagamento parziale
  non chiude nulla; Mexal non crea né scrive mai la tranche.
- Il livello intermedio `BLO-` del catalogo è un blocco bundle distinto. Non
  crea `Tranche__c` durante l'import. Questo chiude l'ambiguità del §13.4.
- Il valore API dello stato finale resta **aperto**. Concettualmente è
  `Pagata`/`Incassata`; non va assunto il valore legacy
  `CHIUSO/ACQUISITO` finché non viene chiusa la #69.

`Tranche__c`, l'azione e i campi lato Preventivo, la propagazione alle righe
d'Ordine e l'automazione di roll-up sono ancora tutti da costruire.

## 15. Aggiornamento 24/08/2026 — Asset standard scelto per i biglietti

La decisione sull'oggetto biglietto della #41 è chiusa: il target è l'oggetto
standard Salesforce **Asset**, con un record Asset per ogni biglietto.
L'istruzione diretta non indica chi ha preso la decisione, quindi questo recap
non attribuisce la scelta a una persona.

La decisione non descrive la build UAT attuale. In UAT è ancora presente
l'oggetto custom `Biglietto__c`, con campi, relazioni, logica di generazione
dall'Ordine e sei classi Apex attive per il comportamento DocuSign/PDF. Questi
elementi devono essere mappati su Asset e poi migrati, riscritti o dismessi.
L'effort non è stimato e non esiste ancora un'implementazione sostitutiva su
Asset standard.

La #41 è risolta come decisione di design; la divergenza di implementazione
resta un rischio di delivery aperto.

## 16. Aggiornamento 24/08/2026 — quattro riunioni recuperate in un solo sweep notturno

Il `requirements-check` notturno ha integrato **quattro sessioni non tracciate**.
Due di esse — 19 e 20 agosto — erano state segnalate come mancanti da tre sweep
consecutivi e ora sono interamente verbalizzate. Fonti: voci di canvas aggiunte
tra il 21 e il 24 agosto e la minuta di Elena Spini inoltrata il 24 agosto.

| Data  | Sessione                            | Natura                                                           | Peso                                                         |
| ----- | ----------------------------------- | ---------------------------------------------------------------- | ------------------------------------------------------------ |
| 19/08 | Flussi MKT Biglietti                | Cliente + marketing ROMI                                         | Appunti Gemini + trascrizione                                |
| 20/08 | Flusso Asset/Biglietti              | Cliente, voluta da Elisa Migliano                                | **Minuta di Elena Spini, inviata al cliente la sera stessa** |
| 24/08 | Interna per update flusso Lead/Opty | Interna ROMI (Elena + Aurel)                                     | Appunti Gemini + trascrizione                                |
| 24/08 | Follow-up Interno                   | Interna ROMI (Elena, Aurel, Andrea Di Cicco, Fabrizio Mastracci) | Appunti Gemini + trascrizione                                |

⚠ **Aurel Mrruku non era in nessuna delle due sessioni con il cliente.** Le
decisioni tecniche del 20/08 sono state prese senza il referente tecnico ROMI, e
la minuta gli è arrivata quattro giorni dopo.

### 16.1 🔴 L'edizione dell'evento non è un attributo del prodotto

Fabrizio Paganelli, verbalizzato al cliente il 20/08:

- **I codici articolo Mexal sono trasversali agli anni** — non esiste un codice
  per edizione.
- La classificazione è **Evento → Tipo Biglietto → Edizione**, e l'**edizione è
  determinata dalla data dell'ordine, non dal prodotto**.
- **Mexal supporta al massimo tre classificazioni di articolo**, insufficienti
  per evento + tipo biglietto + varianti.

La picklist `Product2.Anno_Solare__c` costruita e la sua matrice di dipendenza su
`Evento__c` presuppongono che l'anno stia sul prodotto. **La domanda non è più
quali valori servano alla picklist, ma se il campo debba esistere.** Il rilievo
del §13 — che la matrice fosse un'invenzione ROMI — ha ora la sua risposta: non
esiste una fonte cliente perché non esiste il concetto lato cliente. Blocca la
#46; serve la decisione di Aurel Mrruku.

Ad aggravarlo: l'esempio di Elisa Migliano del 19/08 era l'**anno accademico
2026-2027**, e Rebecca Marmo ha descritto la gerarchia Zoho su **quattro**
livelli (Evento → Edizione Evento → Evento Biglietto → Evento Biglietto Prodotto)
contro i due del build.

### 16.2 🆕 Ciò che porta l'edizione: un modello di campagne a tre livelli

Concordato con il cliente il 20/08, configurato internamente il 24/08:

**Campagna Padre** (contenitore di raggruppamento, fini statistici) → **Campagna
Figlio** (l'edizione annuale — date, luogo, check-in) → **Campaign Member** (i
partecipanti).

- Create **manualmente, una volta l'anno, ~10 all'anno**, per clonazione.
  Fabrizio Paganelli ha confermato che il volume è gestibile a mano, quindi **non
  è dovuto alcuno strumento di generazione**.
- **Due Record Type** su Campagna, padre e figlio.
- **Un lookup sul Prodotto con il codice della campagna padre**, compilato **a
  mano dopo la creazione della campagna**.
- **Automatismo che impone una sola campagna figlia attiva per padre**, così che
  l'asset possa risolvere "l'edizione corrente".
- **L'iscrizione a campagna nasce solo al momento dell'iscrizione** — l'acquisto
  non rende l'acquirente un membro.

**Interamente da costruire.** Supera il modello piatto del §11 e riscrive la
portata delle #77 e #84. ⚠ L'intero meccanismo di risoluzione dell'edizione
dipende da un lookup che un amministratore deve ricordarsi di compilare, dieci
volte l'anno, senza alcun controllo verbalizzato che intercetti un campo vuoto.

### 16.3 ✅ Deciso

- **#76 — la tipologia biglietto è un campo Salesforce mantenuto manualmente**,
  di titolarità dell'**amministrazione (Fabrizio Paganelli + Elisa Migliano)**
  con reminder periodici di verifica; l'**aggiornamento massivo una tantum
  all'avvio è di ROMI**. Non può arrivare da Mexal — vedi il limite delle tre
  classificazioni al §16.1. Questo ribalta l'indicazione corrente di chiedere una
  _colonna_ tipologia: chiedere invece la **lista dei valori** concordata.
- **#50 — la tranche si crea e si gestisce manualmente sul Preventivo**, prima
  dell'ordine; **prodotti e tranche sono modificabili solo in `Bozza`**.
- **#75 — la disponibilità del biglietto segue la tranche in ordine
  cronologico**: una rata precedente non pagata blocca gli eventi successivi,
  quindi la disponibilità è funzione dell'intera storia dei pagamenti
  dell'ordine.
- **#73 — il fornitore per la verifica P.IVA è `Anticipay`**, chiamato al
  **primo ordine di un Account**; l'unhappy path è una mail all'amministrazione.
- **#82 — risolta.** La revisione dedicata al flusso asset è la sessione del
  20/08.
- **#59 — il ciclo di vita del preventivo è specificato integralmente**, e i
  **valori delle picklist ora esistono** (nel diagramma, non nel registro):
  `Motivazione da Ricontattare` e `Motivazione da Ricontattare - Preventivo
Inviato`.
- **#58 — esiste per la prima volta una mappatura Mexal a livello di campo**
  (`Integrazioni pienissimo.xlsx`, Andrea Di Cicco, 24/08): entità, metodi,
  cadenza, payload cliente campo per campo. Pattern di sandbox fissato —
  **codice 501 per i nuovi clienti, serie 10 per i nuovi ordini**.

### 16.4 🔴 Due contraddizioni che bloccano il build

1. **#59 — "Da ricontattare".** La minuta del 20/08 ha detto **al cliente** che
   non genera **alcun task automatico**, ma un banner informativo. La sessione
   interna del 24/08 specifica validation rule, trigger e notifiche di reminder
   sullo stesso stato. Banner e validation rule possono convivere, ma il
   "nessun task automatico" è un impegno preso col cliente che la sessione
   interna non ha mai richiamato. **Nessuna delle due è costruibile finché non si
   riconcilia.**
2. **#53 — generazione dell'asset.** La minuta del 19/08 lo dice in due modi
   nello stesso documento: i **Dettagli** dicono che l'asset si crea quando viene
   generato un **ordine** con prodotto di tipo evento (con la motivazione: evitare
   asset creati in fase di preventivo); la riga **Decisioni** generata
   automaticamente dice "ordine **o** preventivo". Preferire i Dettagli, ma farlo
   decidere.

Ancora senza decisione e ora più netta: **#74 — `Rinuncia`.** La minuta del 19/08
descrive la _rinuncia_ come tag di marketing e uscita dal funnel valida per
l'**intera partecipazione**, e non la elenca fra gli stati dell'asset; il
diagramma master continua a disegnarla come box di stato. Diagramma e minuta ora
si contraddicono.

### 16.5 Il file di design si è mosso una quarta volta — e questa modifica è verbalizzata

`Flows & Objects.drawio` ri-decodificato alla versione **24/08/2026 16:34:34Z**.
Per la prima volta la modifica è a valle di una riunione: cade nello stesso
pomeriggio dell'azione di Elena Spini di inviare i verbali e il link al flusso
aggiornato, e il contenuto nuovo riprende le decisioni di quella sessione — la
regola del lookup campagna, i due blocchi di specifica `RULES + FLOW` con i
valori delle picklist, una terza lista di motivazioni (`Motivazioni CHIUSA
PERSA`) e `Anticipay`.

⚠ Le ultime due **non sono databili** al 24/08: sono presenti ora e assenti dal
resoconto in prosa del 20/08, ma la prosa non è un record byte a byte.
Registrate come _presenti, non precedentemente censite_.

### 16.6 Non fatto, deliberatamente

**Nessun requisito è stato modificato.**
`requirements/pienissimo-requirements.yaml`, `REQUIREMENTS.md` e
`REQUISITI.it.md` non sono stati toccati. Diverse di queste decisioni toccano il
testo dei requisiti firmati — le #46 e #76 in modo diretto — ma uno sweep
notturno non è lo strumento adatto per riscrivere un documento contrattuale.
**Segnalato ad Aurel Mrruku ed Elena Spini.**

⚠ `Integrazioni pienissimo.xlsx` **contiene dati reali di clienti** — ragione
sociale, indirizzo, partita IVA, email personale, telefono. Ne sono registrate
esistenza e copertura; **in questo repository non è finito alcun valore**. È il
terzo artefatto con questo problema, dopo il diagramma master e
`anar_PIE_ricla.xlsx`.

## 17. Aggiornamento 25/08/2026 — verifica sull'org UAT Pienissimo

Una **verifica in sola lettura sull'org UAT Pienissimo** (`a.mrruku@pienissimo.uat`),
confrontata con `force-app/` sul ramo `DevMain`. Sostituisce la verifica del
03/08/2026, che era disallineata in entrambe le direzioni.

⚠ **Questa sezione registra solo lo stato del build.** Nessun requisito si è
mosso, nessuna decisione di design si è mossa e nulla qui riapre un punto già
chiuso. Dove contraddice una sezione precedente su **ciò che esiste**, vince il
§17; dove una sezione precedente registra **ciò che è stato concordato**, quella
sezione resta valida. Tabella completa degli scostamenti: il blocco di verifica
org in `open-items.it.md`.

### 17.1 ✅ La tranche è costruita — il record la dava inesistente

`Tranche__c` è attivo, con stato, data di scadenza, importo previsto, sequenza e
lookup al Preventivo, insieme a `QuoteLineItem.Tranche__c`. Sei record, tutti
aperti. Il percorso di creazione manuale concordato al §14 — quick action, LWC e
controller — **esiste e funziona**.

⚠ Due precisazioni, entrambe sostanziali:

- L'interfaccia di creazione (`quoteCreateTranche` e il suo controller) è **solo
  in org**: non è in controllo di versione e non ha test.
- **La propagazione alle righe d'Ordine e l'aggregazione dei pagamenti non sono
  costruite.**

Quindi la #50 passa da "non iniziata" a **parzialmente costruita**, e ciò che
resta è più circoscritto e più chiaro di quanto il tracker riportasse.

### 17.2 🔴 Nell'org non esiste un solo Flow

**Tutta l'automazione dichiarativa progettata da giugno in poi è assente.**
L'unica automazione presente nell'org sono tre trigger Apex —
`BigliettoTrigger`, `BundleComponentTrigger`, `OrderBigliettoTrigger`.

Non c'è nulla dietro: la generazione dell'asset (#53), gli alert e i solleciti
sul preventivo (#59), il funnel partecipanti (#78), i membri di campagna (§16.2 —
`Campaign` non ha alcun campo custom, né record type, né regole di validazione),
né la validazione Lead/Opty specificata il 24/08.

I flussi dei §3 e §11 sono quindi **progetti senza implementazione**, non build
parziali.

### 17.3 🔴 Tutte le macchine a stati sono ancora quelle standard

Ordine, Preventivo, Lead e Opportunità portano le **picklist predefinite di
Salesforce**. Non è configurato un solo valore concordato. Il vocabolario degli
ordini deciso il 06/08 (#69) e il ciclo di vita del preventivo specificato il
24/08 (#59) — valori di picklist inclusi — esistono solo sulla carta.

### 17.4 🔴 Il repository è insieme avanti e indietro rispetto all'org

Entrambe le direzioni contemporaneamente: per questo un'affermazione su "cosa è
costruito" deve dire da quale lato è stata letta.

- **`OrderItem.Tranche__c` è committato in `force-app/` e assente dall'org.** La
  propagazione tranche → ordine non può funzionare, mentre il repository risulta
  completo.
- **Sette componenti `Biglietto` e l'intero stack di creazione tranche esistono
  solo nell'org** e non sono in controllo di versione: una scratch org o un
  refresh li perde.

### 17.5 🔴 Trentasette biglietti sono fermi in uno stato eliminato il 6 agosto

Nessuno ha mai raggiunto `Disponibile`; trenta attendono un passaggio di firma
che il design ha rimosso. Il ciclo di vita del biglietto **non è mai stato
percorso da capo a fondo**.

Nel frattempo l'oggetto di destinazione deciso — l'**Asset** standard — non ha
**alcun campo custom**: l'oggetto target della #41 è vuoto e la mappatura non è
stimata. Questo rende la #74 più netta, non la chiude.

### 17.6 🔴 Oggi non è possibile alcun deploy

La copertura Apex è allo **0%** contro la soglia di piattaforma del 75% — 24
classi e trigger, 1028 righe non coperte, zero coperte, misurate il 25/08/2026.
Le #64 e #66 bloccano ogni altra voce di questo elenco. La suite di test è
trattata come **un unico task, richiesto separatamente prima del deploy in
produzione**, e non va avviata come effetto collaterale di altro lavoro.

### 17.7 L'apparato di classificazione non è solo controverso: è vuoto

Misurato sui 280 prodotti presenti nell'org:

| Campo                                             | Valorizzato                                          |
| ------------------------------------------------- | ---------------------------------------------------- |
| `Genera_Biglietto__c`                             | vero su **4 di 280**                                 |
| `Solo_Bundle__c`                                  | vero su **0 di 280**, e nessuna automazione lo legge |
| `Anno_Solare__c` · `Evento__c` · `Bundle_Type__c` | **1 di 280**                                         |
| `WooCommerce_Product_Id__c`                       | **0 record**                                         |

Quindi la domanda su `Anno_Solare__c` sollevata al §16.1 — se il campo debba
esistere — costa quasi nulla in entrambe le direzioni: non c'è alcun dato
valorizzato da migrare altrove.

### 17.8 Non fatto, deliberatamente

**Nessun requisito è stato modificato.** Una verifica sull'org registra ciò che è
costruito; non riscrive un documento contrattuale. Le decisioni ancora dovute dal
§16 — #46 (`Anno_Solare__c`), #53 (generazione asset enunciata in due modi) e #59
("Da ricontattare") — **non sono toccate da questa verifica e restano dovute**.

---

## 18. Aggiornamento 25/08/2026 — la call tecnica Anticipay

Fonte:
[2026-08-25 Integrazione Anticipay](../notes/meetings/2026-08-25%20Integrazione%20Anticipay.md).
Sessione con il cliente, ore 10:00 CEST. Per ROMI Elena Spini, Aurel Mrruku,
Andrea Di Cicco; per Pienissimo Andrea Parmeggiani (Pienissimo Software),
Fabrizio Paganelli ed Elisa Migliano. Esistono appunti Gemini, trascrizione e
registrazione. È la call che il #73 attendeva dal 6 agosto.

### 18.1 🔴 Salesforce non chiamerà Anticipay

**È cambiata la controparte.** Salesforce chiamerà un'API **realizzata e ospitata
da Pienissimo Software Srl**, che si mette davanti ad Anticipay, memorizza i dati
e restituisce un payload standardizzato. Nuovo punto **#94**.

Due motivazioni, entrambe accolte in riunione:

- **Costi** — argomento di Andrea Parmeggiani. Anticipay fattura a chiamata e
  Pienissimo ha già gran parte del dato, quindi il middleware evita di pagare due
  volte la stessa partita IVA.
- **Isolamento** — aggiunta di Aurel Mrruku. Se Anticipay cambia i propri
  endpoint, si muove solo il middleware.

### 18.2 Il contratto, per quanto concordato

| Elemento             | Concordato                                                                            |
| -------------------- | ------------------------------------------------------------------------------------- |
| Chiamante → chiamato | Salesforce → **middleware Pienissimo**, non Anticipay                                 |
| Innesco              | il **primo Ordine inserito per un Account** — confermato, invariato                   |
| Autenticazione       | un **token nell'header della richiesta HTTP**                                         |
| Errori               | `404` P.IVA non trovata · `500` generico — **codice e messaggio entrambi restituiti** |
| Conservazione errori | **salvati su Salesforce per tre mesi**, usati per generare notifiche interne          |
| Discrepanze          | il valore restituito **sovrascrive** Salesforce                                       |
| Payload              | **ridotto** ai soli campi necessari — vedi §18.3                                      |

### 18.3 Quali campi è ora un punto aperto a sé

Il payload viene ridotto di proposito, e **nessuno ha detto cosa tenere**. Nuovo
punto **#95**, in carico a Fabrizio Paganelli ed Elisa Migliano. Candidati
emersi e nessuno deciso: ragione sociale, rappresentante fiscale, legale
rappresentante, lo **scoring di affidabilità Anticipay** e la **gestione della
fattura elettronica via PEC**. Fabrizio Paganelli lo ha impostato come occasione
per rivedere anche i campi dell'anagrafica Mexal.

⚠ Due di questi non sono dati anagrafici. Uno scoring di affidabilità è un
giudizio commerciale sul cliente; la PEC è configurazione di fatturazione. La
conservazione a tre mesi concordata per i **codici di errore** **non** è stata
dichiarata valida anche per i **dati** restituiti, e nessuno ha chiesto per
quanto tempo si conservano i dati aziendali.

### 18.4 Non è ancora costruibile nulla, e le date sono strette

Nessun endpoint, nessuno schema, nessun token, nessun ambiente di test. **Andrea
Parmeggiani deve l'esempio della struttura della chiamata entro venerdì 4
settembre** — impegno preso come «entro la fine della settimana prossima» — più
un esempio di tutti i campi restituiti da Anticipay. È fissata una call di
follow-up per **martedì 1 settembre, ore 10:00 CEST**, annullabile se il
materiale arriva prima.

Rispetto al **10 settembre** come fine dello sviluppo di Fase 1, restano circa
quattro giorni lavorativi fra l'arrivo della specifica e la chiusura dello
sviluppo.

### 18.5 ⚠ Un'azione è assegnata in modo errato nell'invito inviato al cliente

Il verbale Gemini assegna _«creare un ambiente di test dedicato»_ ad **Aurel
Mrruku**. Non è quanto concordato. Elena Spini gli ha sottoposto la lista su
Slack alle 15:03 CEST e lui ha corretto: l'ambiente di test di ROMI esiste già —
è UAT — e quello che serve è **il loro, su cui ROMI deve puntare**. Elena Spini
ha accettato la correzione.

**L'invito di calendario inviato al cliente alle 13:17 UTC riporta ancora la
formulazione non corretta e non è stato reinviato.**

### 18.6 🔴 Un'integrazione di Fase 1 dipende ora dall'entità contesa

Anticipay → SFDC è in **Fase 1** nel project plan di ROMI. Da questa sessione, la
Fase 1 non può andare in go-live se **Pienissimo Software Srl** — l'entità legale
distinta che ROMI sostiene non essere il cliente di questo progetto, e che sta al
centro della disputa sulla fase 2 — non realizza un servizio, non predispone un
ambiente di test e non ne garantisce l'esercizio.

Chi paga quel lavoro, e chi ne garantisce la continuità dopo il go-live, non è
stato sollevato. La decisione è stata presa nel merito tecnico e le due
motivazioni sono buone; il punto è che **un confine commerciale si è spostato
dentro una decisione tecnica**, e nessuno in riunione lo ha detto.

### 18.7 Il diagramma master ora si contraddice

`Flows & Objects.drawio` è stato modificato **durante la call**, alle 08:23 UTC.
La pagina **LEAD-OPTY** riporta ora _«chiamata API **al middleware Pienissimo**
per check P.IVA Account»_. La pagina **Ordini** riporta ancora _«chiamata API
**Anticipay**»_. La formulazione corretta e più recente è quella della pagina
LEAD-OPTY.

### 18.8 Arrivato sempre il 25/08, ma da Slack e non da una riunione

- 🟢 **La collection Postman** — `Mexal Dev.postman_collection.json`, inviata da
  Andrea Di Cicco alle 11:52 CEST, che chiude un'azione del 24/08. **Incompleta,
  e lo dice lui stesso.** (#58)
- 🟢 **Il collegamento fattura → riga d'ordine ha una risposta.** La singola
  fattura Mexal porta la lista dei suoi item, quindi lo stato di pagamento per
  riga è raggiungibile — _«quindi per le trance sappiamo come capire quando sono
  state pagate»_. È l'input di cui ha bisogno l'aggregazione delle tranche. È una
  lettura del dato, non una chiamata costruita, e **come si creano le tranche
  lato Mexal resta ignoto**. (#50, #58)
- 🟢 **È arrivato il copy della mail di reminder di Marco Montesi**, atteso dal
  20/08. È un promemoria di scadenza preventivo costruito su campi di unione. Le
  **tempistiche di scadenza preimpostate** che deve ancora restano aperte. (#59)

### 18.9 Non fatto, deliberatamente

**Nessun documento di requisiti è stato toccato.**
`pienissimo-requirements.yaml`, `REQUIREMENTS.md` e `REQUISITI.it.md` sono
invariati. Il §18.1 incide direttamente sul testo firmato dell'integrazione — la
controparte di un'integrazione di Fase 1 non è un dettaglio — ma riscrivere un
documento contrattuale sulla base di uno sweep notturno è una decisione umana.
Segnalato, non fatto.

---

## 19. Aggiornamento 26/08/2026 — verifica sull'org UAT Pienissimo

Seconda **verifica in sola lettura dell'org UAT Pienissimo**
(`a.mrruku@pienissimo.uat`), a un giorno dal §17, confrontata con `force-app/`
su `DevMain` al commit `dc513c6`. Prevale sul §17 quanto allo stato del build.

⚠ **Questa sezione registra soltanto lo stato del build.** Nessun requisito si
sposta, nessuna decisione di design si sposta, e nulla qui riapre un punto già
chiuso. Dove contraddice una sezione precedente su ciò che **esiste**, vince il
§19; dove una sezione precedente registra ciò che è stato **concordato**, quella
sezione resta valida. Tabella completa: il blocco di verifica in org del
26/08/2026 in `open-items.md`.

### 19.1 ❌ Il §17.4 era errato, e la colpa è dello strumento

Il §17.4 riportava `OrderItem.Tranche__c` come _«presente in `force-app/` e
assente dall'org»_. **Il campo è in org.** È stato creato il 24/08 alle 15:18Z,
un minuto dopo il gemello lato Preventivo.

`sf sobject describe` — lo strumento usato nel §17 — **filtra l'elenco dei campi
in base alla field-level security dell'utente corrente**. Questo campo non è
concesso a nessun profilo né a nessun permission set di progetto: è quindi
invisibile a ogni utente, Amministratore di Sistema compreso, e `describe` lo
ha omesso esattamente come avrebbe omesso un campo mai creato. Tutti i confronti
sui campi del §17 sono stati rifatti con `FieldDefinition` (Tooling API), che
non è filtrato. **È cambiata solo questa constatazione.**

La conseguenza tratta dal §17.4 resta valida, per motivi diversi: **la
propagazione non può funzionare.** Nessun utente può leggere il campo, e nulla
in `force-app/` lo scrive — né le classi, né i trigger, né la LWC. Il permission
set `Tranche_Management` concede lettura e scrittura sul gemello
`QuoteLineItem` e omette del tutto il lato `OrderItem`.

### 19.2 🟢 La prima macchina a stati concordata è arrivata in org

`Quote.Status` contiene ora **`Bozza · Nuovo Preventivo · In Trattativa · In
Attesa Accettazione · Accettato · Rifiutato`**, con gli otto valori standard
inglesi disattivati. È il ciclo di vita specificato il 24/08 (#59),
`In Attesa Accettazione` compreso — la rinomina che quel punto indica come la
più rilevante.

Il §17.3 diceva che ogni macchina a stati era ancora quella standard. **Resta
vero per Ordine, Lead e Opportunità, e non è più vero per il Preventivo.**

🔴 Una precisazione: **i record sono rimasti sui vecchi valori.** Tre dei
quattro preventivi in UAT sono ancora su valori standard disattivati. Quattro
record di sviluppo non sono nulla — ma sono la prova generale della stessa
operazione sui **37 biglietti** fermi al punto #74, ed è andata nel modo
sbagliato.

### 19.3 🟢 Il recupero in source control è avvenuto in un giorno

Il §17.4 registrava lo stack di creazione tranche come presente solo in org. La
PR #12 (`dc513c6`, integrata il 26/08) ha portato in `force-app/`
`QuoteTrancheController`, la LWC `quoteCreateTranche`, `Quote.Crea_Tranche`, due
campi di `Tranche__c` e il permission set `Tranche_Management`. Il controller
committato è **identico byte per byte alla copia in org**.

**Un componente resta solo in org: il layout `Tranche__c-Tranche Layout`.** E lo
stack Biglietto non si muove dal 22/07 — anzi è **più ampio di tre componenti**
rispetto a quanto registrato, perché la pagina Visualforce `BigliettoPdf`, la
named credential `DocuSign` e il tab `BundleComponent__c` non erano nell'elenco.
Senza la pagina e la credential lo stack non funzionerebbe in un'org nuova
nemmeno recuperando le sei classi.

### 19.4 🔴 Il §17.2 sottostimava l'assenza

Non esiste ancora un solo Flow. La verifica è stata estesa, e anche il resto è
vuoto: **zero** `WorkflowRule`, `ApprovalProcess`, `EmailTemplate`,
`CustomNotificationType`, e **nessun Apex schedulato**. In tutta l'org esistono
due validation rule, entrambe su `BundleComponent__c`.

Non c'è quindi alcuna automazione dichiarativa, **nessun canale di notifica,
nessun template email e nessun temporizzatore**. Tre comportamenti già progettati
non hanno su cosa poggiare: il copy del reminder di Marco Montesi (#59,
consegnato il 25/08), le notifiche reminder specificate il 24/08, e
l'automatismo che porta a «non utilizzato» i biglietti non scansionati tre
giorni dopo l'evento.

### 19.5 🔴 Lo scaffolding di integrazione non è mai stato configurato

Constatazione nuova, assente dal §17. `Integration_Configuration__c` e
`Integration_Log__c` contengono **zero record**, l'org ha **una** sola named
credential (`DocuSign`) e nessun remote site setting.

Nessuna integrazione in uscita — Mexal (#58), WooCommerce (#49), IVA tramite il
middleware (#73, #94) — ha quindi un endpoint definito in org.
`API_Callout_Engine` è in repository, funzionante, e collegato a nulla. Il
motore non è l'integrazione; lo è la riga di configurazione.

DocuSign è l'eccezione e la prova: è l'unica integrazione con una credential ed
è dimostrabilmente in esercizio — `DocuSign_Envelope_Id__c` è valorizzato su
**19 biglietti su 37** — e non usa questo scaffolding. Gira sulle classi
presenti solo in org citate sopra.

### 19.6 🔴 La chiave di ordinamento delle tranche non è affidabile

`Tranche__c.Sequenza__c` è ciò che il rilascio del biglietto (#75) legge per
dire «tutte le tranche che precedono questa». Vale **1, 4, 3** su un preventivo
— con un salto e fuori ordine di creazione — ed è **vuoto** sui tre record più
vecchi. Nessuna validation rule, nessun Flow, nulla che imponga presenza,
unicità o continuità.

Una tranche è inoltre passata a `Parzialmente Pagata` **a mano**: non esiste
automazione che possa averlo fatto. L'aggregazione dei pagamenti resta non
dimostrata, come già diceva il §17.1.

### 19.7 Invariato rispetto al §17

Lo stallo dei biglietti (§17.5): sempre **37 biglietti**, 30 in `In attesa
firma`, **0** mai arrivati a `Disponibile`, **0** QR generati. L'**Asset**
standard ha sempre zero campi personalizzati — confermato con `FieldDefinition`,
quindi non è un effetto della field-level security — e contiene un record
chiamato `Test`. `Campaign` e `CampaignMember` hanno entrambi ancora zero campi
personalizzati: il modello padre/figlio del §16.2 resta interamente da
realizzare.

Rilasciabilità (§17.6): copertura **0%**, ora **1069** righe non coperte sulle
stesse 24 classi. L'aumento da 1028 è tutto di `QuoteTrancheController`, il cui
corpo non cambia dal 25/08 alle 12:50Z: è lo snapshot ad aver recepito il
rilascio, non il codice a essere cresciuto.

L'apparato di classificazione (§17.7) è invariato, con un dato da aggiungere:
`Tipologia__c` risulta valorizzato su **249 prodotti su 280**, cosa che nessuna
verifica precedente aveva registrato.

### 19.8 Non fatto, deliberatamente

**Nessun requisito è stato modificato.** `pienissimo-requirements.yaml`,
`REQUIREMENTS.md` e `REQUISITI.it.md` non ricevono da questa verifica alcuna
modifica oltre al blocco `build_state` del registro, che esiste proprio per
registrare questo.

Due cose sono **segnalate a un umano, non corrette**: il registro, in
`state_machines.quote.states`, porta ancora le etichette più vecchie derivate da
DGM e ora è in disaccordo sia con l'org sia con il #59; e le decisioni dovute dal
§16 — #46, #53 e la contraddizione del #59 su «Da ricontattare» — non sono
toccate da una verifica in org e **restano dovute**.

---

## 20. Aggiornamento 26/08/2026 — la review Mexal, e il meccanismo dell'edizione cambia di nuovo

La sessione cliente **`[ROMI-PIENISSIMO] - Review Temi Integrazione Mexal` del
26 agosto**, 16:00–17:26 CEST, 1h25m45s, recuperata la stessa sera dallo sweep
notturno `requirements-check`. Appunti Gemini, trascrizione completa e
registrazione esistono tutti e sono stati letti; la trascrizione è conservata in
`meetings/2026-08-26-review-temi-integrazione-mexal-transcript.it.md` e il
verbale bilingue in
`meetings/results/2026-08-26-review-temi-integrazione-mexal.it.md`.

**Prima sessione Mexal dal 14 luglio.** Presenti: Elena Spini (esce a ~01:02),
Aurel Mrruku, Andrea Di Cicco (ROMI); Fabrizio Paganelli, Elisa Migliano
(Pienissimo). Sabatino Rinaldi era invitato e non è mai intervenuto.

⚠ **Questa sezione registra decisioni, non stato di build.** Dove incontra il
§19, sul cosa esiste in org comanda il §19.

### 20.1 🔴 La regola della campagna figlia attiva del §16.2 è superata

Il §16.2 registra l'edizione come portata da **un codice di campagna padre in un
lookup sul Prodotto, più una regola che impone una sola campagna figlia attiva
per padre**. Entrambe le metà sono state abbandonate il 26 agosto.

**L'edizione ora deriva da una tabella su Salesforce gestita a mano**, una riga
per `codice articolo × data inizio × data fine → edizione`. Alla generazione
dell'ordine ogni **riga d'ordine** viene confrontata sulla **data dell'ordine**
con l'intervallo del proprio codice articolo.

È stata Elena Spini a superare la propria regola in riunione: un bundle che copre
due eventi non può risolversi su un'unica edizione attiva — _"quello che avevamo
pensato Aurel, cioè non può esistere perché… se prendi il bundle, cioè come
fai?"_ Aurel Mrruku ha accettato la sostituzione: _"non mettono il flag campagna
attiva… mettono solo le date, faccio io il check nel momento in cui si genera
l'ordine."_

Tre proprietà sono facili da fraintendere e tutte e tre sono portanti:

- **Si risolve per riga d'ordine, non per ordine.** Elena Spini ha chiesto;
  Fabrizio Paganelli ha confermato — _"a livello di riga ordine."_ Un ordine si
  divide legittimamente su più edizioni.
- **Gli intervalli sono arbitrari.** Sono il periodo in cui si raccolgono gli
  ordini di un'edizione, impostati a mano, e **non** sono l'anno solare
  dell'edizione né le date dell'evento. Aurel Mrruku l'ha ripetuto e confermato:
  _"puoi mettere data a piacere… io mi baso solo su quelle date."_
- **Comanda la data dell'ordine, non quella della tranche.** Fabrizio Paganelli:
  _"le tranche ci servono a noi solo per definire i pagamenti."_

Una **data evento separata, inserita a mano** — la colonna G della stessa tabella
— porta la data reale dell'evento ed è ciò su cui si aggancia la disattivazione
post-evento dei no-show.

Registrato come **#96**. ⚠ **Concordato nel principio ed esplicitamente non
concluso.** Le decisioni Gemini classificano la mappatura riga d'ordine → campagna
sotto _"Da approfondire"_, unico punto in quella sezione, e Aurel Mrruku ha
chiesto prima un'ora dedicata di esempi concreti. **Quella sessione non è
fissata.**

### 20.2 Il §16.1 è confermato, e ora ha un meccanismo

Il §16.1 registra la decisione del cliente per cui l'edizione non è un attributo
del prodotto. Fabrizio Paganelli l'ha ribadita spontaneamente nei primi due
minuti — _"l'anno accademico avevamo detto di no perché deve essere derivato in
base alla data dell'ordine"_ — e il §20.1 è il meccanismo che era sempre mancato.

**Questo scioglie il nodo del #46.** A `Product2.Anno_Solare__c` non manca
soltanto una fonte cliente per la matrice di dipendenza: il suo compito ora
appartiene al #96. È valorizzato su 1 prodotto su 280, quindi rimuoverlo costa un
solo record.

Anche l'**evento** trova il suo vettore, e non è una picklist Salesforce:
discende dalla `categoria statistica` di Mexal.

### 20.3 🟢 I tre campi di classificazione Mexal sono assegnati e verificati sul campo

Il vincolo posto da Fabrizio Paganelli in apertura: **l'anagrafica articoli di
Mexal ha al massimo tre campi disponibili per classificare un prodotto**, e
nessuno di essi è oggi gestito — _"siamo liberissimi di fare come è più comodo
per noi."_

Ogni assegnazione qui sotto è stata dimostrata durante la sessione, con Fabrizio
Paganelli che modificava su Mexal e Andrea Di Cicco che confrontava la risposta
API in tempo reale.

| Campo Mexal            | Nome API                           | Porta                              | Verificato                                                  |
| ---------------------- | ---------------------------------- | ---------------------------------- | ----------------------------------------------------------- |
| `natura`               | `COD_Natura`                       | genera biglietto sì/no             | ✅ impostato su `CS_00154`, visto via API                   |
| `categoria statistica` | `Sigla cat sta` + `Numero cat sta` | l'evento (Campagna Padre)          | ✅ `C01` poi `P02`. **Due campi API**                       |
| `gruppo merceologico`  | `GRP merch`                        | candidato per il tipo biglietto    | ⚠ gerarchico; **è arrivato solo il codice, non il livello** |
| `Gest. annullato`      | `Gest. annullato` — `n`/`S`        | prodotto disattivato su Salesforce | ✅ `CS58` annullato e ripristinato in diretta               |

`natura` è collegato a una tabella di base gestita, **non è campo libero** — il
che risponde all'obiezione di Andrea Di Cicco che un operatore potesse scriverci
qualsiasi cosa.

⚠ **I valori non sono stati scelti.** Fabrizio Paganelli porta lo schema alla
direzione Pienissimo **lunedì 31 agosto**.

Questo risponde alla domanda lasciata aperta dal §16 al #47: **il flag evento sta
sul lato Mexal.**

### 20.4 🔴 Il gemello da bundle ha bisogno di un codice articolo proprio — il #48 si ribalta

Il 24 agosto il record leggeva `Product2.Solo_Bundle__c` come sostituto della
convenzione `(B)`. Aurel Mrruku ha stabilito il contrario: _"devi per forza avere
due prodotti, non lo puoi fare un unico prodotto."_ Fabrizio Paganelli ha
concordato e l'ha nominata — codice A fuori dal bundle, codice B per i tutor.

Il flag dice quale sia quale; non elimina il gemello. I codici nasceranno dentro
la ricreazione dell'anagrafica del §20.7, e la sigla `(B)` non è mai stata
nominata — **chiedere la convenzione quando arriva la nuova anagrafica.** Due
articoli di questo tipo sono promessi come test la settimana prossima.

### 20.5 Prodotti obsoleti disattivati via `Gest. annullato`, con un costo manuale noto

Esistono circa 1000 codici articolo storici e i tutor li selezionano. Il pulsante
`annulla/ripristina` di Mexal imposta il flag, l'integrazione lo mappa su un flag
di inattività su `Product2`, il prodotto smette di essere selezionabile. Testato
su una fattura reale: la riga dell'articolo annullato è rimasta visibile sulla
fattura emessa.

⚠ **Elisa Migliano ha portato il caso di errore dall'esperienza reale**: è
successo che i tutor quotassero un codice mentre l'amministrazione lo annullava,
il preventivo non arrivasse a Mexal e venisse corretto a mano. Andrea Di Cicco ha
confermato che Salesforce si comporta allo stesso modo: **nessuno può
riselezionare un prodotto disabilitato, utenti master e amministrazione
compresi**, ma una riga d'ordine esistente può essere modificata inserendo il
codice sostitutivo. Entrambi hanno accettato il costo.

### 20.6 Nuovo: la residenza fiscale è obbligatoria, e la documentazione API è incompleta

La chiamata di creazione cliente di Andrea Di Cicco è fallita su **`tipo
nazionalità`**, che nella schermata Mexal è la `residenza fiscale`. Deve
distinguere **Italia, San Marino, Città del Vaticano, Unione Europea,
extra-Unione Europea**, perché determina la trasmissione delle fatture
all'ufficio tributario sammarinese. Se Salesforce debba portare o derivare il
valore **non è stato discusso** — **#97**.

⚠ Non era l'unico campo obbligatorio non documentato: _"tutti sti campi non
c'erano sulla documentazione."_ `valuta` è stato impostato a `1` per tentativi e
**nessuno sa se 1 sia l'euro**. Trattare la documentazione Mexal come una
descrizione parziale del contratto.

Una volta impostato, entrambe le chiamate in scrittura hanno funzionato: cliente
`501.08721` e ordine `OC11`, sulla serie 10 — **in produzione**. 🔴 **Non esiste
ancora un ambiente di test Mexal.**

### 20.7 🔴 L'intera anagrafica articoli Mexal è destinata a essere ricreata

Dichiarazione di apertura della riunione, e la cosa più gravida di conseguenze
che contenga:

> _"vorrei chiudere tutti i codici prodotto che abbiamo adesso e crearne di nuovi
> in base alle regole che ci siamo dati fino ad oggi… è probabile che ci sia
> l'intenzione di rivedere un attimo i listini."_

Va alla direzione Pienissimo il **31 agosto**; l'anagrafica revisionata è
promessa "settimana prossima". Registrato come **#98**.

Rende provvisorio quasi tutto ciò che è stato derivato da
`Prodotti e Bundle.xlsx` — la lista eventi (§13, #46), l'evidenza sulle tipologie
(#76), i codici solo-bundle (#48), la richiesta sui componenti a pagamento (#93)
— e le 280 righe `Product2` in UAT. ⚠ I listini rientrano nella revisione, quindi
i prezzi consegnati il 07/08 hanno una scadenza; registrare che cambiano, mai i
valori. **Nessuno ha collegato la cosa alla fine dello sviluppo Fase 1 del
10 settembre.**

### 20.8 ✅ Definito, e una cosa esce dal perimetro

- **Si usa solo il listino 1.** _"usiamo solo l'uno."_ Aperto da luglio, rinviato
  da Mirko Merendi a Fabrizio Paganelli — ora risposto (#58).
- **Le tipologie di biglietto sono Executive, Gold e Diamond**, pronunciate da
  Fabrizio Paganelli e coincidenti con l'anagrafica. `Silver` e `Dinamond` sono
  entrambi da scartare (#76). ⚠ _Dove_ risieda la tipologia si è riaperto e non
  si è chiuso — vedi §20.10.
- 🟢 **La fatturazione resta pilotata da Mexal per circa sei mesi.** Andrea Di
  Cicco aveva il JSON; Fabrizio Paganelli ha declinato — _"per il momento
  preferisco che venga pilotata solo da Mexal la fatturazione."_ Salesforce legge
  le fatture, non le crea. Toglie una voce di sviluppo mai stimata.
- **I bundle multi-edizione dello stesso articolo sono fuori perimetro** —
  _"questa qui è una cosa che non facciamo."_ Da leggere in senso stretto:
  articoli diversi con intervalli diversi continuano a dividersi su edizioni
  diverse nello stesso ordine.
- **Nuovo requisito:** quando a un no-show viene dato manualmente un biglietto
  omaggio per l'edizione successiva, **l'Asset va collegato a mano alla Campagna
  Figlia successiva**, altrimenti l'automatismo dei reminder non scatta più.
  Nessun controllo lo intercetta.

### 20.9 🔴 Il #92 era la domanda per cui questa riunione esisteva, e non è stata posta

La domanda sullo scadenziario — una fattura Mexal _non_ pagata può riportare un
Asset allo stato precedente? — era verbalizzata il 20 agosto come azione per
questa sede. Il proponente (Fabrizio Paganelli) e il responsabile (Andrea Di
Cicco) sono stati entrambi in riunione per 1h25m. **La parola _scadenziario_ non
compare nemmeno una volta** nella trascrizione, negli appunti, nelle decisioni o
nei passaggi successivi.

Ora non ha **alcuna sede fissata**: il 27 agosto è WooCommerce e il
`Follow-up Anagrafica Articoli` del 2 settembre è centrato sull'anagrafica
articoli. Metterlo esplicitamente a ordine del giorno.

### 20.10 Domande aperte che questa sessione lascia

- ⚠ **Il tipo biglietto ha due risposte in campo.** Il verbale cliente del
  20 agosto dice campo solo-Salesforce; questa sessione ha rimesso in gioco il
  `gruppo merceologico` di Mexal senza ritrattarlo e si è chiusa con _"facciamo
  una prova"_. **Qui l'evidenza più recente non prevale** — la discussione non ha
  concluso. Considerare il 20 agosto come vigente e Mexal come alternativa
  aperta.
- ⚠ **Lo schema combinatorio a quattro valori è stato proposto e abbandonato in
  corsa.** Aurel Mrruku ha ipotizzato di comprimere due booleani dentro `natura`,
  ha fatto marcia indietro quando le tipologie sono risultate tre, e Andrea Di
  Cicco l'ha definito _"un po' complicato"_. **Non implementare su quella base.**
- ⚠ **La relazione tranche ↔ righe d'ordine resta inspiegata.** Aurel Mrruku l'ha
  chiesto direttamente ad Andrea Di Cicco — _"mi devi spiegare sta roba"_ — e la
  call si è chiusa prima. Impatta il #50.
- 🟢 **La sessione sull'anagrafica clienti è stata prenotata la sera stessa** —
  2 settembre 10:00–11:30 CEST — benché l'invito sia intitolato
  `Follow-up Anagrafica Articoli` e il thread che l'ha generato copra entrambe le
  anagrafiche. **Mettere per iscritto l'agenda dell'anagrafica clienti prima
  della riunione** (**#99**).
- 🔴 **I dizionari di valori codificati di Mexal sono ignoti a ROMI come classe.**
  Andrea Di Cicco su Slack alle 18:16 CEST: _"loro hanno dei valori che sono tipo
  per valuta: 1,2,3,4 — che lato nostro non sappiamo"_. Li aveva già chiesti per
  email e non ha avuto risposta. Il suo verdetto sulla giornata:
  _"le integrazioni per ordini e clienti funzionicchiano"_.
- ⚠ **Il file di disegno principale è ora superato sulle campagne.**
  `Flows & Objects.drawio` si è mosso una **sesta** volta il 26 agosto alle
  14:06Z — sei minuti dopo l'inizio di questa riunione — e **nessuna cella di
  testo tracciata è cambiata**. Riporta ancora _"Sulle campagne figlie deve
  esserci logica solo una campagna attiva"_ e il lookup manuale prodotto→padre,
  entrambi superati qui, e la pagina Ordini legge ancora _Anticipay_ contro il
  _middleware Pienissimo_ di LEAD-OPTY (§18.7), non riconciliato dopo altre due
  modifiche.

### 20.11 Non fatto, deliberatamente

**Nessun requisito è stato modificato.** `pienissimo-requirements.yaml`,
`REQUIREMENTS.md` e `REQUISITI.it.md` non ricevono da questa sessione alcuna
modifica. Due delle sue decisioni — la sostituzione del meccanismo dell'edizione
al §20.1 e la regola dei due codici al §20.4 — toccano evidentemente `BIG-02`,
`BUN-12`, `BUN-13` e i requisiti sulle campagne, ma la sessione ha definito un
**meccanismo** più che una clausola contrattuale, e il #96 è esplicitamente
incompiuto. **Sollevare la modifica al registro con Aurel Mrruku una volta svolta
la sessione di esempi concreti**, così che il testo italiano che il cliente firma
sia scritto su un disegno concluso.

Le decisioni dovute dal §16 — #46, #53 e la contraddizione del #59 su
«Da ricontattare» — non sono cambiate con questa sessione. Il #46 è ora
decidibile; le altre due no.
---

## 21. Aggiornamento 27/08/2026 — l'integrazione WooCommerce è costruita, lato cliente

Fonte: due sessioni con il cliente nello stesso giorno, entrambe con appunti Gemini, **trascrizione completa** e registrazione — [Integrazione WooCommerce](results/2026-08-27-integrazione-woocommerce.it.md) (10:00–10:48 CEST, 48m20s, conduce Elena Spini, sei presenti) e [Test Integrazione WooCommerce](results/2026-08-27-test-integrazione-woocommerce.it.md) (15:59–16:16 CEST, 17m13s, **due persone**). Individuate dallo sweep notturno `requirements-check` del 27/08/2026.

### 21.1 🟢 La direzione dell'integrazione è decisa, e in modo più preciso di "webhook"

**È WooCommerce a scrivere su Salesforce.** I webhook standard di WooCommerce sono stati valutati a schermo e **scartati** — un solo argomento per webhook, nessuna selezione multipla, nessun controllo sul body; invierebbero ogni ordine in ogni stato e non potrebbero portare la struttura del cliente. Il meccanismo concordato è un **plugin WooCommerce personalizzato con action hook PHP sul cambio di stato dell'ordine**, che compone un unico JSON.

`INT-14` passa da **aperto ad accordato**. Il disegno preesistente aveva la forma opposta: la piattaforma di Sabatino Rinaldi che **interroga** WooCommerce con un cron, cosa che Aurel Mrruku ha identificato come asincrona e orientata nel verso sbagliato per Salesforce. Contratto completo: [l'integrazione ordini WooCommerce](../notes/flows/The%20WooCommerce%20order%20integration.md).

### 21.2 🟢 Il lato cliente è costruito e dimostrato funzionante

Sabatino Rinaldi ha scritto il plugin **fra le due sessioni** e l'ha guidato in diretta sullo shop di produzione: **versione 1.3, sempre attivo, HTTP 200 sul filo**, con un pulsante di reinvio manuale sull'ordine. Trigger verificato in diretta: stato ordine `in lavorazione` **oppure** `completato`, **con qualsiasi metodo di pagamento** — bonifico, carta, PayPal.

Payload osservato: order key, totali, sorgente di tracciamento · cliente con nome, ragione sociale e partita IVA · righe con il **codice prodotto `SC`**, nome, quantità, subtotale, totale. La copia autorevole è un file di testo inviato per mail alle 14:20Z che **nessuno strumento collegato è in grado di aprire**.

### 21.3 🔴 `ORD-12` viene corretto

Il registro e il diagramma di disegno dicevano che un ordine WooCommerce è **invisibile su Salesforce finché non è COMPLETATO**. Il plugin consegnato scatta **anche su in lavorazione**, verificato in diretta. Vince l'evidenza più recente: la regola è **IN LAVORAZIONE oppure COMPLETATO**, con entrambe le date citate nel registro. La parte sui bonifici resta valida — l'amministrazione cambia ancora lo stato a mano alla ricezione.

Conseguenza: **ogni riga che arriva da WooCommerce è già pagata**, e il payload non porta stato a livello di riga.

### 21.4 🔴 Si accorciano sia il mu-plugin sia l'anatomia del link

I carrelli sono costruiti con **Funnel Kit**, cosa che ROMI non sapeva. L'URL del funnel contiene già il prodotto, quindi il link di checkout generato da Salesforce porta **solo l'ID opportunità** — niente `add-to-cart`, niente `quantity`. Il pulsante generatore del link non ha quindi bisogno di **selezione prodotto o quantità**, il che toglie lavoro dalla build list di `INT-13`. E il componente lato cliente è il **plugin di Sabatino Rinaldi, di proprietà Pienissimo**, non il mu-plugin specificato da ROMI.

⚠ I tre punti di specifica ancora aperti — ID in chiaro o token firmato, nome del parametro URL, formato dell'ID — vengono ora **decisi dall'implementazione** anziché concordati. `INT-16` raccomanda ancora un token firmato; l'URL della demo sembrava portare l'ID in chiaro.

### 21.5 🔴 La credenziale attesa ha invertito direzione

`INT-11` registra dal 14 luglio le **CK/CS WooCommerce attese da Sabatino Rinaldi**, ripromesse nell'invito di questa sessione — _"comprensiva dello scambio di credenziali"_ — e mai nominate. Poiché è WooCommerce a scrivere, la credenziale bloccante è **di ROMI: un endpoint Salesforce e un token di header**, cosa a cui Aurel Mrruku si è impegnato e che blocca i test di integrazione fissati per la **settimana del 31 agosto** ([OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).

Se Salesforce continui a rileggere gli ordini via API REST di WooCommerce — e quindi se le CK/CS servano ancora — **non è stato deciso**. Non riportarle né come attese né come chiuse.

### 21.6 🔴 Una regola IVA si è spostata in una stanza da due persone

**Nessun check P.IVA scatta su un ordine WooCommerce in ingresso**; la validazione resta sulla tratta Salesforce → Mexal. Aurel Mrruku si è corretto in questo senso a metà scambio e Sabatino Rinaldi ha concordato.

⚠ [OI-73](../notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md) è una **decisione cliente del 6 agosto** — proposta da Elisa Migliano, approvata da Elena Spini — secondo cui il check scatta **al primo ordine di un Account**. Quella è per Account e una tantum; questa è per ordine, e un ordine WooCommerce che non arrivasse mai a Mexal non verrebbe mai verificato. **Né Elisa Migliano né Elena Spini erano presenti.** Farla riconfermare.

### 21.7 🔴 Le vendite da palco sono il fatturato, e non sono testate

Fabrizio Paganelli, spontaneamente in chiusura della sessione di design: WooCommerce è usato _pesantemente_ per le **vendite da palco** — cliente in sala, QR code, **€8.900–9.000 e oltre** contro i ~€97 di un libro o di uno stream — e una vendita da palco **innesca meccanismi a valle, tra cui l'invio del contratto**. Ha chiesto entrambe le casistiche nei test. La sessione pomeridiana ha portato **un solo prodotto da €50 sul percorso felice**; le vendite da palco sono state rimandate al giro collegato a Salesforce. [OI-101](../notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md).

### 21.8 🔴 Due cose senza proprietario

- **I set di campi WooCommerce e Mexal si scontreranno.** Andrea Di Cicco l'ha sollevato all'inizio — _"onde evitare di creare 12.000 campi"_ — e nessuno l'ha ripreso. Non compare nei next step di nessuna delle due sessioni. [OI-103](../notes/items/OI-103%20WooCommerce%20and%20Mexal%20field%20overlap.md).
- **Non esiste un ambiente di test WooCommerce.** Si prova sullo shop di produzione; durante i test **ordini di clienti reali sono finiti su un endpoint di terzi usa-e-getta** prima che Sabatino Rinaldi disattivasse il plugin. Stessa forma della serie 10 di Mexal. [Il rischio](../notes/risks/Risk%20-%20real%20WooCommerce%20orders%20reached%20a%20third-party%20test%20server.md).

### 21.9 🔴 Fuori dalle riunioni: la conversione dei Lead è rotta in sandbox

Non viene da nessuna delle due sessioni. Una mail di errore Salesforce delle **15:08:13Z** segnala `LeadConversionQueueable` in errore nella **partial sandbox** Pienissimo: _"No such column 'Servizio_Interesse__c' on entity 'Lead'"_ alla riga 22. **La copia della classe nel repository non seleziona quel campo**, e i metadati del campo **sono** in `force-app/`. Quindi l'org esegue una versione diversa della classe, e alla sandbox manca un campo che il repository ha. **Lì la conversione dei Lead non si completa.** [Il rischio](../notes/risks/Risk%20-%20LeadConversionQueueable%20is%20broken%20in%20the%20Pienissimo%20sandbox.md).

✅ **Risolto il 2026-08-28, e la lettura qui sopra era errata.** Il paragrafo resta come registrazione di ciò che si riteneva il 27 agosto, scritto **senza accesso all'org**. Una verifica sull'org del **28 agosto (14:45–14:56Z)** ha trovato `Lead.Servizio_Interesse__c` **presente** nell'org e **né** la classe distribuita **né** la copia nel repository che lo selezionano: l'unica differenza org-repo su quella classe è l'andata a capo di Prettier. L'errore delle 15:08:13Z è reale, ma registra uno **stato transitorio del 27 agosto**, non una divergenza stabile; nulla agli atti mostra cosa sia cambiato fra le due osservazioni, quindi non viene attribuito. 🟢 Non blocca più il test di [OI-100](../notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md).

### 21.10 Stato della build WooCommerce

| Lato                                                                                                 | Stato                                                                                                                                                                                                                        |
| ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Pienissimo — plugin, trigger, payload, reinvio**                                                   | 🟢 **costruito e dimostrato**                                                                                                                                                                                                |
| **ROMI — endpoint, token**                                                                           | ⚠ **corretto il 31/08** — l'endpoint **è distribuito e riceve traffico reale** (`WoocommerceOrderService`, non versionato); il **token non è ancora stato creato**, e l'endpoint non ha alcuna autenticazione (§22.3, §22.5) |
| **ROMI — pulsante generatore link, template email, tipologia ordine, match `SC`, creazione cliente** | 🔴 non esiste nulla                                                                                                                                                                                                          |
| Configurazione org                                                                                   | 🔴 nessun Flow, nessuna named credential, nessuna riga di configurazione integrazione (verifica org 26/08; `Integration_Configuration__c` ancora 0 righe e 0 permessi oggetto al 31/08)                                      |

Il lato cliente è reale e in attesa di ROMI, a undici giorni lavorativi dalla fine dello sviluppo di Fase 1 del **10 settembre**.

## 22. Aggiornamento 31/08/2026 — un deploy distruttivo, e il primo impegno del cliente rispettato in anticipo

Nessuno dei due punti nasce da una riunione. Entrambi derivano da un
`org-status-check` delle **09:36–09:52Z** che, per la **seconda esecuzione
consecutiva**, non ha pubblicato nulla agli atti, e da una mail del cliente in
serata.

### 22.1 🔴🔴 `Biglietto__c` è stato eliminato dall'org, con tutti i 37 record

`EntityDefinition` via Tooling restituisce zero righe e le query SOQL
sull'oggetto non vengono più interpretate. **I record non sono stati migrati**:
Asset ne conteneva 4 il 28 agosto e ne contiene 5 oggi — uno aggiunto, non
trentasette.

L'eliminazione è stata **deliberata ed è nel repository**. Il commit `5d8cdb3`
(28 agosto 18:10 CEST) rimuove l'oggetto da `force-app/` e aggiunge
`manifest/biglietto-cleanup-destructiveChangesPost.xml`, un manifest di modifiche
distruttive che nomina l'oggetto, la sua tab, il layout, la list view, sei classi
Apex, un trigger e una pagina Visualforce. Segue la decisione del 24 agosto di
adottare Asset standard, quindi è una pulizia pianificata — **ma da nessuna parte
risulta che sia stato fatto prima un export**, ed è questo il nodo dell'intera
decisione di recupero.

Salesforce conserva un oggetto personalizzato eliminato e le sue righe per circa
**15 giorni**, quindi la finestra si chiude intorno al **12 settembre** — un
giorno dopo la fine prevista dello sviluppo di Fase 1. È l'unico punto di questo
documento che **decade se nessuno interviene**.
[Il rischio](../notes/risks/Risk%20-%20the%20Biglietto%20UAT%20ticket%20dataset%20was%20deleted.md).

### 22.2 🔴🔴 Sette componenti Apex sono spariti con esso, e nessuno era sotto controllo di versione

`BigliettoTriggerHandler`, `BigliettoDocuSignService`,
`BigliettoDocuSignQueueable`, `BigliettoPdfService`, `BigliettoPdfQueueable`,
`BigliettoPdfBatch`, `BigliettoTrigger` e la pagina `BigliettoPdf` non sono più
nell'org — 31 classi Apex oggi contro 37 il 28 agosto.

**Verificato sull'intera storia git: nessuno di essi è mai esistito in questo
repository, su alcun branch.** Circa **270 righe del percorso di invio DocuSign e
dello stack di generazione PDF** sono quindi perse dall'unica copia esistente. Quel
codice aveva dimostrabilmente funzionato: **19 dei 37 record eliminati avevano
`DocuSign_Envelope_Id__c` valorizzato**, l'unica prova su questo progetto che la
tratta DocuSign abbia mai funzionato.

⚠ La verifica sull'org lo ha riportato come _"drift del controllo di versione
Biglietto risolto, seppure per eliminazione da entrambi i lati"_. **I lati non
sono mai stati due.** Il drift non è risolto: la metà non versionata è stata
distrutta. Un oggetto eliminato può essere ripristinato dal cestino; **il codice
Apex eliminato non ha un ripristino equivalente per l'utente**, quindi il codice è
la metà più difficile, non lo stesso problema.
[Il rischio](../notes/risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md).

⚠ **Il progetto ora non ha nessuna delle due implementazioni del biglietto** — la
vecchia rimossa, e Asset standard con 8 campi personalizzati, 5 record e nessuno
dei cicli di vita concordati. Il §3.4 e la riga Asset del §1 vanno letti tenendone
conto.

### 22.3 🔴 Lo stesso schema è di nuovo in atto, su WooCommerce

|              | In `force-app/`                          | Nell'org                                |
| ------------ | ---------------------------------------- | --------------------------------------- |
| Classe       | `WooCommerceOrderEndpoint` (16.789 car.) | `WoocommerceOrderService` (23.087 car.) |
| `urlMapping` | `/woocommerce/orders/*`                  | `/woocommerce/orders/*`                 |
| Distribuita  | no                                       | **sì, modificata il 31 agosto**         |
| Versionata   | sì                                       | **no**                                  |

Un deploy pulito da questo repository **pubblicherebbe una seconda classe su una
rotta che ne ha già una** e lascerebbe orfana quella che serve attualmente il
plugin. La copia nell'org è attiva e trafficata — 16 log di integrazione in
ingresso e 7 ordini con chiave Woo — ed è la singola classe più scoperta, con 396
righe. **Recuperarla è un comando e nessuno lo ha eseguito.**
[Il rischio](../notes/risks/Risk%20-%20a%20clean%20deploy%20would%20orphan%20the%20live%20WooCommerce%20endpoint.md).

### 22.4 🔴 Il contratto sugli ordini duplicati è cambiato senza avvisare la controparte

Una consegna duplicata ora restituisce **HTTP 200 con `duplicate: true`** e
aggiorna l'Opportunity, dove il 28 agosto restituiva **409**. Il successo
idempotente è una scelta difendibile; cambiarlo in silenzio su un'integrazione
attiva no. Il plugin di Sabatino Rinaldi non può più distinguere "creato" da "già
esistente" dal codice di stato, e i test di integrazione si svolgono **questa
settimana**. Il §21.10 e
[OI-104](../notes/items/OI-104%20The%20WooCommerce%20payload%20has%20no%20idempotency%20key.md)
riportano ancora 409: l'org ha ragione.

### 22.5 🔴 `INT-16` è sopravvissuto a una riscrittura completa, ancora senza autenticazione

Il servizio riscritto è ancora `global without sharing` **senza alcun controllo di
token né di firma**. L'unica gestione di `Authorization` oscura l'header per il
logging (righe 418–427) — prova che viene ricevuto e conservato in sicurezza, e
nessuna che venga verificato. L'endpoint riceve **traffico reale di produzione
senza alcuna autenticazione applicativa da quattro giorni**, e il token dovuto ai
sensi di
[OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)
resta l'intera autenticazione.

### 22.6 Copertura: il numero è sceso, e non è un progresso

**0% di 1.571 righe su 21 classi**, da 1.769 su 28. ⚠ **L'intera diminuzione è il
codice Biglietto eliminato. Nessun test è stato scritto.** Le più scoperte:
`WoocommerceOrderService` 396, `QuoteTrancheController` 386,
`LeadConversionQueueable` 148 — e la maggiore delle tre non è leggibile dal
repository. Il register riporta ancora `current: "1%"`; è 0% in ogni misurazione
dal 25 agosto.

### 22.7 Verificato anche questo, invariato dal 28 agosto

`Integration_Configuration__c` ha ancora **0 righe e 0 permessi oggetto**, quindi
Anticipay e Mexal non hanno né endpoint né un principal in grado di leggerne uno.
I permission set raggiungono ancora **un utente ciascuno contro 8 utenti attivi**,
quindi gli utenti di business non possono ancora esercitare la UAT.
`OrderItem.Tranche__c` è nullo su **15 righe d'ordine su 15**, da 10 su 10 —
cinque nuove righe sono arrivate senza tranche. Una **funzionalità di prezzo
bundle distribuita a metà** mostra silenziosamente il totale spread invece del
prezzo calcolato, senza errore. E il `build_state` del register cita **`QUO-01` e
`QUO-06`, che non figurano fra i 154 id di requisito**.

### 22.8 🟢 La documentazione API Anticipay è arrivata, con quattro giorni di anticipo

Andrea Parmeggiani ha inviato `Documentazione API – Salesforce.pdf` alle
**16:15Z** ad Aurel Mrruku, in cc Elena Spini, amministrazione, Fabrizio
Paganelli e Sabatino Rinaldi. Era dovuta entro il **4 settembre**: è il primo
impegno del cliente su questo progetto consegnato in anticipo, e trasforma il
follow-up del 1° settembre in una revisione anziché in un sollecito.

⚠ **Il PDF non è stato letto.** Lo sweep notturno non può aprire un allegato
Gmail, quindi il contratto API non è ancora agli atti.

🔴 **Il solo corpo della mail cambia qualcosa.** Per il periodo di test il
middleware **risponde solo dalla cache Pienissimo e non chiama Anticipay**:
_"l'API ritorna i dati solamente se già presenti sul nostro database … alla fine
del test invece inoltreremo le chiamate ad Anticipay e per voi sarà
trasparente."_ Una P.IVA non in cache non restituisce quindi nulla, e un **`404`
in fase di test non è distinguibile da un vero non trovato**: la semantica
d'errore concordata attribuisce al `404` un solo significato e durante i test ne
porta due. Non leggere i tassi di 404 del periodo di test come misura della
copertura Anticipay. Il passaggio al pass-through spetta a Pienissimo Software,
**senza data indicata** e senza alcun segnale a ROMI quando avverrà.
[OI-94](../notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md) ·
[OI-95](../notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md).

### 22.9 🟢 Finalmente è fissata una sessione marketing

`[PIENISSIMO]- Interna Flussi MKT`, **lunedì 7 settembre 10:00–11:00 CEST**
(invito 31 agosto 16:07Z): Elena Spini, Aurel Mrruku, Fabrizio Mastracci —
interna ROMI, senza cliente. Prima sessione marketing dal 19 agosto, e sede
naturale per `30 vs 60` e per il vincolo di stile testo semplice. ⚠ Entrambi i
punti hanno una dipendenza lato cliente che una riunione interna non può
sciogliere; decidere `30 vs 60` internamente significa che ROMI sceglie al posto
del cliente e va messo a verbale come tale. Non è stata pubblicata alcuna agenda.

## 23. Aggiornamento 01/09/2026 — il contratto API Anticipay, finalmente letto

Nessuna riunione. Aurel Mrruku ha scaricato a mano
`Documentazione API - Salesforce.pdf` alle **12:51 CEST** ed è stato analizzato la
mattina stessa — la richiesta che il §22 indicava come _"la più economica del
registro e la più preziosa"_. Decodifica completa in
[il contratto](../notes/The%20Anticipay%20middleware%20API%20contract.md).

### 23.1 🟢 Ci sono state due versioni, a diciassette ore di distanza

| Versione | Inviata              | Differenza                                                                          |
| -------- | -------------------- | ----------------------------------------------------------------------------------- |
| v1       | **31 ago 16:15:00Z** | il contratto nella prima stesura                                                    |
| v2       | **1 set 10:46:38Z**  | _"Ho aggiunto un parametro `:env` nel path, prevede un valore tra 'test' e 'prod'"_ |

Entrambe da Andrea Parmeggiani, stessi destinatari. **ROMI ha la v2.** Non è
stato costruito nulla, quindi non c'è rilavorazione — ma una specifica che si
muove due volte in diciassette ore, la seconda la mattina stessa della call per
cui era stata scritta, **non è congelata**. Chiedere se sono attese altre
modifiche prima che uno sviluppatore inizi.

### 23.2 Il contratto

`GET https://romi.pienissimo.com/salesforce/account/:env/:piva`, con un
**bearer token nell'header `Authorization`** e nessun corpo nella richiesta.
`:env` accetta `test` o `prod` e precede la partita IVA. Un `200` restituisce
`{ success, status, info }`, dove `info` porta **undici campi stringa**.

🟢 **Gli undici campi coincidono esattamente con il lookup Mexal di
pre-fatturazione as-is** descritto da Elisa Migliano il 6 agosto — ragione
sociale, il blocco indirizzo della sede legale, PEC e il legale rappresentante.
Il middleware **non** è una vista ridotta di una risposta Anticipay più ampia: è
**il servizio che Pienissimo già usa, ri-esposto**. La sua valutazione di quella
banca dati, _"corretta al 99,5%"_, vale quindi sugli stessi dati che Salesforce
leggerà.

### 23.3 🟢 Due cose che il 31 agosto erano deduzioni ora sono specifica

- **La modalità test solo-cache è scritta nel contratto.** Con `env=test` il
  middleware **non effettua alcuna chiamata ad Anticipay** e restituisce `404`
  per ogni azienda non già presente nel database Pienissimo. La lettura tratta
  dal corpo della mail il 31 agosto era corretta, e `404` porta dimostrabilmente
  due significati durante i test — _azienda sconosciuta_ e _non ancora in cache_
  — senza nulla nella risposta che permetta di distinguerli.
- **L'ambiente di test che Pienissimo Software deve dal 25 agosto sembra essere
  `:env`.** Non un deployment separato: un parametro di percorso sullo stesso
  host, dietro lo stesso token, sullo stesso database. Può bastare per una
  lettura da cache. Non è ciò che quella formula significa di norma, e **nessuno
  ha detto che l'azione è chiusa** — chiuderla esplicitamente o ridichiarare cosa
  serve.

### 23.4 🟢 Lo storico errori funziona già — ma due difetti del motore rompono la notifica

La sessione del 25 agosto aveva concordato che il middleware restituisce i codici
di errore **insieme ai loro messaggi descrittivi**, che codice e messaggio vengono
**entrambi conservati in Salesforce per tre mesi** e che il record memorizzato
genera notifiche interne — Aurel Mrruku aveva chiesto esattamente questo perché
esistesse uno storico verificabile.

🟢 **Quello storico esiste e non richiede alcuna progettazione.** È
`Integration_Log__c`, la traccia di audit standard ROMI per le callout, già a
repository: `API_Callout_Engine` scrive lo stato HTTP in `Response_State__c` e il
**corpo grezzo della risposta** in `Response_Body__c` (`LongTextArea(131072)`).
Qualunque forma abbia il corpo di errore, codice e messaggio arrivano entrambi.
⚠ **Una stesura precedente di questa sezione diceva che lo storico non era
costruibile. Era sbagliato** — leggeva l'assenza della specifica del corpo di
errore come un problema di archiviazione, mentre l'archiviazione era già risolta
dallo scaffolding.

🔴 **I difetti veri sono in quel motore, e sono di ROMI.**

1. **`Is_Error__c` non viene mai impostato per un errore HTTP.** Il flag si imposta
   solo se manca il record di configurazione o se viene lanciata un'eccezione
   Apex. Un `404`, `401` o `500` dal middleware è un invio HTTP **riuscito**,
   quindi la riga viene scritta con `Is_Error__c = false` — **la notifica interna
   concordata, costruita nel modo ovvio, resta muta proprio nel caso per cui
   questa integrazione esiste**, e le righe di errore non sono filtrabili.
2. **Un corpo di errore non conforme fa perdere il codice di stato.** Il motore
   deserializza nel wrapper del `200` **prima di controllare lo stato**; se il
   corpo di errore ha una forma diversa la deserializzazione lancia, e il `catch`
   ricostruisce la riga di log **senza `Response_State__c`**. Così un `404` può
   essere registrato come eccezione Apex senza codice HTTP — esattamente l'esito
   che l'accordo del 25 agosto voleva evitare.

Entrambi sono comportamenti generici dello scaffolding, quindi riguardano **anche
Mexal e ogni altra callout in uscita**. Correggerli una volta li corregge ovunque.

⚠ **È per questo che il corpo di errore mancante conta ancora** — per un motivo
molto più circoscritto di "manca lo storico". Un esempio di ciascuna risposta di
errore permette di scrivere il wrapper in modo che tolleri la forma d'errore senza
lanciare. Richiesta piccola, che vale ancora la pena fare ad Andrea Parmeggiani.

⚠ **E i tre mesi di conservazione non hanno alcuna implementazione.** Lo
scaffolding non prevede alcun job di purge. Qualcuno deve scrivere una
cancellazione schedulata, altrimenti "tre mesi" diventa "per sempre" — il che si
intreccia con il §23.5: una lookup **riuscita** registra l'intero corpo della
risposta, quindi i dati personali del legale rappresentante restano in
`Response_Body__c` a prescindere da quali campi vengano mappati sull'Account.

⚠ **Due dei quattro codici sono anche nuovi.** `400` (partita IVA malformata) e
`401` (token non valido) non facevano parte del protocollo del 25 agosto. Sono un
genere diverso di errore — `404` e `500` descrivono l'azienda cercata, `400` e
`401` descrivono **un difetto della chiamata di ROMI**. Il disegno concordato li
mette tutti e quattro in un unico secchio dietro un'unica notifica, quindi **un
deploy rotto o un token ruotato si presenterebbero come una serie di partite IVA
sconosciute**.
[OI-107](../notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md).

### 23.5 🔴 Sei degli undici campi identificano una persona fisica

Del legale rappresentante: **nome e cognome, codice fiscale, data di nascita,
luogo di nascita e indirizzo di residenza**, più una PEC che in una ditta
individuale è spesso l'indirizzo della persona stessa.

Nessuno ha nascosto nulla. La sessione del 25 agosto aveva concordato un payload
_"ridotto ai campi necessari"_ perché Anticipay ne restituisce molti più del
voluto, e tutti i presenti immaginavano ragionevolmente **dati camerali
d'impresa**. L'insieme ridotto risulta essere **in prevalenza dati personali di
qualcuno che non è il contatto cliente e non ha mai interagito con ROMI o
Salesforce**.

Lo scopo dichiarato dell'intera integrazione è _dati puliti spinti verso Mexal_.
`ragione_sociale`, il blocco indirizzo e `pec` lo servono; la data di nascita e
l'indirizzo di casa di un amministratore no. I tre mesi di conservazione
concordati il 25 agosto coprono i **codici di errore**, e per i dati restituiti
non è mai stata dichiarata alcuna conservazione. **Raccomandazione: conservare il
blocco azienda e lasciare non mappati i cinque campi del legale rappresentante** —
offerta perché la scelta dei campi sia fatta con questo in vista, non imposta.
[OI-108](../notes/items/OI-108%20The%20Anticipay%20payload%20carries%20personal%20data%20of%20the%20legale%20rappresentante.md).

### 23.6 🔴 Un unico token statico serve entrambi gli ambienti, ed è stato inviato due volte

Non esiste un secondo token per `test`. Un host, una credenziale, nessuna
rotazione, scadenza o scope descritti da nessuna parte — ed è stato inviato a
**sei indirizzi in due occasioni**, inclusa la casella condivisa
`amministrazione@` e Sabatino Rinaldi, che in questa integrazione non ha alcun
ruolo.

Inviare un token per mail è prassi ordinaria e l'autenticazione volutamente
semplice era stata accettata il 25 agosto; nessuno ha sbagliato. L'unica
conseguenza è che **il token va considerato già divulgato** nel decidere se
ruotarlo prima del go-live — e che con una sola credenziale non esiste
compartimentazione: un token trafugato da una sandbox chiama `env=prod`, che dopo
lo switch al pass-through **spende denaro da Anticipay a ogni lookup**, proprio
il controllo dei costi che era l'argomento fondativo di Andrea Parmeggiani per il
middleware.
[OI-106](../notes/items/OI-106%20One%20static%20bearer%20token%20serves%20both%20Anticipay%20environments.md).

⚠ ROMI deve a Pienissimo un token nella direzione opposta per l'endpoint
WooCommerce ([OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)),
dove il §22 ha trovato che la classe ricevente non ha alcuna autenticazione
applicativa. Due integrazioni, due segreti statici condivisi, entrambi
distribuiti per mail — merita **una** decisione su come questo progetto gestisce
le credenziali.

### 23.7 ⚠ Un refuso nel formato del filo, e due risposte che il #95 non si aspettava

La data di nascita viene restituita come
**`data_di_dascita_legale_rappresentante`** — `dascita`, non `nascita` — identica
sia nell'esempio sia nella tabella dei campi, quindi è il formato del filo e non
un refuso del documento. Se Pienissimo lo corregge senza dirlo dopo che ROMI ci
ha scritto codice contro, **la data di nascita diventa silenziosamente null su un
`200 OK`**, senza errore e senza notifica, e con la regola di sovrascrittura
concordata un null può sovrascrivere un valore buono. Correggerlo subito o
congelarlo per iscritto.
[OI-105](../notes/items/OI-105%20The%20Anticipay%20date%20of%20birth%20field%20name%20is%20misspelled.md).

Due candidati nominati il 25 agosto **non sono affatto disponibili**:

- lo **score di affidabilità Anticipay** su cui aveva chiesto Fabrizio Paganelli
  **non viene restituito** — volerlo è ora una change request a Pienissimo
  Software, e farebbe di questo un flusso di rischio di credito e non una visura;
- nemmeno **`rappresentante fiscale`** viene restituito. Il documento restituisce
  `legale rappresentante`, che è un ruolo diverso. Verificare se quel giorno i
  termini fossero stati usati in modo approssimativo.

**`pec` invece c'è**, come il §22 aveva previsto.

### 23.8 ⚠ Non è costruito nulla, e nove degli undici campi non hanno dove atterrare

`force-app/` non contiene **alcun client Anticipay, alcuna callout e alcun flusso
di verifica P.IVA** — solo `Account.Partita_IVA__c` e `Lead.Partita_IVA__c`,
entrambi `Text(32)`, **né univoci né external id**.
`Integration_Configuration__c` ha la forma giusta (`Endpoint_Host__c`,
`Endpoint_Path__c`, `Token__c`, `Timeout__c`) ma **zero record e zero permessi di
oggetto**; e la sua separazione `Named_Credential_Prod__c` / `_Sandbox__c`
presuppone due host, mentre questa API ha un host e un segmento di percorso.
`:env` va in `Endpoint_Path__c`.

Account ha **tre campi custom in tutto**. `ragione_sociale` si mappa su `Name` e
il blocco indirizzo sull'indirizzo di fatturazione standard, quindi quelli sono
gratis — ma **la PEC e tutti e cinque i campi del legale rappresentante non hanno
casa nell'org**, e crearli, esporli e proteggerli è lavoro non stimato che segue
la decisione del #95 anziché precederla.

Non documentati e mai chiesti da nessuno: **rate limit, timeout, politica di
retry e TTL della cache**. Il pulsante di riverifica manuale concordato in
[OI-73](../notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md)
**non ha alcun bypass documentato della cache**, quindi potrebbe restituire la
stessa risposta obsoleta da cui lo si premeva per uscire.

### 23.9 ⚠ La call del 1 settembre si è tenuta, e questo recap non ne ha letto il verbale

Il follow-up **si è svolto**: l'evento a calendario porta una **registrazione
delle 10:02 CEST** e un documento di appunti Gemini. Era stato fissato come
annullabile se il materiale non avesse sollevato domande.

⚠ Si noti l'ordine: **la v2 della documentazione è arrivata alle 12:46 CEST, dopo
la fine della call alle 11:00.** Il parametro `:env` è quindi plausibilmente un
esito della sessione, non qualcosa che la sessione aveva davanti.

**Tutto il §23 deriva dal documento, non da quella riunione.** Le sei domande qui
sotto sono ciò che la specifica solleva; **diverse potrebbero già aver avuto
risposta in riunione.** Sono registrate perché il verbale possa essere verificato
rispetto ad esse — non come agenda, e non come elenco da inviare a qualcuno:

1. **Il corpo della risposta di errore** — un esempio per codice, esattamente
   come emesso. ⚠ Non è più un blocco (§23.4): serve a far tollerare al wrapper
   la forma d'errore, non a sbloccare lo storico.
2. **Una data da Fabrizio Paganelli ed Elisa Migliano** su quali campi Salesforce
   conserva. Il punto è loro dal 25 agosto senza una data; hanno l'elenco dal 31
   agosto e sono entrambi sul thread.
3. **Il token** — uno o due, ruota, si può ruotare prima del go-live.
4. **La data in cui `env=test` diventa pass-through**, e come ROMI ne viene
   informata.
5. **Il refuso `dascita`** — correggere o congelare.
6. **Rate limit, timeout e TTL della cache**, incluso come il pulsante di
   riverifica forza un aggiornamento.

⚠ **La questione societaria non è toccata da nulla di tutto ciò.** Un'integrazione
di Fase 1 dipende ancora dal fatto che Pienissimo Software Srl costruisca, ospiti
e mantenga un servizio, e il documento — che è loro — non dice chi ne possiede
l'uptime dopo la chiusura del progetto. **Leggere una specifica non equivale ad
avere un impegno.**

🔴 **Lo sviluppo della Fase 1 deve chiudersi il 10 settembre** — sette giorni
lavorativi da adesso, e i punti 1 e 2 sono ciò che la build aspetta.

🔴 **Il passo successivo è analizzare il verbale del 1 settembre**, non inviare
domande. Finché la registrazione e gli appunti Gemini non sono letti, nessuno sa
quali dei sei punti siano ancora aperti.

## 24. Aggiornamento 01/09/2026 (sera) — la call di follow-up, analizzata la sera stessa

L'indicazione con cui si chiudeva il §23 era di analizzare il verbale del
1 settembre prima di sollecitare qualsiasi cosa. **È stato fatto.** Appunti
Gemini, trascrizione integrale e registrazione sono stati letti tutti la sera del
1 settembre. La call è durata ~20 minuti dalle 10:02 CEST con Elena Spini, Aurel
Mrruku (ROMI), Andrea Parmeggiani (Pienissimo Software) ed Elisa Migliano.
Fabrizio Paganelli era invitato e viene interpellato due volte in riunione ma non
interviene mai; la sua presenza resta incerta.

### 24.1 🟢 La selezione dei campi è decisa, e la risposta è "tutti"

**Il #95 è risolto.** L'azione che Fabrizio Paganelli ed Elisa Migliano
detenevano **senza data dal 25 agosto** — per la quale tre sweep consecutivi
raccomandavano di sollecitare una data — è stata assolta in riunione. Aurel
Mrruku ha percorso il punto 6 della documentazione campo per campo e **tutti e
undici i campi sono stati presi**.

| Campo                                    | Destinazione                                                 |
| ---------------------------------------- | ------------------------------------------------------------ |
| `ragione_sociale`                        | `Account.Name`                                               |
| `indirizzo`, `citta`, `provincia`, `cap` | il blocco indirizzo di fatturazione standard                 |
| `pec`                                    | **un nuovo campo dedicato sull'Account**                     |
| `nome_legale_rappresentante`             | **un nuovo campo di testo sull'Account**                     |
| `codice_fiscale_legale_rappresentante`   | **un nuovo campo sull'Account**                              |
| `data_di_dascita_legale_rappresentante`  | **un nuovo campo sull'Account**, refuso della chiave incluso |
| `luogo_nascita_legale_rappresentante`    | **un nuovo campo sull'Account**                              |
| `indirizzo_legale_rappresentante`        | **un unico campo di testo**, non un indirizzo strutturato    |

Dentro quella decisione stanno due scelte di struttura:

- **Il legale rappresentante va sull'Account, non su un Contact.** Aurel Mrruku
  aveva proposto un record Contact tipizzato; Elisa Migliano ha deciso
  diversamente, perché il dato è _"fondamentale per la firma dei contratti"_. Lui
  ha accettato mettendo però a verbale una riserva: campi piatti sull'Account non
  conservano storico, e il cambio di un amministratore è un evento ordinario.
- **L'indirizzo della persona è un unico campo di testo.** Andrea Parmeggiani:
  _"non è importante che salviamo il CAP del legale rappresentante"_. Si noti
  l'asimmetria: l'indirizzo **aziendale** è strutturato, quello **personale** no.

🔴 **Questo sblocca la build della verifica P.IVA (#73) e insieme impegna sei
campi di lavoro non stimato** — creazione, layout e field-level security — a nove
giorni dalla fine dello sviluppo Fase 1 del 10 settembre.

### 24.2 🟢 La suddivisione degli ambienti è nata in questa call, e il token unico è deliberato

Aurel Mrruku ha proposto **due path distinti**, così che il test continuativo non
tocchi mai la produzione. Andrea Parmeggiani ha acconsentito seduta stante —
_"facciamo due path diversi"_ — e ha inviato i path definitivi **2,5 ore dopo**.
Quella è la v2 della documentazione, e chiude la domanda aperta nel §23: il
parametro `:env` è un **esito** di questa sessione, confermato e non più dedotto.

Sul token, la domanda del **#106** è stata posta esplicitamente e ha avuto
risposta:

> **Aurel Mrruku:** _"si può usare anche lo stesso token perché praticamente
> l'ambiente è lo stesso?"_ — **Andrea Parmeggiani:** _"sì, sì."_

**Due path, un token, per scelta.** La motivazione è coerente — i due ambienti
condividono il database — e trasforma il #106 da lacuna non notata in una
decisione presa consapevolmente da entrambe le parti. Assolve inoltre l'azione
sull'ambiente di test del 25 agosto nel modo più esplicito che questo progetto
otterrà. 🔴 Resta aperto, in forma più circoscritta: **la rotazione prima del
go-live**, nel presupposto che un valore inviato a sei indirizzi sia già
divulgato. Rotazione e scadenza non sono state discusse affatto.

Definiti anche: l'**ambiente di test è gratuito e senza limiti** (_"non ci sono
costi, possiamo fare chiamate a piacere"_), la **produzione ha configurazione
identica** salvo l'inoltro ad Anticipay, e l'**happy path è `200`**, confermato a
voce.

### 24.3 🔴 Anticipay copre solo aziende italiane — e questo risponde a un requisito

Andrea Parmeggiani, spontaneamente e di sfuggita:

> _"Diamo per scontato che la richiesta facciamo solo per aziende italiane perché
> Anticipay dà i dati solo per aziende italiane. Quindi la nazione non l'ho
> inserita perché è scontato che sia Italia, altrimenti torna sempre non
> trovato."_

Dunque `nazione` è **deliberatamente assente** dal payload, e **una P.IVA non
italiana restituisce sempre `404`** — lo stesso codice di un'azienda italiana
sconosciuta e, durante il periodo di test, lo stesso codice di una cache fredda.
**Tre significati distinti su un solo status code**, contro un protocollo
concordato che al `404` assegna un significato e una notifica.

⚠ `INT-18` recita _"Anticipay VAT check timing and **foreign-VAT handling**"_. La
parte sulle P.IVA estere non è rinviata alla fase 2 — **non è realizzabile
attraverso questa integrazione in nessuna fase**. Nessuno in riunione ha collegato
l'osservazione al requisito. Questo acuisce la contraddizione già registrata nel
§23: `INT-18` necessita ora di una correzione di **ambito** oltre che di **fase**,
ed entrambe sono modifiche a un documento firmato. Resta a Elena Spini sollevarla.

### 24.4 Ciò che la call non ha toccato

Quattro delle sei domande derivate nel §23 **non sono mai state poste**:

| Domanda                              | Dopo la call                                                     |
| ------------------------------------ | ---------------------------------------------------------------- |
| Il **body delle risposte di errore** | 🔴 ancora aperto — l'ultimo blocco tecnico alla build            |
| Quali campi, e con che data          | 🟢 chiusa — tutti e undici, sopra                                |
| Il token — uno o due                 | 🟢 chiusa — uno, deliberatamente                                 |
| La data in cui `env=test` inoltra    | 🔴 ancora aperta, mai menzionata                                 |
| Il refuso `dascita` (#105)           | 🔴 ancora aperto — e la sua via d'uscita si è chiusa             |
| Limiti di chiamata, timeout, TTL     | ⚠ a metà — il test è gratuito e illimitato; **la produzione no** |

**Sollecitare tre cose, non sei.** Riproporre le due chiuse costerebbe
credibilità.

Sul **#105**: la nota sosteneva che il refuso potesse chiudersi da sé se la data
di nascita fosse stata scartata. Viene memorizzata, e nessuno ha guardato i nomi
delle chiavi — quindi il punto resta, più urgente di quando è stato scritto.
Indicazione pratica nel frattempo: **sviluppare sulla chiave errata come
documentata, mantenendo corretto il nome del campo Salesforce**, così che una
correzione futura costi una riga di mappatura e non una rinomina in org.

### 24.5 🔴 La questione dei dati personali non è stata sollevata, e la decisione è andata in senso opposto

Il **#108** raccomandava di conservare il blocco aziendale e scartare quello
personale. La riunione ha portato tutti e cinque i campi del legale
rappresentante sull'Account.

⚠ **Non è un rifiuto.** La domanda non è mai stata posta nei venti minuti;
registrarla come "valutata e respinta" sarebbe falso.

🟢 **Un campo ha ora una finalità a verbale** — la prima che il record possieda.
Elisa Migliano: il legale rappresentante è _"fondamentale per la firma dei
contratti"_. Questo giustifica chiaramente **il nome**.

🔴 **Non giustifica gli altri quattro.** Firmare un contratto richiede di
identificare il firmatario; non è evidente perché richieda **data di nascita,
luogo di nascita, codice fiscale e indirizzo di residenza** del firmatario, e
nessuno di questi ha avuto una motivazione puntuale. Conservazione, base
giuridica, **field-level security** — i campi vanno sull'Account, letto
abitualmente dall'amministrazione Pienissimo, esattamente l'esposizione segnalata
dal #108 — e cancellazione non sono stati menzionati.

La richiesta rivista è piccola: **cinque minuti alla call sul data model**, una
frase di finalità per ogni campo personale, e un tempo di conservazione.

### 24.6 Novità emerse dalla call

- **#109 — il codice destinatario SDI.** Elisa Migliano ha chiesto se il
  middleware possa restituirlo: un **dodicesimo** campo, non presente nel
  contratto documentato. Ha detto lei stessa che non è critico (le fatture vanno
  via PEC), ma su Mexal c'è _"una valanga di clienti dove lo SDI non è
  valorizzato"_, il che ne fa un guadagno di qualità del dato sull'anagrafica
  as-is. ⚠ La prima impressione di Andrea Parmeggiani è che **non sia
  disponibile**. Non deve ritardare gli undici.
- **Una call sul data model, dovuta da Elena Spini, senza data.** L'ha chiesta
  esplicitamente — _"ancora non abbiamo ricevuto niente"_ — ed Elisa Migliano vi
  ha subito rinviato altro materiale, nominando il **tipo fatturazione
  elettronica**. È la sede naturale per il workbook dovuto da luglio e per il
  §24.5.
- 🔴 **Un'azione senza collocazione: spegnere la chiamata di test al go-live.**
  L'ha sollevata Aurel Mrruku stesso, poiché due configurazioni identiche
  rischiano di far partire lookup di produzione a pagamento dalla corsia di test.
  _"Lo mettiamo nei punti da tracciare."_ È tracciata nella nota di riunione e in
  nessun altro luogo.

### 24.7 L'anagrafica articoli si è mossa, e il materiale non è stato letto

Indipendentemente dalla call, **Fabrizio Paganelli ha inviato `Anagrafica
Articoli.xlsx` il 01/09 alle 14:04Z** a Elena Spini, Aurel Mrruku e Andrea Di
Cicco, per la sessione **2 settembre** _Follow-up Anagrafica Articoli_: un
estratto dell'anagrafica articoli **con i soli corsi**, più _"una ipotesi di
nuovi codici da gestire solo nei bundle"_ e _"un paio di domande"_ rivolte a ROMI
per un parere.

🟢 È il primo materiale lato cliente sul **#48** dal 26 agosto e il primo esito
tangibile della ricreazione dell'anagrafica (**#98**).

🔴 **Non è stato letto** — una scansione automatica non può aprire un allegato
Gmail — quindi non si conosce nulla oltre il corpo della mail: né il numero di
codici, né la convenzione, né se corrisponda allo schema gemello A/B che
Fabrizio Paganelli stesso aveva nominato, né quali siano le sue domande. ⚠ È un
**estratto**, e la formulazione non dice se si tratti dei codici **nuovi** o di
quelli **attuali** in revisione.

**È la terza volta che questa stessa lacuna costa una giornata**, dopo il payload
WooCommerce del 27 agosto e il PDF delle API del 31 agosto — entrambi i quali,
una volta aperti a mano, hanno prodotto scoperte che nessuna inferenza aveva
generato. **Serve prima della riunione del 2 settembre, non dopo.**

## 25. Aggiornamento 02/09/2026 — verifica sull'org UAT Pienissimo

> ⚠ **Questa sezione registra soltanto lo STATO DEL BUILD.** Supera le
> affermazioni delle sezioni precedenti su ciò che **esiste** nell'org. Non
> supera il record di ciò che è stato **concordato**: una decisione resta presa
> anche dove l'implementazione la contraddice.

Verifica in sola lettura sull'org **Pienissimo UAT** (`00DMA000004nMMr2AM`,
sandbox parziale, API 68.0) del **02/09/2026, 08:05–08:14Z**, confrontata con
`force-app/` su `DevMain` al commit `4a49376`. 165 componenti del repository
contro 1.072 componenti dell'org. Metodo: listing Metadata API su 20 tipi di
componente, Tooling `FieldDefinition`, `FieldPermissions`, `ObjectPermissions`,
`ApexCodeCoverageAggregate`, `ApexTestRunResult`, `FlowDefinitionView`,
`PermissionSetAssignment` e query aggregate mirate.

Supera il §22 e il §19 sullo stato del build.

### 25.1 🟢 Tutto ciò che è nel repository è deployato, e la collisione WooCommerce è risolta

**Tutti e 30 i componenti di progetto presenti in `force-app/` esistono
nell'org.** Nessuna divergenza "solo repository" sui metadati di progetto.

La collisione di rotta segnalata al §22 è **risolta su entrambi i lati**:

|                            | 31 agosto                                   | 2 settembre                    |
| -------------------------- | ------------------------------------------- | ------------------------------ |
| `WooCommerceOrderEndpoint` | nel repository, non deployata               | **rimossa da entrambi i lati** |
| `WoocommerceOrderService`  | deployata, **non** in controllo di versione | **deployata e committata**     |
| Rotte REST dichiarate      | 2 classi, 1 rotta                           | **1 classe, 1 rotta**          |

Il corpo della classe deployata è stato riletto e confrontato con il file
committato: normalizzando i fine riga, i due sono **identici**. La differenza di
848 caratteri corrisponde esattamente allo scarto CRLF/LF sulle ~848 righe del
file. Un deploy pulito ora pubblica la classe che è già in esecuzione.

⚠ È al sicuro dal _deploy_, non per il resto completa: **`INT-16` è ancora priva
di autenticazione**, quindi il token di header che ROMI deve fornire resta
l'unica autenticazione.

### 25.2 🔴 Gli undici campi Anticipay non sono costruiti

`OI-95` è stato chiuso il 1º settembre proprio perché questo lavoro potesse
partire. `Account` porta **tre** campi personalizzati — `Lead_Email__c`,
`Nome_Locale__c`, `Partita_IVA__c`. **Nessuna PEC, nessuno dei cinque campi del
legale rappresentante, nessun indirizzo del rappresentante.** Assenza dimostrata
con Tooling `FieldDefinition`, che non è filtrata dalla field-level security.

**Lo sviluppo di Fase 1 termina il 10 settembre.** I campi sono costruibili
oggi: non richiedono endpoint, token né altre risposte dal cliente. Ciò che è
bloccato è la chiamata e la gestione degli errori, non lo schema.

### 25.3 🔴 L'org non ha alcun Flow di progetto, e uno di essi non è mai stato versionato

Verificato in due modi indipendenti, perché un elenco vuoto non è una prova: la
lista `Flow` della Metadata API è vuota, e `FlowDefinitionView` restituisce
**79** flow, **nessuno dei quali privo di namespace**.

`Lead_Non_Risponde_Follow_Up` è stato aggiunto il 27 agosto ed eliminato il
31 agosto, con un messaggio di commit che lo dichiara: scelta deliberata e
**recuperabile da git**. Ma la verifica del 28 agosto registrava **due** Flow, e
`git log --all` dimostra che in questo repository è esistito **un solo** file di
flow. Il secondo era presente solo nell'org, ora non c'è più, e **nessun
documento superstite ne riporta il nome**.

Non risulta che sia andato perso nulla di valore. Il punto è che il progetto non
può saperlo: è la terza perdita "solo org" in sei giorni.

### 25.4 🔴 Due named credential esistono solo nell'org

`Anticipay` e `DocuSign` sono configurate nell'org e non esistono in **nessun
branch** di questo repository, così come i permission set `DocuSign`,
`Full_Permission` e `Sales_User`.

Una named credential è il luogo in cui risiedono l'endpoint e l'autenticazione.
Perderne una non produce errori di compilazione né segnalazioni di componente
mancante: la chiamata semplicemente fallisce a runtime. Un refresh della sandbox
porta via sia la credenziale sia l'unica traccia di come era configurata.

### 25.5 L'impianto di integrazione è invariato, e ora blocca un lavoro con una data

|                                         | 26 agosto | 2 settembre |
| --------------------------------------- | --------- | ----------- |
| Righe di `Integration_Configuration__c` | 0         | **0**       |
| Suoi permessi di oggetto                | 0         | **0**       |
| Righe di `Integration_Log__c`           | 0         | **21**      |
| Remote site setting                     | 0         | **0**       |

Le righe di log sono traffico reale, ma provengono dall'endpoint WooCommerce
**in ingresso**, che non usa questo impianto. **Nulla in uscita è mai stato
eseguito.** `Integration_Configuration__c` ha ancora zero permessi di oggetto:
nessun utente potrà leggerlo nemmeno quando esisterà una riga.

### 25.6 Copertura: il dato non è misurato, non è misurato a zero

`ApexCodeCoverageAggregate` riporta **0 coperte, 1.646 non coperte, 0%**, in
crescita dalle 1.571 del 31 agosto man mano che il codice arriva. Contro la
soglia del 75%, **nulla può andare in produzione: invariato e ancora
bloccante.**

Ma il dato è stato letto troppo alla lettera. **L'ultima esecuzione dei test
Apex in questo org è del 04/08/2026** — 10 metodi, **0 falliti** — mentre le
classi sono cambiate di continuo fino al 31 agosto. L'aggregato viene popolato
solo da un'esecuzione dei test e viene invalidato quando le classi vengono
ricompilate: lo 0% memorizzato non misura nulla del codice attuale.

**Tre classi di test di progetto sono deployate** e all'ultima esecuzione
registrata passavano. Questo non significa che la copertura sia adeguata — tre
classi di test contro 1.646 righe non raggiungono il 75%. Significa che **oggi
nessuno conosce il valore reale**. Nessun test è stato eseguito, scritto o
proposto.

### 25.7 🟢 L'accesso all'org è ripristinato, e 🔴 l'UAT resta inutilizzabile

Il blocco del 1º settembre non si ripresenta: la verifica si è autenticata e ha
completato l'inventario senza alcun errore di autenticazione, e Aurel Mrruku lo
ha confermato direttamente.

Ma **ogni permission set di progetto raggiunge esattamente un utente attivo** su
**8** utenti attivi, invariato dal 28 agosto. Gli utenti di business non possono
eseguire l'UAT.

### 25.8 Verificato inoltre

- **`Biglietto__c` è confermato assente.** Asset contiene **5** record, non 41:
  il set di 37 record **non è stato migrato**. Asset porta 8 campi
  personalizzati e un record type Ticket; la ricostruzione non è iniziata.
- 🟢 **`OrderItem.Tranche__c` è ora concesso** in lettura e scrittura a
  `Tranche_Management`, chiudendo il blocco del 26 agosto. **La propagazione
  resta non costruita**: 0 righe d'ordine su 18 portano una tranche.
- 🟢 **Il ciclo di vita dell'ordine è attivo e in uso** — `Incassato` su 12
  ordini su 15, e `Order` porta 3 campi personalizzati. Questo corregge il §19,
  che registrava lo stato ordine come standard e l'oggetto senza campi
  personalizzati.
- ⚠ **Record fermi su valori disattivati, ora su due oggetti**: 3 preventivi su
  10 (`Accepted` ×2, `Needs Review` ×1) e 3 ordini su 15 (`Activated` ×2,
  `Draft` ×1). Un record su un valore disattivato non può essere risalvato senza
  essere prima spostato.

### 25.9 Due difetti nel record stesso, entrambi corretti

**Il registro citava id di requisito inesistenti.** Il blocco dello stato del
build faceva riferimento a `QUO-01` (quattro volte) e `QUO-06`: fra i 154 id di
requisito non esiste alcun prefisso `QUO-`, l'area commerciale usa `SAL-`. Dove
il testo della voce nomina direttamente un requisito ora si cita `SAL-08` e
`SAL-09`; le voci che osservano la **macchina a stati** del preventivo portano
`state_machine: quote` e nessun riferimento, perché il registro non ha un id per
essa. La validazione stretta ora passa.

**L'inventario della verifica stessa riportava zero template email, e
sbagliava.** `listMetadata` della Metadata API non può enumerare i tipi
organizzati in cartelle senza che se ne indichi una: ha quindi restituito una
lista `EmailTemplate` vuota senza segnalare alcuna indisponibilità. Una query
SOQL dimostra che esistono **88** template, incluso `WooCommerce_Checkout_Link`
del progetto, attivo. L'affermazione del §19 secondo cui l'org aveva "zero …
EmailTemplate" si fondava su questo artefatto ed è **ritirata**.

> Un risultato vuoto restituito da uno strumento che non è in grado di enumerare
> ciò che si cerca non è un'assenza. È un silenzio.

## 26. Aggiornamento 02/09/2026 — l'endpoint Anticipay è cambiato, e ora funziona

La terza revisione della documentazione API in tre giorni, e la prima volta che
qualcosa su questa integrazione viene **dimostrato anziché letto**.

### 26.1 🟢 Cosa è successo, in due ore

| Ora (UTC)    | Evento                                                                                                                      |
| ------------ | --------------------------------------------------------------------------------------------------------------------------- |
| **08:21:59** | Aurel Mrruku segnala che l'host **non si risolve**: `HTTP/1.1 404 Not Found`, `Content-Type: text/html; charset=iso-8859-1` |
| **10:18:26** | Andrea Parmeggiani: _"Ho impostato un nuovo terzo livello: romi.pienissimo.com"_ — **v3** in allegato                       |
| **10:40:45** | Aurel Mrruku: _"Confermo che adesso funziona."_                                                                             |

Quindi **`integration.pienissimo.com`, l'host della v1 e della v2, non ha mai
funzionato.** Tutto ciò che è stato scritto su questa API prima di oggi si
basava su un documento che descriveva un endpoint inesistente. Il nuovo host è
**`romi.pienissimo.com`** ed è stato provato da ROMI.

Due ore dalla segnalazione alla correzione confermata. È la seconda volta che
questa controparte chiude qualcosa in una mattinata, e va registrato accanto ai
fallimenti.

### 26.2 La v3 cambia l'host e nient'altro

Verificato confrontando con un diff il testo estratto della v2 e della v3 — non
dedotto dal corpo della mail. **Differiscono due righe**, entrambe con
l'hostname. Tutto il resto è identico byte per byte, il che significa che quanto
segue **è sopravvissuto a una terza revisione senza modifiche**:

- il **refuso `data_di_dascita_legale_rappresentante`** (§23.7, OI-105) — tre
  revisioni, ancora lì, perché **nessuno l'ha chiesto**
- il **corpo della risposta di errore, del tutto assente** (§23.4, OI-107)
- la descrizione del `404` che nomina ancora **Salesforce** come sistema cercato
- **il bearer token** — la stessa stringa dal 31 agosto, ora inviata quattro volte

### 26.3 🔴 La raggiungibilità non è il contratto

Una chiamata confermata non è un'integrazione funzionante. **Nessuna lookup è
mai stata eseguita**: nessuno ha mai osservato un `200`, un `404` o un corpo di
errore. Ciò che è dimostrato è che l'hostname si risolve e il TLS termina. Tutto
ciò che riguarda il payload resta una lettura di un PDF.

### 26.4 🔴 L'host morto ha prodotto un rilievo che vale più della correzione

Il guasto che Aurel Mrruku ha incontrato a mano è esattamente quello che il
motore di callout di casa gestisce peggio.

Un `404` in HTML da un hostname sbagliato dà al `404` un **terzo significato**,
oltre a _P.IVA sconosciuta_ e _non in cache con `env=test`_:

| `404` perché                              | Corpo                                        | Distinguibile da           |
| ----------------------------------------- | -------------------------------------------- | -------------------------- |
| la P.IVA è davvero sconosciuta            | la forma d'errore dell'API (non documentata) | —                          |
| `env=test` e l'azienda non è in cache     | come sopra                                   | **nulla**                  |
| **l'endpoint è sbagliato o l'host è giù** | `text/html`                                  | **solo il `Content-Type`** |

Seguendolo dentro `API_Callout_Engine`: l'invio riesce, `Is_Error__c` non viene
mai impostato (§23.4 difetto 1), `deserializeResponse` prova a interpretare
**HTML come JSON**, lancia, e il `catch` ricostruisce la riga di log **senza
`Response_State__c`** (difetto 2). **Un endpoint completamente morto verrebbe
registrato come un errore di parsing Apex senza stato HTTP e senza flag di
errore** — qualcosa che somiglia a un bug di codice Salesforce, non a
un'interruzione.

Aurel Mrruku l'ha diagnosticato in pochi secondi perché era in un client di
posta. Attraverso il motore così com'è, sarebbe stato invisibile. **Questo alza
la priorità della correzione "controllare lo stato prima di deserializzare"**,
che finora era codice difensivo contro una forma che nessuno aveva visto.

### 26.5 ⚠ Il named credential `Anticipay` nell'org precede lo spostamento

La verifica org del 2 settembre (§25) ha trovato un named credential `Anticipay`
configurato nell'org e in **nessun branch di questo repository** — alle
**08:05–08:14Z**, cioè _prima_ che il nuovo host esistesse e _prima_ che Aurel
Mrruku avesse persino segnalato morto il vecchio.

È stato quindi creato contro l'unico hostname disponibile: quello che non ha mai
funzionato. **Con ogni probabilità contiene `integration.pienissimo.com`.**
Essendo solo nell'org non esiste diff, revisione o deploy che lo farebbe
emergere; fallisce semplicemente a runtime, con il `404` in HTML descritto sopra.

**Verificarlo in Setup prima di collegarci qualsiasi cosa**, e correggere l'host
nell'ambito del retrieve che il §25 già richiede. ⚠ Leggere solo l'endpoint — il
token non va copiato da nessuna parte.

### 26.6 Dove lascia la build

🔴 **Restano otto giorni al 10 settembre, e gli undici campi concordati il
1 settembre non sono ancora costruiti.** Il funzionamento dell'endpoint toglie
una scusa, non un blocco — la costruzione dei campi non ha mai avuto bisogno di
un endpoint o di un token. Resta il lavoro sbloccato più economico del progetto.

Due piccole richieste sono ormai in ritardo e vanno in **una sola** mail ad
Andrea Parmeggiani: **un esempio di ciascuna risposta di errore** e **il refuso
`dascita`** — correggere o congelare. Ha revisionato la documentazione tre volte
in tre giorni; non c'è motivo di pensare che una quarta sia difficile.

## 27. Aggiornamento 02/09/2026 (sera) — la sessione Anagrafica Articoli, analizzata dalla trascrizione

La sessione cliente del 2 settembre era stata annotata la mattina stessa dalle
sole note Gemini, e quella nota dichiarava già nella prima riga che l'analisi
completa restava da fare. **Il documento Gemini, con la trascrizione integrale di
1h16m37s, è diventato leggibile su Drive alle 10:36Z** ed è stato letto per
intero dallo sweep notturno. Questa sezione è ciò che la trascrizione aggiunge.

Presenti: **Elisa Migliano e Fabrizio Paganelli insieme nella stessa stanza** —
lui partecipa e non parla nella registrazione — con Andrea Di Cicco, Aurel
Mrruku ed Elena Spini, collegatasi qualche minuto dopo.

### 27.1 Le due domande con cui il cliente si è presentato

La mail del 1 settembre annunciava _"un paio di domande"_ che non erano né nella
mail né nel file, e il registro le portava come ignote. **Sono state poste a voce
all'inizio della call ed entrambe hanno avuto risposta.**

1. **_"vale la pena di impegnare un campo di mexal per solo 15 codici
   articolo?"_** — **No.** `Tipo biglietto` diventa un campo solo Salesforce,
   modificabile dai soli amministratori di sistema, e il menù dell'anagrafica
   prodotti deve essere visibile _"esclusivamente all'account
   amministrazione@pienissimo.com"_. Cade così anche la doppia codifica
   concordata il 26 agosto, che avrebbe compresso due classificazioni in un solo
   campo Mexal.
2. **_"prezzo di listino sui ci metto zero, dico bene?"_** — **No.** I codici
   solo-bundle mantengono il prezzo di listino reale; il prezzo specifico si
   definisce quando l'articolo viene agganciato al bundle. È lo stesso meccanismo
   chiesto dalla richiesta di modifica aperta `OI-93`, che risulta così allineata
   per la prima volta — anche se nessuno in riunione sembrava sapere che quella
   richiesta esistesse.

⚠ **Correzione di paternità.** Il file è arrivato dall'indirizzo di Fabrizio
Paganelli e il registro lo attribuiva a lui. Nella registrazione **Elisa Migliano
dice di averlo fatto lei**: _"questo qui è un file che ho fatto io a mano."_ È a
lei che vanno rivolte le domande sul contenuto.

🔴 **`Tipo biglietto` non ha alcun controllo e lo sanno entrambe le parti.** Aurel
Mrruku lo ha detto chiaramente — _"se metti su un prodotto una tipologia di
biglietto che non c'entra niente con quel prodotto, lì non ti posso aiutare"_ — e
la mitigazione concordata è il controllo degli accessi, non la logica. Circa 15
codici hanno un valore su un'anagrafica corsi di 40-50 righe, quindi una
ventina di aggiornamenti manuali l'anno.

### 27.2 Anticipay viene chiamato per ogni anagrafica, estere comprese

**È il ribaltamento della sezione.** La call del 1 settembre aveva stabilito che
Anticipay serve solo aziende italiane e che una partita IVA estera ritorna sempre
`404`; il §24 lo aveva letto come risposta negativa alla metà estera di `INT-18`.

Andrea Di Cicco aveva proposto l'economia — _"secondo me non la facciamo proprio
la chiamata se estera"_ — e Aurel Mrruku si era offerto di condizionare la
chiamata a un campo nazione. **Elisa Migliano ha argomentato per chiamare
sempre**, su un terreno che non riguarda affatto Anticipay:

> _"nelle partite IVA estere soprattutto ci sono dei caratteri speciali… a
> prescindere secondo me è bene che ci arrivi comunque una sorta di errore per
> controllare che non abbiano scritto cose inusuali."_

Le partite IVA le digitano i tutor a mano e alcune arrivano da form pubblici.
Quindi la chiamata è **anche un controllo di input**, e l'errore è il prodotto,
non un guasto. Concordato: _"quindi io lo farei sempre la chiamata verso
anticipay."_

**Il percorso d'errore è stato progettato in riunione**, e colma una lacuna
aperta dal 6 agosto — l'indirizzo di amministrazione che nessuno aveva fornito.
In caso di lookup fallito parte una mail ad `amministrazione@pienissimo.com`, con
il dettaglio che la rende utilizzabile, aggiunto da Aurel Mrruku: _"nella mail
mettiamo proprio il link del dato su salesforce, così se cliccate entrate e
controllate."_ L'anagrafica viene creata su Salesforce in ogni caso: Anticipay è
un controllo, mai un blocco.

🔴 **Due cose su cui questo si regge, e nessuna delle due esiste.**

Primo, **il corpo d'errore per un'azienda estera non è documentato.** Elena Spini
lo ha cercato durante la call e non lo ha trovato: _"la cosa estera in effetti
non c'è negli errori. Non so cosa può rispondere."_ Per Aurel Mrruku ricade nel
`404` generico, il che ne farebbe il **quarto** significato dello stesso codice
di stato, dopo _partita IVA sconosciuta_, _non in cache con `env=test`_ e
_hostname sbagliato_. È una deduzione, non un contratto.

Secondo, **la notifica non può scattare con il codice attuale.** `Is_Error__c`
non viene mai valorizzato su errore HTTP, quindi la mail concordata resterebbe
muta proprio sul `404` su cui è costruita: il difetto che il §23 registrava come
generico ha ora sopra di sé una funzionalità concordata con il cliente.

**La richiesta pendente ad Andrea Parmeggiani cambia quindi forma.** Non è più
"un esempio di ogni corpo d'errore": è _che cosa ritorna il middleware per una
partita IVA non italiana, e come si distingue da una partita IVA semplicemente
sconosciuta?_ Senza quella distinzione la mail non può dire quale dei due casi
sia successo e l'amministrazione deve aprirli tutti.

### 27.3 Il tracciato ordini Mexal, per iscritto per la prima volta

La seconda metà della call è Elisa Migliano che legge ad alta voce le proprie
schermate Mexal mentre Andrea Di Cicco mappa. Tutto ciò che era stato scritto
finora presupponeva un solo tipo di ordine; i tipi sono due.

| Regola                  | Servizi               | Libri                 |
| ----------------------- | --------------------- | --------------------- |
| **sigla**               | `OC`                  | **`BC`**              |
| **causale**             | 1 IT · 2 SM · 3 altro | 4 IT · 5 SM · 6 altro |
| **magazzino di uscita** | 1                     | 2                     |
| **costi ricavi**        | 3 (servizi)           | 1 (materie prime)     |
| **IVA**                 | esente, `E01`         | esente, `E10`         |

I libri non stanno mai nello stesso ordine dei servizi. `BC` è emerso tardi —
_"questa c'era sfuggita effettivamente"_ — e i valori del centro di costo sono
stati richiamati a memoria (_"se non ricordo male"_): entrambi vanno verificati
su un documento reale.

🔴 **Ogni riga ordine deve portare una `data di scadenza`, che è la scadenza della
tranche.** Andrea Di Cicco: _"è per le tranche."_ Elisa Migliano: _"oggi noi non
la gestiamo, però un domani andrà messa."_ La tranche smette così di essere un
concetto solo Salesforce ed entra nel tracciato ERP — comportamento nuovo su
**entrambi** i lati, concordato otto giorni prima della fine dello sviluppo di
Fase 1, e non stimato. Si noti che `OrderItem.Tranche__c` esiste, è deployato, e
**nessun Apex in repository lo scrive**.

🔴 **Nuovo: `OI-110`.** Elisa Migliano ha bisogno di `codice agente`, `zona` e
`classificatore rete` in testata ordine, e Andrea Di Cicco non li ha trovati nel
set di campi che la sua integrazione legge. I tre campi servono al calcolo delle
provvigioni: i tutor sono la rete vendita, tutti hanno accesso al CRM, alcuni
sono dipendenti e **due hanno un contratto di agenzia e vengono pagati a
provvigione**.

Sul lato cliente: la residenza fiscale è **derivata automaticamente dal codice
paese** su cinque valori, il che chiude `OI-97`; `tipo fattura elettronica` è il
valore B2B per le aziende italiane e vuoto per tutte le altre — **il vuoto è
stato verificato su un record reale, il codice B2B è stato ipotizzato**
(_"potrebbe essere S"_); la PEC guida la fatturazione elettronica; la valuta è
**solo Euro**, il che chiude l'incognita del 26 agosto su `valuta = 1`; e si usa
solo il listino 1.

`OI-109` si chiude per ritiro: Elisa Migliano ha lasciato cadere il codice
destinatario SDI — _"comunque non ci serve"_ — il giorno dopo averlo chiesto.

### 27.4 L'anagrafica clienti ottiene una serie di sessioni, chieste dal cliente

Lo ha sollevato Elisa Migliano, con il numero che ne fa un problema: l'anagrafica
clienti Zoho ha **150 campi**, e _"sono andata in confusione io da sola con me
stessa, su un'anagrafica che conosco."_ La sua proposta — call di mezz'ora, una
tabella alla volta, decidendo per ogni campo Zoho se serve su Salesforce — è
stata accettata.

**Tre sessioni con il cliente sono state fissate la mattina stessa**: `Data
Model` Parte 1 il **3 settembre alle 11:00**, Parte 2 il **4 settembre alle
16:00**, Parte 3 il **7 settembre alle 11:00**.

🟢 **E il materiale per prepararle è arrivato lo stesso pomeriggio.** Elisa
Migliano ha compilato il file condiviso di ROMI subito dopo la call — modifica su
Drive alle 14:05:38Z, mail di Fabrizio Paganelli _"Abbiamo aggiornata la tabella
condivisa. A domani"_ alle 14:06:38Z. `OI-24`, aperto dal 2 luglio e bloccante, è
in larga parte arrivato: elenchi dei campi Zoho per Lead, Account, Referente,
Opportunità, Offerta e Articoli, con il **foglio Account suddiviso in sezioni** —
`Dati Anagrafici`, `Dati Tecnici`, `LEGALE RAPPRESENTANTE`, `MEXAL`, `MEXAL -
DATI PER PROVVIGIONI`, `UTILIZZATO PER PERFORMANCE` e un ampio **`NON UTILIZZATO
O OBSOLETO`**, che è il cliente che dichiara campo per campo che cosa non
migrare.

🔴 **Restano vuoti: l'elenco campi Ordine, Utenti, Profili e il piano dei
caricamenti iniziali.** Il foglio `Flussi` porta solo F-1 (upsert anagrafiche
Salesforce → ERP, realtime, _"scatta alla prima opty won"_) e F-2 (ERP →
Salesforce, batch notturno); da F-3 a F-7 è vuoto, quindi ogni altra integrazione
ha una casella e nessun contenuto.

🔴 **Un foglio contraddice una decisione presa il giorno prima.** La sezione
`LEGALE RAPPRESENTANTE` mostra che la residenza del rappresentante è già
**suddivisa in via, città, provincia, CAP e paese** su Zoho, mentre la riunione
del 1 settembre ha deciso di modellarla su Account come **un unico campo di testo
libero**. Migrare un dato strutturato in uno non strutturato è una perdita
irreversibile. **Da sollevare alla Parte 1.**

⚠ **Il file è popolato con record reali** — un'azienda vera con partita IVA, PEC
e IBAN, un legale rappresentante con nome, codice fiscale, data e luogo di
nascita, un lead e un contatto con nome e cognome. Qui si registra che esiste;
nulla di quel contenuto è riprodotto, e nulla può esserlo.

### 27.5 Il calendario che nessuno ha sovrapposto al piano

Elena Spini, mentre si fissavano le date: _"noi dal 9 all'11 siamo a un evento
aziendale, quindi 9 10 11 anche noi non ci saremo."_

🔴 **Lo sviluppo di Fase 1 dovrebbe finire il 10 settembre, dentro quell'evento.**
Nessuno in riunione ha collegato le due cose, la data non è stata rinegoziata e
il piano di progetto non è stato nominato. Da stasera restano **quattro giorni
lavorativi**, tre dei quali con una sessione cliente — a fronte degli undici
campi Anticipay (non costruiti), della build Asset da zero (non iniziata), di
tutto il lato Salesforce di WooCommerce (non iniziato), del modello campagne
padre/figlio (non costruito), del resto delle tranche e ora del tracciato ordini
concordato oggi.

Elisa Migliano è inoltre indisponibile il **17 settembre dalle 09:00 alle 13:00**.

### 27.6 Una cosa fuori dalla riunione

🔴 **Nessuno ha confermato che Pienissimo abbia DocuSign.** Aurel Mrruku lo ha
chiesto direttamente a Elena Spini lo stesso pomeriggio: _"hanno già un contratto
con loro?"_ La risposta separa la volontà dal contratto, e solo la volontà è
acquisita — _"si DocuSign per la firma del preventivo lo vogliono"_ … _"richiedo
conferma, ma mi aspetto di sì."_ La sandbox per sviluppatori è gratuita; il
tenant di produzione richiede un accordo commerciale firmato, il go-live è il
6 ottobre, e un acquisto di licenze era stato dichiarato per telefono a luglio e
mai più confermato. `BIG-13` è ancora `open` nel registro, e in org esiste già
una named credential `DocuSign` presente **solo in org**: qualcosa è collegato a
un account che nessuno sa nominare. Nuova riga `OI-111`.

## 28. Aggiornamento 03/09/2026 — Data Model Parte 1, e una community arrivata da sé

Il 3 settembre sono successe due cose scollegate. La prima era pianificata; la
seconda non era in nessun tracker.

### 28.1 La sessione

**`[ROMI-PIENISSIMO] - Data Model: Parte 1`, con il cliente, 10:59 CEST, fissata
per un'ora e durata 2h08m.** Presenti: Elena Spini, Aurel Mrruku, Andrea Di
Cicco, Elisa Migliano, Fabrizio Paganelli. Sabatino Rinaldi era invitato come
opzionale e non ha partecipato. Analizzata dalla trascrizione integrale: quindici
decisioni registrate come concordate, una formalmente rinviata, sedici azioni in
uscita.

È la prima delle tre sessioni chieste da Elisa Migliano dopo aver detto di
essersi confusa su un'anagrafica che conosce — _"sono andata in confusione io da
sola con me stessa"_ — e ha coperto **l'oggetto Account e nient'altro**.

### 28.2 Chi possiede l'anagrafica clienti, e da quando

La cosa più grande decisa dalla sessione, e non era nel record:

1. **Salesforce crea l'anagrafica** e la porta su Mexal **immediatamente prima
   della creazione dell'ordine**.
2. **Da quel momento è Mexal a possederla.** Le modifiche successive si fanno
   solo su Mexal.
3. **Un batch notturno le restituisce a Salesforce** — l'`F-2` del cliente, il
   _"get notturno"_ di Aurel Mrruku. **Non esiste**: nuova riga `OI-116`.
4. **Salesforce blocca i propri campi amministrativi e contabili** quando
   `Codice Cliente Mexal` è valorizzato, modificabili solo dall'amministrazione,
   con una regola di validazione. **Nemmeno questo esiste**: nuova riga `OI-117`.

I campi commerciali restano fuori dal blocco. L'ora spesa dalla sessione a
smistare 150 campi in **Dati Commerciali / Dati Tecnici / MEXAL / MEXAL - DATI
PER PROVVIGIONI** non era riordino: quelle sezioni **sono** il confine del blocco.

### 28.3 I campi provvigionali, risolti dalla direzione opposta

`OI-110` chiedeva perché `codice agente`, `zona` e `classificatore rete` non si
trovassero nella chiamata ordini di Mexal. Non devono arrivare da lì.

**Sono ereditati dall'utente Salesforce — il tutor — assegnato all'anagrafica.**
Fabrizio Paganelli ha mostrato dal vivo il comportamento attuale: cambiando il
proprietario dell'account, tutti e tre seguono. **Sull'ordine si congelano**,
perché la provvigione spetta a chi teneva il cliente quando l'ordine è stato
accettato — _"tu puoi cambiare l'agente a livello di account, ma a livello di
ordine deve rimanere quello precedente,"_ confermato in riunione.

**Il resto lo riconcilia Mexal da sé.** Ricevendo un ordine con agente diverso
dalla propria anagrafica, riscrive l'anagrafica e restituisce l'abbinamento sul
flusso notturno. Aurel Mrruku ha chiesto se Salesforce dovesse notificare
qualcosa; la risposta è stata no.

🔴 Di `OI-110` resta una domanda sola, non due: **se la chiamata di creazione
ordine di Mexal possa portare i tre campi sul filo.** L'aggiornamento JSON e
l'invio di prova di Andrea Di Cicco, dovuti dal 2 settembre, non sono comparsi su
alcuna fonte.

### 28.4 Continuità della ragione sociale

Tre meccanismi, concordati, nessuno costruito (`OI-118`): un **inner lookup** su
Account etichettato **`Azienda Precedente`** che risale **cinque** predecessori;
**History Tracking** sui campi critici entro il limite Salesforce di **10 campi**;
e il codice del predecessore passato al **`codice alternativo`** di Mexal.

🔴 **Percorrere non è aggregare.** Un lookup profondo cinque permette a una
persona di risalire; non fa sommare a un report gli ordini dei predecessori, e i
roll-up non attraversano questo tipo di lookup. Fabrizio Paganelli ha chiesto
statistiche.

### 28.5 La passata campo per campo

**Rinominati** — `codice cliente esterno` → **`Codice Cliente Mexal`**;
`Ultima Verifica Credit Safe` → **`Ultima Verifica Anticipay`** (⚠ **Credit Safe
era il fornitore di verifica P.IVA precedente**, mai nominato prima nel record).

**Aggiunti** — `Azienda obsoleta`; **`Azienda Test`**, perché le prove di vendita
interne siano escluse dalle statistiche commerciali; i tre campi ATECO, la cui
fonte è `OI-112`.

**Eliminati** — email marketing e telefono commerciale a livello azienda
(entrambi gestiti sul contatto; il telefono amministrativo resta e diventa
obbligatorio); `Livello`; `Stato cliente`; i campi RID e quelli legacy della
firma contratti; e **l'intero blocco del legale rappresentante**, che è la cosa
migliore capitata a `OI-95`: Fabrizio Paganelli _"per me li potete eliminare
tutti"_, Aurel Mrruku _"Li toglierei tutte in base a quello che ci restituisce.
Faccio io il mapping."_ La lista campi Salesforce diventa una conseguenza della
risposta reale di Anticipay invece di una lista concordata da un PDF.

**Spostati** — `Tipologia Attività` lascia l'anagrafica per il **Preventivo**
come picklist non restrittiva; Elisa Migliano deve i valori (`OI-115`).

**Mantenuti deliberatamente** — l'**SDI**, che Fabrizio Paganelli vuole
alimentato in previsione di un cambio normativo anche se tra San Marino e Italia
si usa la PEC. ⚠ **`OI-109` registrava l'SDI come ritirato il 2 settembre**,
perché Elisa Migliano non ne aveva bisogno _da Anticipay_. Qui lo stesso campo è
mantenuto e alimentato _da Mexal_. Due persone, ragioni opposte, 24 ore di
distanza, nessuna delle due al corrente dell'altra.

**Rinviati** — se Mexal richieda sia l'indirizzo di fatturazione sia quello di
spedizione (`OI-113`), unico rinvio formale della sessione; e se lo
`Stato Azienda` RFM vada migrato (`OI-114`).

### 28.6 Una decisione di sistema presa di passaggio

🔴 **Tutte le label e tutti gli stati su Salesforce saranno tradotti in
italiano** — offerte e ordini inclusi. Registrata come concordata da tutti i
partecipanti. Tocca ogni layout, picklist e state machine già costruita, e
**nella sessione nessuno l'ha stimata.**

### 28.7 Ciò che la sessione non ha raggiunto

🔴 La **tabella Lead è stata saltata deliberatamente** perché Sabatino Rinaldi
possa esserci, e **Utenti, Profili, la lista campi Ordine e il piano di
caricamento iniziale non sono stati aperti affatto** — le stesse quattro lacune
che `OI-24` registrava il 2 settembre. **Due ore hanno prodotto un oggetto.**
Parte 2 (4 settembre, 16:00) e Parte 3 (7 settembre, 11:00) hanno un'ora ciascuna
per tutto il resto, più una sessione Lead che richiede un partecipante che non
sta partecipando.

🟢 Elena Spini ha eseguito le proprie azioni sul template entro quattro minuti: il
workbook condiviso è stato modificato alle 11:11:04Z. Il blocco `NON UTILIZZATO O
OBSOLETO` non c'è più e il foglio Account porta ora le sezioni, le rinomine e le
aggiunte concordate in riunione.

### 28.8 Un'intera community Experience Cloud mergiata lo stesso pomeriggio

**PR #31, branch `DevMain_RexhinaPien`, aperta da Rexhina Hysi alle 14:21Z e
mergiata su `DevMain` da Aurel Mrruku alle 15:02:59Z — 41 minuti dopo. 82 file,
+4.402 righe.** Contiene un sito Experience `Landing Page`, la sua network e il
suo profilo, un experience bundle da 67 file e due LWC con i relativi controller
Apex: **`participantRegistrationPage`** / `ParticipantRegistrationController`
(576 righe) e **`quoteAcceptancePage`** / `QuoteAcceptanceController` (268
righe). È stata pubblicata sulla sandbox UAT Pienissimo alle 13:48Z e di nuovo
alle 14:10Z — **prima del merge**.

🟢 **Costruisce `OI-78` e `OI-68` su un'unica superficie condivisa**, il che
risponde alla domanda che entrambe le righe lasciavano aperta: sì, la pagina
partecipanti e la pagina preventivi sono lo stesso sito.

🟢 **La pagina preventivi usa il ciclo di vita concordato** — `In Trattativa` e
`In Attesa Accettazione` azionabili, `Accettato` / `Rifiutato` come esiti. È la
prima volta che il codice costruito rispecchia ciò per cui `OI-59` ha insistito.
⚠ È codice, non configurazione: se la picklist in org non ha ancora quei valori,
il controller fallisce a runtime.

🔴 **`OI-86` ha una risposta nella build e resta aperta nel record.** La domanda
era community Salesforce o landing page della piattaforma di marketing; la call
decisiva con Rebecca Marmo non è mai stata fissata oltre _"dopo il 17 agosto"_;
nessuna sessione l'ha verbalizzato e la PR non ha descrizione. A una
sviluppatrice è stato detto di lavorare sulla _"community di Pienissimo"_ in un
DM Slack il 2 settembre e la community è stata mergiata il giorno dopo. **Una
build è prova di cosa è successo, non registrazione di una decisione** — e
Rebecca Marmo non è stata informata.

🔴 **La pagina preventivi salta del tutto DocuSign.** Il flusso concordato è
accetto → DocuSign → alla firma il preventivo cambia stato e l'ordine viene
generato. Il `submitAction` costruito imposta `Quote.Status` al click; non c'è
envelope e non c'è generazione ordine. È arrivata il giorno dopo che `OI-111`
registrava che nessuno ha confermato che il cliente possieda DocuSign, e **nulla
da nessuna parte collega le due cose** — è altrettanto compatibile con un primo
passaggio che non è arrivato alla firma. **Chiedere, invece di inferire.**

🔴 **Nessuna delle due pagine ha autenticazione applicativa.** Entrambi i
controller sono `without sharing`; il `submitAction` della pagina preventivi
accetta un **id preventivo** nudo e scrive, e `loadPage` e `findContact` della
pagina partecipanti accettano **id account e id campagna** nudi. Tutto il
controllo di accesso è che gli id siano parsabili e i record esistano. Gli id
Salesforce non sono segreti — questo progetto li spedisce deliberatamente, nel
link di marketing e nel link di checkout WooCommerce. **Terza occorrenza dello
stesso pattern**, dopo l'endpoint WooCommerce non autenticato di `INT-16` e il
link di checkout che porta l'id opportunità in chiaro. Conviene risolverlo una
volta sola con un token firmato e con scadenza, invece che tre.

⚠ **+844 righe Apex non coperte in un giorno**, su un deficit misurato l'ultima
volta a 1.571 righe e zero coperte. Registrato perché i dati di copertura sono il
brief per la suite di test; **non si agisce**, secondo l'istruzione permanente per
cui la suite si scrive una volta sola, come attività a sé, prima del deploy in
produzione.

### 28.9 Due fatti di calendario

⚠ **L'evento aziendale ROMI del 9–11 settembre è ora confermato per iscritto.**
Gianpaolo Motta, scrivendo a un contatto esterno su tutt'altro tema: _"(da
mercoledì a venerdì saremo out)"_. **Lo sviluppo di Fase 1 finisce il 10
settembre**, dentro quella finestra.

⚠ **Elena Spini è assente il 14 e il 15 settembre.** Ha spostato il follow-up
interno del 14 a **giovedì 17 settembre, 14:15–15:15 CEST**, allungando lo slot
ricorrente a un'ora perché _"andiamo sempre lunghi"_. Tra il 9 e il 17 settembre
c'è **un solo giorno lavorativo** con il team al completo.

### 28.10 Altre annotazioni

⚠ **Il My Domain di produzione `pienissimo.my.salesforce.com` è predisposto e
"pronto per il deploy"** (notifica Salesforce, 08:06Z). Non è stato deployato. È
il primo movimento sull'org di produzione nel record.

⚠ **`Flows & Objects.drawio` si è mosso per la quinta volta** alle 09:20:01Z,
circa 100 minuti prima della sessione — quindi probabilmente in preparazione.
**Non è stato decodificato**: il lettore testuale di Drive non rende quel
formato, e ogni decodifica precedente è stata fatta a mano dall'XML. Conviene
farla prima di Parte 2.

⚠ **Il canvas Slack è ormai indietro di otto sessioni cliente** — riletto
direttamente in questo giro, la voce più recente è ancora quella del 20 agosto.

## 29. Aggiornamento 04/09/2026 — Data Model Parte 2, una tabella edizioni che nasce vuota, e due record sbagliati

Il 4 settembre sono successe quattro cose e solo una è arrivata tramite un
messaggio. La sessione è stata analizzata dalla trascrizione integrale; tutto il
resto viene dal repository, da un file Postman e da una notifica Notion.

### 29.1 Data Model Parte 2 — l'anagrafica contatti, chiusa dentro la sua ora

Sessione cliente, **16:04 CEST, 1h01m33s**. Presenti: Elena Spini, Aurel Mrruku,
Andrea Di Cicco, Elisa Migliano. A differenza della Parte 1, che aveva sforato
del 108%, è rimasta nello slot e ha completato quanto aperto —
[il verbale](../notes/meetings/2026-09-04%20Data%20Model%20Parte%202.md).

**L'indirizzo di spedizione diventa uno specchio nascosto della fatturazione.**
Entrambi i set esistono nel data model, quello di spedizione è popolato
automaticamente con i valori di fatturazione, nascosto nelle schermate
Salesforce, ed entrambi sono passati a Mexal. La motivazione dichiarata è
impedire che Mexal rifiuti un ordine per un indirizzo mancante.

È una soluzione adottata **prima che `#113` avesse risposta**, e vale la pena
essere precisi su cosa compra e cosa costa. Toglie otto campi dal percorso
critico, il che è un sollievo reale a quattro giorni lavorativi dalla scadenza di
Fase 1. Ma se Mexal richiede davvero un indirizzo di spedizione _distinto_ per
qualche cliente, un indirizzo di fatturazione specchiato è un **valore sbagliato
anziché mancante** — e un indirizzo sbagliato che supera la validazione è peggio
di un rifiuto, perché nulla lo segnala. Il guasto si sposta dalla creazione
dell'ordine alla consegna.

**I contatti hanno una picklist di ruolo invece di record duplicati** —
`commerciale`, `amministrativo`, `amministrativo e commerciale` — e la
distinzione pesa, perché **i contatti commerciali sono i destinatari dei
biglietti**. 🔴 Il workbook del cliente, salvato alle 15:03:03Z **durante la
stessa call**, indica come terzo valore `Piattaforma`. Due su tre coincidono;
quello che differisce è proprio il valore combinato che fa funzionare l'intero
disegno (`#120`).

**Il referente diventa modificabile dentro il preventivo**, con un flag
`contatto principale` che si disattiva da solo — il caso di Aurel Mrruku erano
catene e franchising in cui ogni sede fa capo a un referente diverso.

**Cinque campi escono dal Contatto**: `Origine lead`, `Telefono abitazione`,
`Segreteria`, `Tipologia attività` e `Contatto obsoleto`. ⚠ L'eliminazione di
`Tipologia attività` riguarda il campo sul **Contatto** e **non** annulla `#115`,
che sposta il campo di Account sul preventivo. Il nome compare ora su tre oggetti
ed è stato deciso in modo diverso su ciascuno.

**`#112` è risolto, e la risposta è sì.** Elisa Migliano si è rivolta
direttamente ad Andrea Parmeggiani invece di attendere la mail in coda: Anticipay
restituirà il **codice ATECO, la sua descrizione e il codice fiscale**, nella
stessa chiamata. La risposta documentata a undici campi è quindi incompleta — la
seconda volta che la documentazione è incompleta anziché sbagliata. ⚠ **Le due
mail che lo confermano non sono nella casella analizzata**, quindi il punto
poggia sul verbale e chi mapperà la risposta dovrà ritrovarle.

**DocuSign si è mosso, verbalmente.** Elena Spini: _"comunque tutto confermato…
ha detto che Massimo settimana prossima ci fa sapere."_ Il ritardo è attribuito
al team commerciale DocuSign in ferie e non al silenzio del cliente, e per la
prima volta c'è un contatto con un nome. Nulla è messo per iscritto, e la
finestra si stringe: il tour del cliente inizia martedì 8 settembre e Sabatino
Rinaldi non risponde più al telefono.

🔴 **Il calendario non coincide con quanto deciso in riunione.** Il gruppo ha
concordato di spostare a martedì. Ciò che è stato prenotato è una **nuova
`Parte 4`** (mar 8 set 12:00–13:00) mentre la **`Parte 3` resta lunedì 7 set
11:00, con Andrea Di Cicco invitato a uno slot in cui ha detto di non poter
esserci.** Nessuna cancellazione su alcuna fonte. Entrambe le letture sono
coerenti — un'ora il lunedì con partecipanti ridotti è esattamente ciò che Elena
Spini aveva proposto per prima — e un messaggio risolve. Contro la scadenza del
10 settembre, la differenza è uno dei quattro giorni lavorativi rimasti.

🔴 **Le stesse quattro lacune sopravvivono alla terza sessione**: Utenti,
Profili, il piano di caricamento iniziale e la mappatura campi dell'Ordine. Il
foglio Ordine ha guadagnato un requisito — _"Codice Agente, Classificatore Rete,
Codice Zona"_ (`#110`) — ma nessuna mappatura. Nemmeno la tabella Lead è stata
aperta, e Sabatino Rinaldi, per il quale era stata rinviata, non è disponibile da
martedì.

### 29.2 La tabella di mappatura edizione è stata rilasciata, ed è vuota

**La PR #34 costruisce `Mappatura_Edizione__c`** —
[`#96`](../notes/objects/The%20Mappatura%20Edizione%20object.md), e fedelmente.
Tutte e tre le proprietà che il record segnalava come facili da sbagliare sono
rispettate: la risoluzione è **per riga d'ordine e per componente di bundle**
(il caso che il 26 agosto ha fatto cadere la regola della singola campagna figlia
attiva), le finestre si confrontano con `Order.EffectiveDate`, e la _colonna G_
esiste come `Data_Evento__c`, con la sua funzione scritta nella descrizione del
campo.

🟢 **Sono state costruite due cose che nessuno aveva specificato, ed entrambe
sono migliorie.** La chiave prodotto è una **lookup a `Product2`** anziché un
codice articolo testuale, quindi non può divergere dall'anagrafica né essere
rotta dal rischio di normalizzazione dei codici. E le **finestre attive
sovrapposte sono rifiutate** da un trigger before-save, con una sola query
limitata — senza il quale l'edizione di una riga d'ordine sarebbe ambigua.
Nessuna delle due era stata chiesta.

🟢 **Con essa sono arrivati i record type Campagna `Campagna_Padre` e
`Campagna_Figlio`**, con regole di validazione — la prima volta che il modello
padre/figlio esiste come metadato e non come nota di design.

🔴 **Ma `assignCampaigns` solleva un'eccezione invece di degradare**, e gira
quando un Ordine passa a **`Incassato`** — stato in cui al check del 2 settembre
si trovavano già 12 ordini su 15. Quindi un prodotto non mappato che genera
biglietti non blocca la creazione dell'ordine; **blocca il passaggio a
`Incassato`, annullando l'aggiornamento**. La tabella si mantiene a mano, non ha
righe in source control, e **nessuno è stato incaricato di popolarla** (`#121`).
Va inoltre sequenziata con `#98`, perché ricreare i ~1000 articoli Mexal
orfanerebbe le righe inserite prima.

### 29.3 Un `git diff` ha trovato due record sbagliati da due sweep

Entrambi corretti il **2 settembre** nel commit `9b38d1a`, ed entrambi già
presenti in `DevMain` al commit della trace del 3 settembre.

✅ **I tre difetti di codice di `#107` sono tutti corretti.** `Is_Error__c` è ora
impostato dallo stato HTTP sul percorso di successo; `Response_State__c` è
impostato **prima** della deserializzazione e il `catch` riusa la stessa riga di
log, quindi lo stato sopravvive a un errore di parsing; e un corpo non-JSON — il
`404` HTML da un hostname sbagliato — esce con un log pulito invece di sollevare
un'eccezione. Resta solo la metà lato cliente: i corpi di errore sono ancora
dovuti e nessuna lookup è mai stata eseguita.

✅ **Il rischio sul mancato build dei campi Anticipay è risolto.** `Account` ha
**dieci** campi custom, tra cui `PEC__c` e tutti e cinque i campi del legale
rappresentante — esattamente il disegno di `#95`. L'org check che ha aperto il
rischio è girato alle 08:05–08:14Z del 2 settembre, **ore prima del commit**: era
corretto quando è stato preso e vecchio entro sera.

⚠ **La lezione di metodo è quella del 3 settembre vista dall'altro lato.** Quel
giro aveva concluso che una pull request è una fonte. Questo aggiunge: **un org
check è la fotografia di un ramo in movimento**, e un `git diff` rispetto al
watermark precedente avrebbe trovato entrambi i casi con un solo comando.

### 29.4 L'endpoint WooCommerce esiste, e con lui due credenziali in giro

Anita Aga ha inviato ad Aurel Mrruku una collection Postman via mail (16:23,
16:37 CEST) e via DM Slack (17:08), con una chiamata funzionante verso la rotta
Apex REST in ingresso.

🟢 **L'autenticazione è più solida di quanto il record temesse** — **OAuth 2.0
JWT bearer**, un'assertion firmata scambiata all'endpoint token di Salesforce per
una sessione usata come bearer, non il segreto statico condiviso contro cui
`INT-16` mette in guardia.

🔴 **A Sabatino Rinaldi non sono stati consegnati né l'endpoint né la
credenziale.** Il suo lato è pronto dal 27 agosto e i test di integrazione erano
fissati per la settimana del 31 agosto (`#102`).

🔴 **Entrambe le credenziali sono circolate in chiaro su due sistemi, e la
scadenza dell'assertion JWT è a circa sessant'anni** — di fatto una credenziale
permanente per un utente di integrazione su UAT
([il rischio](../notes/risks/Risk%20-%20Salesforce%20integration%20credentials%20were%20circulated%20in%20plaintext.md)).
Vanno ruotate, e il pattern non va portato in produzione — che è più vicina di
prima, dato che `pienissimo.my.salesforce.com` è stato predisposto il 3
settembre.

⚠ `INT-16` **non** è chiuso da questo. L'autenticazione di piattaforma è una
garanzia diversa dalla classe che verifica il proprio chiamante, e in questo giro
l'org non è stata aperta.

### 29.5 Tre cose minori

⚠ **La mail di errore Anticipay è costruita ed è indirizzata allo sviluppatore.**
`AnticipayErrorNotificationService` fa esattamente quanto concordato — filtra le
righe di log su `Is_Error__c` e invia — ma a un **indirizzo ROMI cablato nel
codice**, mentre il destinatario concordato è `amministrazione@pienissimo.com`
con un link al record (`#119`). Sembra un segnaposto ed è in merge senza alcuna
marcatura.

⚠ **Un indirizzo Gmail esterno ha chiesto accesso alla pagina Notion di stato
interna**, e la richiesta è senza risposta (`#122`). Quella pagina nomina persone
e contiene linguaggio interno sui rischi; `site/` è la superficie sanificata.
L'identità è sconosciuta al record e non va dedotta dal nome.

⚠ **`#tproj-pienissimo` ha rotto una settimana di silenzio, ripetendosi quasi
del tutto.** Elena Spini ha pubblicato uno status alle 19:48 CEST — ma il suo
**blocco red flag è copiato alla lettera dal 28 agosto e da cinque post
precedenti**, quindi la disputa sul perimetro di fase 2 che descrive **non** è un
movimento nuovo. L'unica novità è che le sessioni data model sono l'attività
corrente e che **Sabatino Rinaldi non risponde più al telefono** perché il
cliente è impegnato con un evento. Il canvas è invariato e ora è indietro di
**nove sessioni cliente**.

---

## 30. Aggiornamento 07/09/2026 — tre sessioni, un go-live contestato e la Fase 2 accantonata

Il 7 settembre si sono tenute tre sessioni Pienissimo: `[PIENISSIMO]- Interna
Flussi MKT` (interna ROMI, 10:00 CEST), `[ROMI-PIENISSIMO] - Data Model: Parte 3`
(con il cliente, 11:06 CEST) e `[PIENISSIMO] - Follow-up Interno` (interna ROMI,
17:01 CEST). Le prime due sono state analizzate sulle trascrizioni complete; la
terza non ha trascrizione ed è letta dagli appunti Gemini.

### 30.1 Il go-live si sposta al 21 settembre, in una stanza senza il cliente

Il follow-up interno ha concordato, sotto `Concordato`, **go-live 21 settembre
2026 con approvazione entro il 13 settembre**, con il rilascio in produzione
precedente al go-live.

🔴 **Tutti i documenti che governano questo progetto dicono 6 ottobre 2026** —
`CTX-02` in entrambi i testi, entrambe le tabelle delle milestone, la definizione
di priorità `M`, la regola di escalation alla Fase 2 e il §10.1 qui sopra. Il 21
settembre è **quindici giorni prima**, eppure la sessione lo descrive come uno
_slittamento_ che **aggiunge** settimane di sviluppo e test, cosa che ha senso
solo rispetto a un piano il cui go-live era anteriore al 21 settembre e che **non
è in questo repository**.

O il piano interno ROMI è divergente dai requisiti firmati, o la data è stata
davvero anticipata. Le due letture hanno conseguenze opposte e le note non le
distinguono. **Nulla è stato modificato nel registro**: `REQUISITI.it.md` è il
testo presentato per la firma, e nessuna fonte mostra che a Pienissimo sia stato
chiesto. La voce **#124** porta il conflitto.

Collide con la scadenza di sviluppo Fase 1 del 10 settembre che cade dentro un
offsite **9-12 settembre** (quattro giorni, da mercoledì a sabato mattina, come
descritto in questa sessione), con l'assenza di Elena Spini il 14-15 settembre,
con la finestra di mappatura edizioni collocata "immediatamente prima del
go-live" (#121), con la suite di test Apex non pianificata, e con le sessioni
dimostrative al cliente organizzate **dal 24 settembre** — dopo il go-live
proposto.

### 30.2 La Fase 2 è accantonata, e ci si sta rimandando dentro del lavoro

**La Fase 2 è trattenuta fino a conferma di pagamento da parte del cliente.**
Elena Spini ha ribadito l'obiettivo di farla quotare per coprire il fuori
perimetro accumulato. È il primo movimento sulla disputa Fase 2 dal 24 luglio, ed
è una **posizione ROMI, non una risposta del cliente** — Daniela Morgese non è
ancora stata contattata (#83).

🔴 **Nella stessa sessione la correzione dello scadenzario Mexal è stata rimandata
alla Fase 2.** Fabrizio Paganelli aveva chiesto che lo stato degli asset seguisse
le fatture non pagate e che incassi ed errori sulle tranche fossero correggibili;
Andrea Di Cicco l'ha valutata come richiedente una sequenza di chiamate che
cancellano e ricreano ordini e fatture. Quindi perimetro rivolto al cliente si è
spostato in una fase senza quotazione, senza data e senza pagamento, e le note non
collegano le due decisioni.

La sessione si è anche aperta sul **ritardo accumulato**, attribuito al carico di
lavoro e a requisiti di marketing imprevisti — il pulsante di rinuncia è citato
come esempio — con Aurel Mrruku che ha sollevato il fatto che i requisiti
continuano a cambiare e Andrea Di Cicco che ha proposto di **preallertare
Gianpaolo Motta**.

### 30.3 Sei decisioni Mexal che rendono realizzabile l'integrazione

- **Le coordinate in header sono statiche**: `azienda = PE`, `anno = 2025`,
  impostate nel codice. L'autorizzazione è basic — una coppia utente e password in
  base64. 🔴 **`anno = 2025` è cablato contro un go-live 2026 e nessuno l'ha
  rilevato.**
- **La POST dei clienti modificati riceve un filtro sui campi**, perché la
  risposta non filtrata rischia di sforare i limiti di dimensione del JSON; la
  paginazione è da valutare.
- 🔴 **Serve PUT o PATCH per l'aggiornamento cliente** — la POST su un account
  esistente fallisce per partita IVA duplicata. E **il cliente viene inviato a
  ogni creazione ordine**, come aggiornamento vuoto quando nulla è cambiato,
  quindi ogni ordine successivo al primo di un cliente colpisce il percorso rotto
  (**#125**).
- **Le fatture sono generate manualmente** su Mexal da Fabrizio Paganelli.
  Salesforce recupera l'avanzamento delle fatture non definitive con una GET sui
  documenti modificati nelle ultime 24 ore.
- **La ricerca agente è manuale**, scelta per aggirare i problemi di licenze e
  permessi utente su Salesforce (#110).
- **L'indirizzo di spedizione non viene mai riletto da Mexal** — lo invia
  Salesforce, che ne possiede le modifiche. Quindi il mirror nascosto della Parte
  2 è **unidirezionale per scelta**, e un indirizzo sbagliato è sbagliato su
  entrambi i sistemi senza percorso di ritorno (#113).

🟢 **La mappatura prodotto-campagna ha finalmente un _quando_**: prima il
caricamento prodotti da Excel, poi la mappatura inserita a mano nei giorni
immediatamente precedenti il go-live — la prima indicazione di quando
`Mappatura_Edizione__c` verrà popolata, anche se ancora **non da chi** (#121).
**Gli ordini in corso vanno chiusi direttamente da Salesforce**; la migrazione più
ampia di clienti storici, account e ordini ha sollevato preoccupazioni e non ha
prodotto un piano.

### 30.4 Data Model Parte 3 ha chiuso l'anagrafica contatti

Con il cliente, 11:06 CEST, **1h12m02s**. Presenti: Elena Spini, Aurel Mrruku,
Elisa Migliano, con **Rebecca Marmo al telefono per due minuti**. **Andrea Di
Cicco non ha partecipato** — l'ha detto nella group DM ROMI alle 09:12:53 CEST —
il che risolve l'ambiguità di calendario del 4 settembre nel primo modo: la Parte
3 **non è stata annullata**, si è tenuta con una formazione ridotta, ed Elena
Spini ha inviato un invito aggiornato quella mattina.

🟢 **I consensi restano sul Contatto; la partecipazione alle edizioni passa a
Campagna e CampaignMember.** `Consenso finalità commerciali` e `Consenso
profilazione` diventano picklist con `Autorizzo` / `Non autorizzo` e **default
vuoto**. Rebecca Marmo ha confermato il comportamento Zoho che questo risolve: il
consenso si riporta automaticamente sui biglietti successivi e **viene
sovrascritta solo l'edizione**, perché Zoho tiene un unico blocco `ultima
iscrizione` per contatto.

⚠ **Una conseguenza sulla migrazione che nessuno in riunione ha sollevato**:
Salesforce vuole un CampaignMember per ogni edizione a cui si è partecipato, e
Zoho conserva solo l'ultima, perché ogni iscrizione ha sovrascritto la precedente.
**Lo storico delle edizioni non è migrabile da quel campo.**

🟢 **Il vocabolario dei tag Zoho è decodificato e dismesso.** `<EVENTO>_I`
significa _iscritto_ e `<EVENTO>CP` _contatto principale_ — `FMF_I`, `FMFCP` per
il Food Marketing Festival. Diventano valori di stato del CampaignMember, e
l'intero blocco dei tag è stato cancellato dal Contatto in sessione.

🟢 **La regola del contatto principale è precisata.** Il link per i dati
partecipanti va a chi è intestato il **preventivo** — possibilmente un assistente,
non il titolare — e il flag `contatto principale` è messo a mano dai tutor e **a
volte manca**. Concordato: il campo contatto sul form è **obbligatorio,
liberamente selezionabile tra i contatti dell'account, precompilato con il
contatto principale dove esiste, e modificabile**.

**Cancellati dal Contatto**: l'intero blocco del secondo indirizzo, il blocco
Google Ads, `Nome campagna di annunci`, i campi `Invio email contatto principale`,
`Contatto con telefono duplicato`, `Spesa marketing`, `Tipologia contatto`,
`Tipologia locale`, `Ufficio di competenza`, `Punteggio visitatore di campagna` e
tutti i campi di merge `CF*` delle mail biglietti. **Mantenuti**: le tre caselle
di ruolo del contatto (necessarie per i solleciti), `Auto marketer` — un **flag
bloccante**, perché Pienissimo non si interfaccia con i marketer per privacy
aziendale — `Ruolo iscrizione` (`titolare` / `collaboratore`, compilato dal
cliente e non modificabile da Pienissimo) e `Tutor`.

⏸ **I campi UTM sono rimossi in attesa di una decisione sulla reportistica**: un
Contatto o un Account creati da conversione lead mantengono il legame con il Lead,
quindi i valori si possono leggere da lì invece di duplicarli. Da definire durante
il test dei flussi.

🔴 **Una dozzina di campi del Contatto si sono rivelati un questionario verbale dei
tutor** — `Coperto medio`, `Apertura locale`, posizione TripAdvisor, numero di
collaboratori e coperti, e il resto. Il loro proprietario naturale è il singolo
**locale**, un oggetto che non esiste da nessuna parte in questo progetto, e sono
stati cancellati senza destinazione e senza una data per la conversazione che la
deciderà (**#123**).

🔴 **Le quattro lacune sopravvivono a una quarta sessione** — Utenti, Profili,
l'elenco campi Ordine e il piano di caricamento iniziale, più la tabella Lead
(#24). **Quattro sessioni hanno prodotto due oggetti.** La Parte 4, martedì 8
settembre alle 12:00, è l'ultima in calendario, e nemmeno lì c'è Andrea Di Cicco.

### 30.5 La sessione marketing, e la rinuncia che esce dall'email

Interna ROMI, 10:00 CEST: Elena Spini, Aurel Mrruku, Fabrizio Mastracci — la prima
sessione sui flussi marketing dal 19 agosto.

🟢 **`30 vs 60` è definito come finestra**: le comunicazioni girano **da 30 a 60
giorni prima dell'evento**, e la mail di raccolta dati parte **circa 60 giorni**
prima. È corroborato dal recap del **20 agosto** scritto da Fabrizio Mastracci al
cliente, che dice che il flusso di nurturing è _"avviato 30-60 giorni prima
dell'evento"_ e arriva fino a **10-11 comunicazioni** finché non viene inserito un
nominativo o cliccata Rinuncia. ⚠ **Il numero singolo resta ROMI che sceglie per
il cliente**, esattamente come #81 aveva avvertito: la conferma spettava a Elisa
Migliano e Rebecca Marmo con Matteo Distaso, e nessuna fonte la registra.

🔴 **La rinuncia esce dalla mail marketing e passa sulla pagina community.**
Gestirla a livello di intero ordine o bundle dentro Marketing Cloud è troppo
complesso e rischia di invalidare la struttura delle campagne figlie; sulla pagina
community il sistema sa esattamente quali asset sono in gioco e il problema delle
compilazioni parziali sparisce. È **lavoro non realizzato su una pagina rilasciata
il 3 settembre** (#78).

Nuovi: **#126**, un flag Salesforce per i biglietti i cui dati partecipante non
sono compilati, così che Marketing Cloud possa interrogarlo semplicemente — ⚠
verificare prima `Event_Invitation__c`, committato lo stesso giorno, prima di
aggiungere un secondo campo di stato sovrapposto. E **#127**, cosa comporta una
rinuncia totale per l'ordine e per il credito citato da Elena Spini. ⚠ **La metà
relativa ai biglietti di #127 era già risposta per iscritto** il 20 agosto — la
rinuncia _"annulla tutti i biglietti, non è parziale"_ — ed è stata trattata come
aperta in una stanza che conteneva l'autore di quella frase.

⚠ **Il vincolo di stile a solo testo non è stato ribadito.** La regola di Matteo
Distaso — niente header, niente immagini, niente pulsanti, scritta come se venisse
da Giuliano personalmente — non compare da nessuna parte nella sessione, mentre
Fabrizio Mastracci sta iniziando a configurare la prima email. È almeno presente
nel suo stesso testo del 20 agosto.

### 30.6 Il recap del 20 agosto, e ciò che il cliente deve ancora

Elena Spini l'ha inoltrato nella casella ROMI alle 08:48Z con il corpo _"FYI"_.
**Il suo testo non era in questo record.** Elenca consegne con date ormai in
ritardo di due-tre settimane: **record DNS** da Matteo Distaso e **logiche dei
segmenti, criteri e dettaglio delle mail** da Rebecca Marmo, entrambi attesi per
il 21 agosto; un **documento landing page e campi nascosti** atteso per il 26
agosto su un Google Sheet indicato. Ancora aperti oltre a questi: screenshot dei
segmenti e dei flussi, i testi delle altre comunicazioni email e WhatsApp, loghi e
immagini (#14).

⚠ Il link al foglio è **corrotto in transito** e il file **non è stato aperto in
questo giro**. È la specifica dei campi nascosti su una pagina già realizzata.

### 30.7 Un org check che non ha pubblicato nulla, e che corregge due record

Riportato da Aurel Mrruku nella group DM Salesforce ROMI alle 10:04 CEST, in sola
lettura contro Pienissimo UAT al commit `012d49d`, esplicitamente in **modalità
report — nessuna riconciliazione, nessuna pubblicazione**.

🔴 **`Mappatura_Edizione__c` non è vuota**: **4 righe, 3 attive, che coprono 3
prodotti distinti** — contro **226 prodotti su 229 non mappati** e **17 ordini su
22 già su `Incassato`**, in crescita da 12 su 15. La lettura "nessuna riga" in
#121 è corretta e **la sostanza è peggiore, non migliore**.

🔴 **La copertura Apex misura 0 su 2.741 righe**, con l'ultima esecuzione dei test
ancora al **4 agosto**; le righe sono cresciute di 1.095 dal 2 settembre. ⚠ Il
conteggio **precede `d562af0`**, che ne ha aggiunte circa 290 lo stesso giorno.
**Registrato, non agito.**

Riportati e non ancora riversati nel registro: `Account.Partita_IVA__c` non ha
alcun permesso di modifica per nessun principal, System Administrator incluso; la
propagazione tranche-ordine è a 0 su 24 OrderItem; non esiste alcun flow
dichiarativo; sei componenti vivono solo nell'org; ogni permission set di progetto
raggiunge esattamente 1 utente su 9 attivi; `Product2` è sceso da 281 a 229; e
`Integration_Log__c` ha 32 errori su 57 righe.

⚠ **Questo sweep non ha aperto l'org.** Ogni cifra qui sopra viene dal check di
ROMI così come pubblicato su Slack, e `STATUS.md`, il mirror Notion e il
`build_state` del registro non ne portano nulla.

---

## 31. Aggiornamento 08/09/2026 — go-live 21 ottobre, il locale trova casa, e una password finisce in una trascrizione

`requirements-check` notturno dal watermark **2026-09-07T22:00Z**. Due sessioni
analizzate dalle trascrizioni integrali, una mail al cliente che ridefinisce il
piano, una PR in merge e un check org pubblicato su Slack.

### 31.1 🔴 Il go-live è il 21 ottobre, e il record del 07/09 era sbagliato

Alle **14:15Z** Elena Spini ha inviato `[ROMI-PIENISSIMO] - Stato Avanzamento
Progetto` a Sabatino Rinaldi, Fabrizio Paganelli, amministrazione@ e Marco
Montesi, cc Aurel Mrruku e Andrea Di Cicco:

| Milestone                  | Data                      |
| -------------------------- | ------------------------- |
| **UAT ready, Fase 1**      | 23 settembre              |
| **UAT e test**             | 23 settembre – 13 ottobre |
| **Approvazione soluzione** | 13 ottobre                |
| **Go-live Fase 1**         | **21 ottobre 2026**       |

La causa dichiarata è _"diversi temi ancora pending e i lavori stanno procedendo
a rilento"_ — il data model ancora aperto e le ripetute revisioni ai flussi di
analisi. Il piano è `Pienissimo_Project Plan 2.pptx`, salvato alle 14:08:27Z.

✅ **Questo corregge il §30.** Il _"21 settembre … entro il 13 dello stesso mese"_
della sessione interna del 07/09 erano **21 e 13 ottobre**, con il mese caduto
dalla parafrasi di Gemini. Il §30 registrava una data quindici giorni _prima_ del
registro eppure descritta come uno _slittamento_ che aggiunge settimane di
sviluppo, definiva la combinazione irriconciliabile e si rifiutava di agire. Quel
rifiuto era corretto: un elenco di decisioni di Gemini ha perso il mese da due
date producendo una lettura in apparenza coerente ma sbagliata nella direzione
oltre che nel valore.

🔴 **Il registro è invariato, deliberatamente.** `CTX-02`, la definizione di
priorità `M`, entrambe le tabelle delle milestone, la regola di escalation alla
Fase 2 e `go_live: 2026-10-06` dicono ancora 6 ottobre. `REQUISITI.it.md` è il
testo presentato per la firma, e al cliente è stata chiesta la presa visione ma
non ha risposto (**#128**). ⚠ La regola di escalation recita _"salvo diverso
accordo esplicito sulla data di go-live"_ — ora l'accordo esplicito c'è stato, e
la regola non è stata riesaminata.

🔴 **La Fase 2 è dichiarata fuori perimetro per iscritto.** La Slide 4 indica
**GLS**, **Teachable** e **Ordini Pienissimo Pro → Zoho Pienissimo Software SRL**
come `FUORI PERIMETRO DA QUOTARE`. L'ultimo è esattamente ciò che Pienissimo ha
contestato ed escalato a Daniela Morgese — **che non è tra i destinatari di questa
mail**. Un perimetro dichiarato non è un perimetro concordato, e la _"presa
visione"_ non è un'accettazione.

🟢 Il deck conferma inoltre, in un artefatto rivolto al cliente, che Anticipay è
**"ex CreditSafe"**, finora nominato solo in un inciso di trascrizione.

🔴 **Il margine su Zoho si dimezza.** Zoho scade il 31 ottobre: la sovrapposizione
passa da venticinque giorni a **dieci**.

🔴 **L'UAT parte fra quindici giorni su una build mai sottoposta a UAT.** Due ore
prima della mail Aurel Mrruku ha detto _"non abbiamo ancora fatto dei UAT noi"_ e
che un primo rilascio in produzione richiede _"almeno un paio di settimane"_
(**#134**). I nove flussi elencati per l'UAT includono diversi elementi che il
record dà per non realizzati o non provati.

Elena Spini ha verificato i quattro blocchi con il team in DM 32 minuti prima di
inviare e ha ricevuto da Aurel Mrruku **"OK da parte mia"** alle 16:03:59 CEST.
⚠ **Andrea Di Cicco era in quella DM e non ha risposto**; l'integrazione Mexal è
sua ed è uno dei nove flussi UAT.

### 31.2 🟢 Data Model Parte 4 — il locale diventa un record type dell'Account

Con il cliente, **12:01 CEST**, **1h25m58s**, analizzata dalla trascrizione
integrale. Elena Spini, Elisa Migliano, Aurel Mrruku. **Andrea Di Cicco assente
per la seconda sessione consecutiva**; Fabrizio Paganelli invitato e silente.

**Concordato:** _"I locali vengono configurati come account figli dell'azienda di
fatturazione su Salesforce, mentre a Mexal vengono inviate unicamente le aziende
padri."_ I preventivi portano un lookup allo specifico locale.

✅ **Questo risolve #123.** Elisa Migliano ha portato la risposta di Marco
Montesi — il questionario contiene **dati operativi del 2022** e una sola azienda
può possedere più locali con condizioni diverse. La risposta è un **record type
su un oggetto che esiste già**, non il nuovo oggetto che #123 temeva con
relazioni, layout e migrazione.

🟢 **Realizzato la stessa sera.** PR **#35** / commit `c877631` (Anita Aga, merge
di Aurel Mrruku alle 18:21 CEST): record type `Azienda` e `Locale`, le regole di
validazione `locale_requires_parent_azienda` e `parent_must_be_azienda`,
`AccountTriggerHandler` con protezione dalla cancellazione,
`CommercialAccountResolver`, dieci campi Account, e `WoocommerceOrderService` e
`LeadConversionQueueable` aggiornati per risolvere sul padre.

Concordato anche:

- **Contratti, preventivi e biglietti vanno solo al `contatto principale`
  dell'azienda di fatturazione** — per ragioni legali, mai al singolo locale. Gli
  invii DocuSign consentiranno indirizzi aggiuntivi in CC. I tutor vanno istruiti.
- **L'invio dei biglietti è una decisione di calendario marketing, non un trigger
  di pagamento.** Non esiste una regola fissa che leghi l'invio al pagamento delle
  tranche.
- **Il controllo duplicati si sposta sul Lead, su email E telefono in combo** —
  scelto rispetto all'"o l'uno o l'altro" perché un cliente può avere più
  indirizzi email. I campi di controllo telefonico ereditati da Zoho sono
  cancellati dall'opportunità.
- **La lista campi dell'opportunità è ripulita**: custom che duplicano lo
  standard, dettaglio indirizzo, durata del ciclo di vendita e tempo di
  conversione rimossi; motivazione di chiusura persa mantenuta; importo guidato
  dal preventivo principale; le checkbox di passaggio a Pienissimo Software/Zoho
  rimosse finché quel flusso di Fase 2 non sarà analizzato.
- **La denominazione delle opportunità da QR code e moduli web** è standardizzata
  da Marketing Cloud più un trigger di backend, in base alla provenienza.

🟢 **Parte 5 (mer 16/09) e Parte 6 (ven 18/09), due ore ciascuna** — prodotti,
preventivi e ordini, poi campagne e lead **con Rebecca Marmo**. Prima i prodotti,
su richiesta di Aurel Mrruku, in quanto propedeutici.

🔴 **La tabella Lead è rinviata per la quinta volta**, e **Utenti, Profili e il
piano di caricamento iniziale non sono in nessuna sessione in calendario**
(**#24**). Cinque sessioni, tre oggetti. Dalla sessione escono quattro nuove
consegne cliente — **#129, #130, #131** — più il controllo tecnico di Aurel
Mrruku **#132**.

### 31.3 🔴 Flussi MKT Parte 2 — una password letta a voce, e flussi non testabili

Interna ROMI, **14:32 CEST**, **42m21s**. Elena Spini, Aurel Mrruku, Fabrizio
Mastracci; Aurel Mrruku è uscito verso 00:26.

🟢 **Il record di invito porta le date.** Concordato: mettere **`data evento`** e
**`data invio`** direttamente su `Event_Invitation__c`, insieme alla mail
dell'account, così il flusso Marketing Cloud parte su `data invio = oggi` e **non
interroga mai la Campagna**. Questo supera sia il controllo notturno a 60 giorni
sulle campagne sia la controproposta di Fabrizio Mastracci con campo formula e
checkbox. 🔴 Il costo, nominato da Aurel Mrruku stesso — **trigger per propagare
una data modificata su tutti i record di invito già generati** — non è realizzato
né stimato, e restano due design aperti.

🔴 **Una password della sandbox UAT Salesforce è stata letta a voce** per aggirare
un problema di One Password, e **Fabrizio Mastracci è entrato come Aurel Mrruku**
invece che con un'utenza propria. Gemini l'ha trascritta alla lettera in un
documento Drive condiviso e collegato all'evento di calendario. **Il valore non è
riportato in questo repository.** Il rilievo che dura è l'utenza condivisa: tutto
ciò che Fabrizio Mastracci fa in UAT è attribuito ad Aurel Mrruku, il che corrompe
`LastModifiedBy` come evidenza — e **Utenti e Profili è la sezione del workbook
che nessuno ha aperto in cinque sessioni**. Seconda divulgazione di credenziali in
cinque giorni, quarto rilievo su autenticazione in sei.

🔴 **I flussi marketing non sono testabili end to end** (**#134**): nessun dominio
autenticato in sandbox, nessuna community in produzione, e un primo rilascio in
produzione a due settimane.

🟢 **Il vocabolario dei tag è completo.** `SEGMENTI FUNNEL BIGLIETTI.docx`
aggiunge due membri ai due decodificati alla Parte 3: `<EVENT>` per il contatto
principale che possiede almeno un biglietto, e **`<EVENT>_R` per la rinuncia**.
⚠ Solo `_R` è un vero valore in Tag Associati; gli altri tre sono proprietà di
contatto scritte dal CRM.

🔴 **La regola di uscita dal funnel è un aggregato a livello di contatto, non un
flag sull'asset** — _"un contatto avente 3 biglietti può decidere di partecipare
anche solo con 1 biglietto e … esce dal funnel"_. Un booleano per Asset non può
esprimerla (**#126**).

🔴 **I template WhatsApp non ci sono** tra i quattro allegati di Rebecca Marmo,
verificato dal vivo; Elena Spini ha confermato che esistono lato cliente
(**#133**). ⚠ Due dei tre documenti di funnel sono di fatto vuoti come testo, con
la logica dentro screenshot che **non** sono stati letti in questo record.

### 31.4 ✅ L'endpoint WooCommerce è arrivato al cliente

Aurel Mrruku ha inviato a Sabatino Rinaldi la **collection Postman** alle 14:17Z,
dopo un sollecito su Slack di Elena Spini quella mattina — dodici giorni dopo che
il lato cliente era pronto (**#102**).

🔴 **Le credenziali non sono state ruotate prima**, come questo record ha chiesto
due volte: l'assertion JWT il cui `exp` è a circa sessant'anni è andata al cliente
invariata. **Quel pattern ha ora lasciato ROMI.**

⚠ **Esiste una collection più recente e non è questa.** Quaranta minuti _dopo_
l'invio, Aurel Mrruku ha chiesto ad Andrea Di Cicco in DM la collection
aggiornata; Andrea Di Cicco ha risposto _"Devo mettere i filtri ancora"_. Sabatino
Rinaldi ha la versione senza filtri, e a fine giornata non aveva risposto.

### 31.5 ⚠ Un check org è girato, non ha pubblicato nulla, ed è stato superato da un merge

Scope completo, modalità report, **16:31–16:39 CEST**, UAT live contro `c81578f`,
pubblicato solo nel gruppo di sviluppo.

⚠ **I suoi rilievi di drift org-only si sono chiusi da soli.**
`AccountTriggerHandler`, `CommercialAccountResolver`, `AccountTrigger`, i record
type Account e dieci campi Account risultavano presenti in UAT e assenti dal
checkout — e sono stati **committati alle 17:53 e mergiati alle 18:21**, novanta
minuti dopo. _Un check org è una fotografia di un ramo in movimento: fare il diff
di `DevMain` prima di credere a qualunque affermazione di drift._ È la seconda
volta che la lezione arriva, dopo il 04/09.

Ciò che resta:

| Rilievo                  | Dettaglio                                                                                                                                                                                                       |
| ------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Mappatura edizioni**   | **40 su 43** prodotti che generano biglietti non hanno mappatura attiva; 3 righe attive coprono 3 prodotti; **22 su 27** ordini su `Incassato`. Corregge il denominatore 226/229 su tutti i prodotti (**#121**) |
| **Propagazione tranche** | 34 righe di preventivo collegate, **0 su 32 righe d'ordine**; nessuno scrittore nell'Apex ispezionato, nessun Flow attivo (**#50**)                                                                             |
| **Inviti**               | 3 record con URL Ready e raccolta Pending, nessuno con destinatario o `Send_After`                                                                                                                              |
| **Biglietti**            | **0 Asset con valore QR**; 15 Asset, 14 Ordinato, 1 Assegnato; nessuno dei due controller invoca la firma (**#68/#78**)                                                                                         |
| **Notifica Anticipay**   | ancora compilata verso una casella di uno sviluppatore ROMI; 36 log su 65 marcati come errore (**#119**)                                                                                                        |
| **Auth community**       | i controller accettano ancora identificatori di record senza stabilire l'identità del chiamante                                                                                                                 |
| **Flow**                 | zero, confermato per tre vie — listing Metadata, `FlowDefinition` via Tooling, query sui Flow attivi                                                                                                            |
| **Coverage**             | **0 su 2.957 righe**, 42 voci, ultima esecuzione dei test ancora 4 agosto (**NFR-06**)                                                                                                                          |
| **Accesso tranche**      | i campi esistono con permessi di modifica; un assegnatario attivo, un System Administrator — **non** un rilievo del tipo "nessuno può accedervi"                                                                |

⚠ **Questo sweep non ha aperto l'org.** Ogni cifra qui sopra viene dal check di
ROMI così come pubblicato su Slack. `STATUS.md`, il mirror Notion e il
`build_state` del registro non ne portano nulla, per la nona esecuzione.

---

## 32. Aggiornamento 09/09/2026 — il cliente ha preso visione, e il registro si è mosso per la prima volta da v1.4

`requirements-check` interattivo dal watermark **2026-09-08T22:00Z**. Giornata
magra: **un solo** messaggio Pienissimo in tutta la finestra, nessuna riunione,
nessun commit, nessuna attività su Drive per questo progetto. Quell'unico
messaggio fa tre cose.

### 32.1 ✅ "Presa visione" — e la data di go-live è ora il 21 ottobre nel registro

Alle **07:08:22Z** **Fabrizio Paganelli** ha risposto nel thread
`[ROMI-PIENISSIMO] - Stato Avanzamento Progetto`, a Elena Spini e agli altri tre
destinatari lato cliente, cc Aurel Mrruku, Andrea Di Cicco e — novità —
`daniela@pienissimo.com`:

> _"Ciao Elena, presa visione e aggiungo Daniela in cc, per sua conoscenza.
> Fabrizio"_

_"Presa visione"_ è testualmente la formula richiesta da Elena Spini l'08/09:
_"conferma di avvenuta lettura e di **presa visione delle nuove tempistiche** e
del perimetro di progetto."_ Per la **data**, è la conferma che il §31 attendeva.

**Il registro è stato aggiornato lo stesso giorno**, in entrambe le lingue nella
stessa sessione — la prima modifica ai requisiti da `version: "1.4"` del
2026-08-24:

| File                                        | Modifiche                                                                                                      |
| ------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| `requirements/pienissimo-requirements.yaml` | `go_live: 2026-10-21`, testo di `CTX-02`, `version: "1.5"`, `date: 2026-09-09`, più un commento di provenienza |
| `REQUIREMENTS.md`                           | `CTX-02`, la definizione di priorità `M`, la tabella milestone del §1.1, la regola Fase 2 del §14              |
| `REQUISITI.it.md`                           | `CTX-02`, la definizione di priorità `M`, la tabella milestone del §1.1, la regola Fase 2 del §14              |

⚠ **Un riferimento al 6 ottobre è stato lasciato di proposito**, al §2.2 di
entrambi i testi — _"non concorrono alla data del 6 ottobre"_. Quel paragrafo è
introdotto da _"Punto da dirimere in questa sessione"_ e registra la **sessione di
sign-off del 06/08**. Modificarne la data significherebbe citare la sessione in
modo errato: è una citazione, non una regola viva.

⚠ **La regola di escalation del §14 è stata ri-datata, non riesaminata.** Ora
recita _"le richieste che mettono a rischio la data del 21 ottobre 2026 sono
automaticamente candidate alla Fase 2, salvo diverso accordo esplicito sulla data
di go-live"_ — e la data è appena stata rinegoziata una volta, che è esattamente
il precedente che la regola esiste per contenere.

### 32.2 🟢 Daniela Morgese è nel thread, e ce l'ha messa il cliente

La cosa più significativa della risposta è la metà che nessuno aveva chiesto.
Fabrizio Paganelli ha aggiunto la decisore di Pienissimo al thread
**spontaneamente, nella prima frase**.

**È il primo movimento sulla controversia di perimetro Fase 2 da sessantuno
giorni.** Dal 10 luglio la diagnosi costante del progetto è che la controversia
non si chiude perché non è mai arrivata a lei — nelle parole di Sabatino Rinaldi
il 06/08, _"Daniela non sapeva questa informazione qui."_ Ora è su un thread che
contiene il perimetro scritto, il link al piano e l'invito a leggere la **Slide
4**, dove gli `Ordini Pienissimo Pro (SFDC → Zoho Pienissimo Software SRL)` sono
elencati `FUORI PERIMETRO DA QUOTARE`.

⚠ **Da non sopravvalutare.** È **in cc, non fra i destinatari**; _"per sua
conoscenza"_ è informativo; non le viene chiesto nulla; non ha risposto; e **non
esiste ancora una quotazione Fase 2** che possa accettare o rifiutare — il `#83`
non si muove, ed è ormai a cinque settimane dal _"dopo le ferie"_. Quello che le è
stato inviato presenta il perimetro come acquisito e non menziona che la sua
stessa azienda ne contesta una parte da luglio.

⚠ `daniela@pienissimo.com` **non era mai comparso nel record prima di oggi**.

### 32.3 🔴 Il perimetro non è stato accettato, e tre destinatari su quattro non hanno risposto

Il record dell'08/09 aveva previsto per iscritto questo esito: _"se la risposta è
una presa visione secca, la controversia di perimetro non è chiusa da essa e non
va registrata come chiusa."_

È una presa visione secca. Quattro parole di sostanza. Non nomina la Slide 4, la
Fase 2, GLS, Teachable, gli `Ordini Pienissimo Pro` o la quotazione. **La
controversia resta aperta, immutata nella sostanza dal 6 agosto.**

| Destinatario                                    | Ha risposto     |
| ----------------------------------------------- | --------------- |
| **Fabrizio Paganelli** — prodotto e anagrafiche | ✅ 09/09 07:08Z |
| **Sabatino Rinaldi** — project lead             | 🔴 no           |
| **Elisa Migliano** — `amministrazione@`         | 🔴 no           |
| **Marco Montesi** — vendite                     | 🔴 no           |

⚠ **Il silenzio di Sabatino Rinaldi è quello che pesa.** È il project lead del
cliente, ha portato la controversia a Daniela Morgese, e il 06/08 ha ammesso di
non aver letto la minuta che la segnalava — _"Io non l'ho nemmeno letto quello, ho
preso direttamente il link."_ Un perimetro che non ha preso in carico è un
perimetro di cui può dire di non aver avuto notizia.

⚠ **Il tema scadenzario Mexal resta invisibile a chi l'ha chiesto.** La sessione
del 07/09 ha rinviato alla Fase 2 il percorso di correzione dello scadenzario. Era
**una richiesta di Fabrizio Paganelli stesso**. Ha ora scritto _"presa visione"_ su
un perimetro che la contiene tacitamente, e né la mail né la Slide 4 la nominano.

### 32.4 🔴 Le quattro decisioni bloccanti non hanno avuto alcuna risposta

Nulla nella risposta le affronta:

| Tema                              | Stato dopo il 09/09                                                  |
| --------------------------------- | -------------------------------------------------------------------- |
| **Licenze DocuSign** (`#111`)     | 🔴 senza risposta — indicata come bloccante per il flusso preventivi |
| **Review form marketing** (`#14`) | 🔴 senza risposta                                                    |
| **Data model** (`#24`)            | 🔴 WIP; Parte 5 il 16/09, Parte 6 il 18/09                           |
| **Data migration** (`#79`)        | 🔴 formalmente in stand-by                                           |

**L'UAT inizia il 23 settembre — fra quattordici giorni — e `Preventivi, Contratti
e Firme Digitali (DocuSign)` è nella sua lista.** La dichiarazione di Aurel Mrruku
dell'08/09 resta non riconciliata e di un giorno più vecchia: _"non abbiamo ancora
fatto dei UAT noi"_, rilascio in produzione _"almeno un paio di settimane"_.

⚠ **Questo sweep non ha aperto l'org.** `STATUS.md`, il mirror Notion e la pagina
Flows sono dovuti da `org-status-check` per la **decima** volta.

## 33. Aggiornamento 09/09/2026 (sera) — le automazioni dei processi commerciali sono state rilasciate

**PR #37 / `a53345a`** (Anita Aga, _"Added automations for opportunity, order and
relating commercial processes to Azienda record type"_), merged su `DevMain` da
Aurel Mrruku alle **18:41 CEST** come `0fe07f6`. **30 file, +1.499 / −74 righe,
+729 righe Apex nette.** È arrivata dopo lo sweep interattivo della mattina,
quindi nessuna sezione precedente di questo documento la contiene. Nota di build
completa:
[le automazioni dei processi commerciali](../notes/objects/The%20commercial%20process%20automation.md).

⚠ **Letto dal repository a `0fe07f6`, non dall'org.** L'ultimo controllo org è
dell'**08/09 16:31–16:39 CEST** e precede sia questo merge sia `c877631`.

### 33.1 🟢 Un preventivo accettato genera il suo ordine — il primo codice che lo abbia mai fatto

`QuoteTriggerHandler.createOrdersForAcceptedQuotes` scatta sulla transizione di un
preventivo verso `Accettato` e crea un `Order` per preventivo (`Status =
'Ordinato'`, `EffectiveDate = OGGI`, `Origine__c = 'Salesforce'`, con account,
opportunità, listino e locale), poi copia ogni `QuoteLineItem` in un `OrderItem`.
Una query di guardia su `Order.Quote__c` impedisce la doppia generazione.

🟢 **Le righe ordine portano `Tranche__c` e `Data_Scadenza__c`.** Questo chiude la
lacuna che il [#50](open-items.it.md) porta dal 25 agosto — `OrderItem.Tranche__c`
ha finalmente uno scrittore — e fornisce la `data di scadenza` che il tracciato
ordini Mexal richiede su ogni riga.

🔴 **Solo gli ordini nati da preventivo la ricevono.** Gli ordini WooCommerce e
quelli creati a mano restano senza tranche e senza data di scadenza, e il
tracciato la vuole su **ogni** riga. 🔴 **L'aggregazione dei pagamenti della
tranche è ora l'unica lacuna davvero non costruita** delle tre registrate il
25 agosto: `Completamente_Pagata__c` resta una casella che nessuno calcola.

### 33.2 🔴 DocuSign è assente dall'intero diff

Il disegno concordato prevede che un preventivo accettato produca una busta
firmata e **poi** l'ordine. Qui è costruita la metà ordine e nessuna busta. Arriva
sette giorni dopo che il [#111](open-items.it.md) ha registrato che **nessuno ha
confermato che il cliente possieda DocuSign**, e nulla nel commit, nella PR o in
alcun messaggio collega le due cose.

**Se l'ordine delle due fasi sia una decisione o una dimenticanza non è registrato
da nessuna parte. Chiedere, non dedurre.** `Preventivi, Contratti e Firme Digitali
(DocuSign)` è nella lista UAT del 23 settembre.

### 33.3 🟢 Il ciclo di vita dell'Opportunità esiste, e coincide esattamente con il registro

`standardValueSets/OpportunityStage` è ora in source control con cinque valori —
`Qualificato` (default, 10%), `In trattativa (Prev inviato)` (75%),
`Da ricontattare - Prev. inviato` (35%), `Chiusa/Vinta` (100%, vinta),
`Chiusa/Persa` (0%) — resi da una nuova LWC `opportunityCustomPath`. Due
transizioni sono automatiche: la creazione di un preventivo porta in trattativa
un'opportunità `Qualificato`, e un ordine che raggiunge `Incassato` la chiude
vinta.

🟢 **I cinque valori coincidono con il registro carattere per carattere** in
`state_machines.opportunity.states`, e la regola di chiusura vinta è implementata
come scritta — il _"Chiusa/Vinta requires at least one quote sent; payment confirms
the win"_ del registro **è** `closeWonOpportunitiesForConfirmedOrders`. È una
build fedele, non uno scostamento.

🔴 **Sono gli stati del Preventivo a divergere, e questo commit approfondisce la
divergenza.** Gli `state_machines.quote.states` del registro (`In trattativa (Prev
inviato)`, `In attesa di accettazione`, `Accettato - Copia Contabile Ricevuta`,
`Rifiutata`, senza `Nuovo Preventivo`) non hanno mai coinciso con il codice
costruito (`In Trattativa`, `In Attesa Accettazione`, `Accettato`, `Rifiutato`,
`Nuovo Preventivo`). ⚠ Il registro **è in disaccordo con se stesso** — il suo
blocco `build_state` riporta la grafia del codice. `a53345a` aggiunge una **terza**
classe che cabla quella grafia. Riconciliare è una modifica di requisito che tocca
lo YAML e entrambi i documenti in prosa, e qualcuno deve prima decidere quale
grafia sia canonica ([#59](open-items.it.md)).

🔴 Nulla automatizza `Chiusa/Persa` né `Da ricontattare - Prev. inviato`, e
restano non costruiti la validità di 5 giorni, la scadenza obbligatoria all'invio,
gli alert al giorno 2 e alla scadenza, la mail al titolare dopo 3 giorni, il
pulsante di creazione manuale e il ripristino dei preventivi scaduti
([#59](open-items.it.md)).

### 33.4 🟢 La separazione Azienda/Locale è ora costruita da capo a fondo

`c877631` ha costruito i record type; questo commit li porta attraverso il
processo commerciale, che è esattamente quanto
[la decisione](../notes/decisions/Decision%20-%20Account%20record%20types%20split%20Azienda%20and%20Locale.md)
elencava sotto **Process Ownership** e lasciava da fare:

- lookup `Locale__c` verso Account su **Opportunità, Ordine e Preventivo**;
- `OpportunityTriggerHandler.normalizeCommercialAccounts` riscrive
  un'opportunità aperta su un `Locale`: il locale passa in `Locale__c`,
  `AccountId` diventa l'Azienda padre tramite `CommercialAccountResolver`;
- `QuoteTriggerHandler.copyLocaleFromOpportunity` eredita il locale e solleva un
  errore di campo quando preventivo e opportunità divergono;
- regola di validazione `Opportunity.Locale_must_belong_to_azienda`;
- `WoocommerceOrderService` imposta `RecordTypeId = Azienda` sugli account che crea.

🔴 **Una nuova modalità di errore su una rotta inbound attiva.**
`WoocommerceOrderService` ora **solleva un'eccezione quando il record type
`Azienda` non viene trovato**. L'UAT ce l'ha; **la produzione non ha mai ricevuto
un deploy e non ce l'ha**. Il primo rilascio in produzione ha quindi un vincolo di
sequenza che nessuno ha messo per iscritto.

⚠ **L'Ordine è normalizzato solo per ereditarietà** — un ordine creato
direttamente su un account `Locale` non viene riscritto, e `Order` non ha una
regola di validazione corrispondente a quella sull'Opportunità.

### 33.5 🔴 La pagina community non autenticata ora crea record commerciali

`QuoteAcceptanceController.act()` non è stato modificato. È cambiato ciò che
**provoca**.

La pagina imposta ancora `Status = 'Accettato'` su un preventivo identificato da
un **id nudo, senza autenticazione applicativa**. Il nuovo trigger scatta
esattamente su quella transizione. Quindi lo stesso click anonimo che prima
cambiava un picklist ora **inserisce un Ordine, inserisce un OrderItem per ogni
riga del preventivo e fa avanzare l'Opportunità**.

Poiché l'ordine nasce in `Ordinato` e non in `Incassato`, **non** fa scattare
l'eccezione del [#121](open-items.it.md) che lo avrebbe annullato: resta,
silenziosamente. **Nulla mostra che la cosa sia stata considerata.** Vedi
[il rischio](../notes/risks/Risk%20-%20the%20community%20pages%20have%20no%20application-level%20authentication.md).

### 33.6 🔴 +729 righe Apex non coperte, e un test esistente rimasto indietro

| Classe                         | Righe nette | Nuova?           |
| ------------------------------ | ----------- | ---------------- |
| `LeadConversionTriggerHandler` | +248        | nuova (estratta) |
| `QuoteTriggerHandler`          | +219        | **nuova**        |
| `LeadConversionQueueable`      | +134        | rifattorizzata   |
| `OpportunityTriggerHandler`    | +62         | **nuova**        |
| `OrderTriggerHandler`          | +47         | esistente        |
| `WoocommerceOrderService`      | +19         | esistente        |

L'ultimo dato **misurato** è **0 su 2.957** (controllo org ROMI dell'08/09), che
precede questo merge. Letti insieme: **almeno 3.686 righe, ancora zero coperte**, e
l'ultima esecuzione reale dei test Apex è **ancora il 4 agosto**.

🔴 `OrderTriggerHandlerTest` **non è stato aggiornato** per il comportamento di
chiusura opportunità aggiunto alla classe che copre. Se compili ancora non è stato
verificato.

⏸ **Registrato, non agito.** La suite di test è un'attività separata che Aurel
Mrruku richiede in un'unica passata prima del rilascio in produzione.

### 33.7 ⚠ La collection WooCommerce con i filtri è stata sollecitata di nuovo e non è arrivata

Andrea Di Cicco l'aveva promessa tra le 17:00 e le 18:00 dell'08/09. Aurel Mrruku
ha sollecitato in DM alle **12:26 CEST** — _"alla fine non mhai passato la
collectioon"_ — **senza risposta undici ore dopo**. Sabatino Rinaldi ha ancora la
collection **pre-filtri**, **il JWT a sessant'anni non è stato ruotato**, e non è
tornato alcun esito di test ([#102](open-items.it.md)). ⚠ Il 9–11 settembre è
l'offsite ROMI, spiegazione sufficiente per un giorno di silenzio.

## 34. Aggiornamento 10/09/2026 — il primo Apex Mexal, su una pull request che nessuno ha aperto

**Lo sviluppo della Fase 1 doveva chiudersi oggi.** Si chiude con il primo codice
dell'integrazione Mexal fermo su una pull request non revisionata, una credenziale
incollata su Slack e cinque record mossi da un file Postman.

### 34.1 🟢🔴 PR #39 — il primo trasporto Mexal, **aperta e non mergiata**

**`bc2ed5d`** (Anita Aga, _"Edited Create Tranch Lwc, and opportunity custom path,
added logic for Mexal Integration"_), spinto alle **17:58 CEST**, aperto come PR
**#39** due minuti dopo verso `DevMain`. **17 file, +682 / −94 righe, +496 righe
Apex nuove.** 🔴 **Non è mergiata**: `DevMain` finisce ancora a `9113453`.

⚠ **Letto dal repository, non dall'org.** Nessun test è stato eseguito.

**`MexalSearchCalloutService` (260 righe)** — un wrapper di callout guidato dalla
configurazione, che legge `Integration_Configuration__c`.

- 🟢 **Autenticato tramite Named Credential** (`callout:Mexal<path>`, righe
  separate per sandbox e produzione), e la riga `Integration_Log__c` scrive
  deliberatamente `Authorization=<managed by Named Credential>`. **Il segreto non
  arriva mai al log.** Dopo il JWT a sessant'anni, è la prima integrazione del
  progetto costruita come il record chiedeva da tempo.
- 🟢 **Vincolato in sola lettura** da tre controlli indipendenti: una allow-list
  di due azioni, il rifiuto di qualsiasi path che non finisca in `/ricerca` e il
  rifiuto di qualsiasi metodo diverso da `POST`. **Per costruzione non può
  scrivere su Mexal.**
- 🔴 **La named credential e la sua external credential esistono solo nell'org.**
  Il repository **non ha alcuna cartella `namedCredentials/`**, eppure
  `Full_Permission` concede ora `Mexal_External_Credential-Mexal_Principal`. Un
  permission set che nomina un principal assente **fallisce il deploy**: lo schema
  delle credenziali solo-org ha smesso di essere un'assenza e ha iniziato a
  bloccare i rilasci.
- 🔴 **`Integration_Configuration__c` ha ancora zero righe**, e ora ne servono due
  con nome esatto — `Mexal_Clienti_Ricerca` e `Mexal_Articoli_Ricerca`. Seconda
  tabella a manutenzione manuale in una settimana da cui dipende del codice, senza
  nessun titolare assegnato.

**`MexalCustomerSearchService` (236 righe)** — la lettura dell'anagrafica.

- 🟢 Costruisce il filtro delta `data_ult_mod >=` concordato e mappa
  **quattordici** campi cliente Mexal su `Account`, inclusi `codice_sdi`, `pec` e
  un IBAN ricostruito.
- 🔴 **Nulla viene salvato.** I record `Account` mappati tornano in memoria.
  **Nessuna DML, nessuna upsert, nessun match su `Codice_Cliente_Mexal__c`.**
  Il [#116](open-items.it.md) ottiene una lettura, non una sincronizzazione.
- 🔴 **Il job notturno è commentato per scelta**, e il codice dichiara il proprio
  blocco: _"Automatic daily search is intentionally paused while the Mexal sync
  schedule and date window are finalized."_ Quella finestra è senza specifica dal
  03/09.
- 🔴 Il payload di riassegnazione agente non è mappato; il blocco del
  [#117](open-items.it.md) è intatto.
- ⚠ **Una mappatura da verificare prima del merge:** `IBAN__c` preferisce
  `banca_appoggio` all'IBAN ricostruito, quindi nel campo IBAN potrebbe finire il
  _nome_ di una banca. Letto dal codice, non confermato su una risposta reale.

**Il resto del commit.** 🟢 **La decisione non prezzata del 03/09 sulla
traduzione in italiano** viene eseguita: tutte le stringhe visibili di
`opportunityCustomPath`, `quoteCreateTranche`, la quick action `Crea Tranche` e
due eccezioni Apex. 🟢 Due correzioni funzionali sull'editor delle tranche: le
tranche in cancellazione non fanno più scattare il controllo "già assegnata", e
una tranche vuota è cancellabile anche in modifica. 🔴 **Nessun valore di stato
di Opportunity o Quote è cambiato** — solo le etichette intorno: il disaccordo
sugli stati Quote del [#59](open-items.it.md) resta intatto.

### 34.2 🔑🔴 La credenziale WEBAPI Mexal è finita in una DM Slack

Aurel Mrruku ha inviato ad Anita Aga **`Mexal Dev v.2.postman_collection`** alle
**14:45:51 CEST**. **Tutte e quattordici le richieste portano l'header
`Authorization` Passepartout attivo.** **Terza credenziale circolata in chiaro in
sette giorni**, dopo il JWT WooCommerce (04/09) e la password di sandbox
pronunciata in una trascrizione Gemini (08/09) — tre segreti, tre canali, tre
persone. Il fattore comune è che il progetto **non ha un posto concordato dove
metterne uno**.

⚠ **Il valore non è in questo repository e non deve mai esserci.** È registrato:
che esiste, di che tipo è, dove è finito e quando.

🟢 Il codice scritto da essa tre ore dopo fa la cosa giusta — vedi 34.1. Quindi la
credenziale non avrebbe avuto bisogno di viaggiare.

### 34.3 Che cosa risolve la collection

È la prima formulazione leggibile del contratto Mexal, e muove cinque righe.

- ✅ **`azienda` è `PIE`, non `PE`.** Il verbale del 07/09 conteneva una svista di
  trascrizione; la voce del 15 luglio delle note diceva `PIE` da sempre. Ora i due
  artefatti concordano.
- 🔴 **`anno` è sbagliato in due direzioni.** La collection fissa `Anno=2025`; il
  codice invia `Date.today().year()`, quindi `2026`. Sono usciti a tre ore di
  distanza e **nessuno ha deciso**. La domanda originaria — è un selettore di anno
  fiscale, e che succede al confine — resta non posta.
- 🟢 **Il [#125](open-items.it.md) ha risposta**: `Modifica Cliente` è
  **`PUT /clienti/{codice}`** con il corpo completo, chiavato sul codice cliente
  Mexal. 🔴 Resta aperto: il codice costruito è vincolato a POST su `/ricerca` e
  **non può emettere una PUT**.
- 🔴 **Il [#110](open-items.it.md) ha risposta negativa**: il corpo di creazione
  `ordini-clienti` porta `sigla`, `serie`, `numero`, `cod_conto`,
  `data_documento` e cinque array di riga — **nessun `cod_agente`, nessuna `zona`,
  nessun `classificatore rete`**. Il codice agente lo porta solo il _cliente_.
  **Questo contraddice la regola di congelamento delle provvigioni sull'ordine
  concordata il 03/09**: una riassegnazione successiva riattribuirebbe
  retroattivamente ogni ordine passato. ⚠ È la lettura di una collection, non una
  dichiarazione di Mexal — **chiedere a Mirko Merendi di Kreosoft.**
- 🟢🔴 **[#50](open-items.it.md) — la tranche ha finalmente un meccanismo Mexal.**
  Una rata è un'**evasione `FT`** di righe d'ordine indicate a una data, con dieci
  riferimenti all'`OC` di origine. 🔴 **Ma il corpo dell'ordine non porta alcuna
  `data di scadenza` di riga** — proprio il campo che la PR #37 aveva propagato su
  `OrderItem` il giorno prima. Non riconciliato.
- 🟢 **L'ambiguità di 24 ore del [#109](open-items.it.md) è sciolta dalla build** —
  `Account.Codice_Destinatario_SDI__c`, Testo(7), _"restituito da Mexal"_. Mexal,
  non Anticipay.
- 🟢 Corroborati anche: gli agenti sono `POST /risorse/fornitori/ricerca`; la
  lettura fatture è il doppio passo N+1; `scadenzario/ricerca` esiste ed è
  filtrabile per codice cliente. ⚠ `serie: 10` ovunque — la serie di **test**.

### 34.4 🔴 Copertura: +496, e la prima classe di callout nel brief

| Classe                       | Righe nuove | Test    |
| ---------------------------- | ----------- | ------- |
| `MexalSearchCalloutService`  | 260         | nessuno |
| `MexalCustomerSearchService` | 236         | nessuno |

Stima oltre le **4.182 righe, ancora zero coperte**, ultima esecuzione reale dei
test Apex **ancora il 4 agosto**. 🔴 `MexalSearchCalloutService` è una classe di
**callout HTTP** — la categoria che richiede `HttpCalloutMock`, o il percorso
`Use_Mock__c` dello scaffolding di casa. ⏸ **Registrato, non agito. Nessuna classe
di test scritta né proposta.**

### 34.5 ⚠ Secondo giorno di silenzio sulla collection WooCommerce

Il sollecito del 09/09 è **ancora senza risposta**, e la trasferta aziendale non
lo spiega più da sola: **il 10/09 Andrea Di Cicco è stato attivo nella stessa DM
alle 14:44–14:47 CEST**, su altri clienti. Sabatino Rinaldi ha ancora la
collection **pre-filtro**, **il JWT a sessant'anni non è stato ruotato**, non è
tornato alcun esito di test ([#102](open-items.it.md)), e **gli UAT iniziano fra
tredici giorni**. ⚠ Quel pomeriggio si è mossa una collection _Mexal_: non è
questa.

### 34.6 Tutto il resto nella finestra

**Niente.** Nessun messaggio Pienissimo su Gmail; l'elemento Pienissimo più
recente su Drive è ancora dell'08/09 e né il `.drawio` né il workbook si sono
mossi; Fathom non ha registrato riunioni; `#tproj-pienissimo` tace dal 04/09 e il
suo blocco di stato riporta ancora **go-live 6 ottobre**, tre giorni dopo lo
spostamento del registro al 21 ottobre.

## 35. Aggiornamento 11/09/2026 — l'integrazione Mexal inizia a scrivere

Fonte: `DevMain` a `c9a0b7e`, letto direttamente. **Tutte le fonti esterne non
hanno restituito nulla**: nessuna mail Pienissimo, nessun movimento su Drive,
nessuna registrazione Fathom, nessun messaggio Slack su questo progetto. L'intera
sezione proviene dal repository e da GitHub.

### 35.1 Due merge, e il secondo supera una soglia

**La PR #39 è stata unita alle 10:27 CEST** (`b9cfc1b`), portando sul branch di
lavoro l'Apex di lettura Mexal del giorno precedente. Poi la **PR #41** /
**`80420cf`** (Anita Aga, _"Added logic for API calls (Ricerca,Creazione,Modifica)
rebuilt the Integration Configuration object."_) è stata pushata alle **17:57**,
aperta alle **17:58** e **unita alle 18:05 CEST** — **sette minuti, nessuna
descrizione, nessuna revisione**. **32 file, +1.326 / −193 righe.**

**È il primo codice del progetto che scrive su Mexal.**

### 35.2 🟢 Il blocco di sola lettura è stato esteso, non rimosso

`MexalSearchCalloutService` ha ora due allow-list anziché una: `READ_ONLY_ACTIONS`
(`Mexal_Clienti_Ricerca`, `Mexal_Articoli_Ricerca`), che continua a rifiutare ogni
path non terminante in `/ricerca` e ogni metodo diverso da `POST`; e la nuova
`WRITE_ACTIONS` (`Mexal_Clienti_Creazione`, `Mexal_Clienti_Modifica`) con una
propria validazione. Un'azione di lettura non può raggiungere un endpoint di
scrittura, e la superficie di scrittura è esattamente due azioni nominate.
L'autenticazione tramite Named Credential è invariata e il segreto continua a non
finire in `Integration_Log__c`.

### 35.3 🟢 `MexalCustomerCreateService` — il percorso di creazione

`createForAccount` è raggiungibile da una nuova azione rapida
**`Crea_Cliente_Mexal`** sull'Account. Invia `codice = '501.AUTO'`, quindi **è
Mexal ad assegnare il numero cliente**; il codice generato viene poi recuperato
dagli header della risposta (qualsiasi header che contenga `codice`, `cliente` o
`customer`, altrimenti l'ultimo segmento di path di `Location`), con fallback sul
body, e **scritto su `Account.Codice_Cliente_Mexal__c`**.

🟢 **L'errore di `partita IVA` duplicata registrato il 7 settembre è gestito**: il
dettaglio dell'errore viene interpretato e viene restituito **il codice Mexal del
cliente in conflitto**, con un messaggio in italiano, anziché un'eccezione opaca.

### 35.4 🟢🔴 OI-116 ottiene la DML e mantiene il suo blocco

La lettura anagrafica ora **persiste**: `Database.update` e `Database.insert` su
`Account` a successo parziale, errori raccolti riga per riga, record type
**`Azienda`** sugli insert, **corrispondenze ambigue saltate anziché indovinate** e
`Name` vuoto rifiutato.

🔴 **Il job notturno resta commentato**, con lo stesso identico blocco nel codice:
_"paused while the Mexal sync schedule and date window are finalized."_ La riga
passa quindi da _una lettura, non una sincronizzazione_ a **una sincronizzazione
senza schedulazione**: ciò che manca non è più codice ma la **finestra di
sincronizzazione e il watermark**, non specificati dal 3 settembre.

### 35.5 🔴 OI-125 costruita, OI-117 esposta

**OI-125: `PUT /clienti/{codice}` esiste e nessuno la chiama.** Un Account già
collegato solleva un'eccezione, e la chiamata di aggiornamento resta subito sopra
come blocco commentato intitolato _"Future Modifica Cliente path"_.

**OI-117 è l'esposizione reale della giornata.** Due scrittori popolano ora il
codice Mexal, e **il blocco che questa riga esiste per specificare non è ancora
stato costruito** — nessuna regola di validazione, nessun controllo a livello di
campo. Una modifica utente effettuata dopo l'arrivo del codice Mexal può essere
sovrascritta dalla sincronizzazione senza lasciare traccia.

### 35.6 🔴 L'oggetto di configurazione è stato rinominato e cambiato di tipo

`Integration_Configuration__c` è diventato **`Integration_Configuration2__c`**, e
una custom setting di tipo **Hierarchy** è diventata di tipo **List**; la
risoluzione `SetupOwnerId` per utente/profilo/organizzazione è stata eliminata a
favore di `ORDER BY Name LIMIT 1`. La rinomina è con ogni probabilità obbligata —
Salesforce non consente la conversione tra i due tipi — ma il **suffisso `2` è
ormai permanente** in ogni classe, nel permission set e nei layout.

🔴 **Ancora zero righe, ancora nessun referente, e ora ne servono quattro con nome
esatto.** Che fine abbia fatto l'oggetto originale nell'org non è registrato da
nessuna parte.

### 35.7 🔴 Il riferimento alla credenziale non distribuibile è arrivato su `DevMain`

`Full_Permission` concede `Mexal_External_Credential-Mexal_Principal` e il
repository continua a non avere **alcuna directory `namedCredentials/` o
`externalCredentials/`**. Ieri la cosa era su un branch non unito; **ora è sul
branch di lavoro**, quindi un deploy pulito di `DevMain` su un'org nuova fallisce
su quel permission set. **A dodici giorni dallo UAT, è il difetto aperto meno
costoso del progetto.**

### 35.8 ⚠ Una decisione arrivata fuori dalla sweep

`80420cf` ha anche committato direttamente una nota di decisione: il **primo
Ordine di un Account esegue una chiamata Anticipay in coda, poi l'aggiornamento
dell'Account, poi la creazione del cliente su Mexal, poi l'Ordine**; gli Ordini
successivi saltano Anticipay e prendono il percorso `Modifica`. La fonte
dichiarata è un'istruzione diretta a una sessione agent, e **nessuna fonte
analizzata la corrobora**.

🔴 **Ciò che è stato rilasciato non la segue**: un pulsante sincrono sull'Account,
senza passaggio Anticipay, senza coda e senza trigger sull'Ordine. La nota stessa
dichiara di non attivare il flusso. **La regola è registrata; non è costruita.**

### 35.9 🔴 Copertura

**30 classi Apex, 8.193 righe**, misurate dal repository. **L'ultima esecuzione
dei test Apex resta il 4 agosto**, trentotto giorni e quattro merge fa — e il
perimetro include ora una classe che **crea record in un ERP esterno**. Registrato
come perimetro; nessuna azione intrapresa.

## 36. Aggiornamento 14/09/2026 — verifica org: la catena ordine-Mexal esiste, ma solo nell'org

> ⚠ **Questa sezione registra solo lo STATO DEL BUILD.** Supera le affermazioni
> delle sezioni precedenti su ciò che **esiste** nell'org. Non supera il
> resoconto di ciò che è stato **concordato**: una decisione resta presa anche
> dove l'implementazione la contraddice.

Verifica in sola lettura di **Pienissimo UAT** (`00DMA000004nMMr2AM`, sandbox
parziale, API 68.0) del **14/09/2026, 10:51Z**, contro `force-app/` su `DevMain`
a `cc3c571`, worktree pulito. **335** chiavi di componente del repository
confrontate con **1.218** componenti dell'org. Metodo: listing Metadata API,
Tooling `FieldDefinition` / `FieldPermissions` / `ObjectPermissions` /
`ApexCodeCoverageAggregate` / `ApexClass.Body`, `CronTrigger`, `AsyncApexJob`,
`FlowDefinitionView` e aggregati SOQL mirati. Nessun test eseguito, nessun
deploy, nessun dato dell'org modificato.

### 36.1 🔴 Il punto principale: nove classi Apex esistono nell'org e in nessun branch

Tra le **09:12 e le 10:33 UTC** di quella mattina sono state create nell'org da
Aurel Mrruku **nove classi Apex** per circa **28.000 caratteri**, insieme a due
campi su `Order`. **Nulla di tutto ciò è in questo repository.**

| Classe                           | Creata (UTC) | Ruolo                                       |
| -------------------------------- | ------------ | ------------------------------------------- |
| `OrderMexalIntegrationService`   | 09:12        | Orchestra la catena                         |
| `OrderMexalIntegrationQueueable` | 09:12        | Un queueable per passo                      |
| `MexalOrderSendService`          | 09:12        | Invia l'ordine a Mexal                      |
| `MexalHttpClient`                | 09:44        | Il trasporto                                |
| `MexalIntegrationLogger`         | 09:44        | Scrive `Integration_Log__c`                 |
| `MexalCustomerSyncBatch`         | 09:44        | Il batch notturno anagrafiche               |
| `MexalCustomerSyncScheduler`     | 09:44        | Il suo `Schedulable`                        |
| `MexalSyncCursorService`         | 09:44        | Il watermark di sincronizzazione            |
| `MexalCustomerUpdateQueueable`   | 10:33        | Rimanda a Mexal una modifica amministrativa |

Con esse sono solo-org anche `Order.Mexal_Integration_Status__c` e
`Order.Mexal_Order_Number__c`. È la **quarta** occorrenza del modello solo-org e
di gran lunga la più estesa.

### 36.2 🟢 Ciò che è stato costruito è corretto, e risponde a tre righe aperte

`OrderTriggerHandler.afterInsert` nell'org accoda la catena, che esegue un passo
per job:

```
Mark Running → [Anticipay, solo primo ordine] → Cliente Mexal → Ordine Mexal
```

- **La decisione di sequenziamento dell'11/09 è costruita.** Il "primo ordine" è
  determinato interrogando gli Ordini precedenti dell'Account, non assunto. Il
  passo Anticipay viene saltato se l'Account è già consolidato e **il suo
  fallimento non blocca**: viene loggato e Mexal prosegue.
- **Il #125 ha il suo chiamante.** Un Account già collegato passa ora da
  `updateForAccount` — **la PUT**. Il commento a blocco dell'11/09 è sparito. Un
  ordine non primo senza codice Mexal solleva eccezione invece di duplicare.
- **Il #116 ha ottenuto batch, scheduler e watermark.** `MexalSyncCursorService`
  è il cursore delta su cui quella riga era bloccata dal 03/09.
- I fallimenti sono intercettati per passo, loggati con il nome del passo, e
  **gli ordini rimanenti proseguono**.

### 36.3 🟢 Lo scaffolding di integrazione è configurato — ogni affermazione "zero righe" è ritirata

`Integration_Configuration2__c` contiene **sei righe**: `Anticipay_Account_Check`,
`Mexal_Clienti_Ricerca`, `Mexal_Clienti_Creazione`, `Mexal_Clienti_Modifica`,
`Mexal_Articoli_Ricerca`, `Mexal_Ordini_Creazione`. **Tutte e quattro quelle che
il #116 indicava come necessarie per nome esatto sono presenti.**
`Integration_Log__c` contiene **85** righe (45 marcate errore, 40 no). L'org ha
**tre** named credential.

**Ogni affermazione "zero righe" dal §25 al §35 è superata.** I valori delle
righe non sono stati letti deliberatamente: contengono endpoint e principal.

### 36.4 🔴 Nulla è schedulato, e nulla è mai stato eseguito

- L'org ha **sette righe `CronTrigger` e sono tutte job di piattaforma
  Salesforce**. `MexalCustomerSyncScheduler` non è mai stato schedulato. **Il
  #116 mantiene la sua diagnosi — una sincronizzazione senza schedulazione — ma
  ora è una sola chiamata `System.schedule`, non una decisione.**
- **Tutti i 30 Ordini hanno `Mexal_Integration_Status__c` vuoto** e nessun
  `OrderMexalIntegrationQueueable` compare in sette giorni di `AsyncApexJob`. Solo
  `MexalCustomerUpdateQueueable` è stato eseguito, **una volta**. **Due** Account
  hanno un codice Mexal.

### 36.5 🔴 Un deploy da `DevMain` annullerebbe silenziosamente la catena

L'`OrderTriggerHandler.afterInsert` del repository chiama
`AnticipayOrderAutomation.enqueueForFirstOrders`; quello dell'org chiama
`OrderMexalIntegrationService.enqueueForCreatedOrders`. **Un deploy di `DevMain`
in questo org oggi riporta la catena al comportamento precedente e lascia nove
classi orfane.** Tre classi del repository sono state inoltre modificate
nell'org: `MexalCustomerCreateService` è stata ripuntata su `MexalHttpClient`,
una classe che in git non esiste.

### 36.6 🔴 Al #117 si è risposto costruendo l'opposto

`AccountTriggerHandler.afterUpdate` nell'org osserva `Email__c`, `Phone`,
`Partita_IVA__c` e `Name` su un Account che porta un codice Mexal e **spinge la
modifica su Mexal**. Il #117 era stato registrato come _Concordato_ il 03/09 come
**blocco in sola lettura**. La condizione scatenante coincide; la risposta è
l'opposta. **Nessun verbale, nessuna nota di decisione.** L'esposizione alla
sovrascrittura silenziosa è **raddoppiata, non chiusa**: il batch notturno in
entrata e questa spinta in uscita scrivono gli stessi campi senza alcuna regola
di conflitto.

### 36.7 🔴 Il disallineamento del sorgente è più che raddoppiato

Confrontati i corpi di tutte le **76** classi e trigger non gestiti: **27 uguali,
12 divergenti** — contro 4 divergenze dell'08/09. **Otto differiscono a livello
di token**: `ParticipantRegistrationController`, `EventInvitationService`,
`OrderTriggerHandler`, `AccountTriggerHandler`, `MexalCustomerSearchService`,
`MexalSearchCalloutService`, `MexalCustomerCreateService`, `AccountTrigger`.
Quattro differiscono solo nella formattazione. **Nessun componente è solo nel
repository** nei dodici tipi confrontati in entrambe le direzioni: tutto ciò che
sta in `force-app/` è deployato.

### 36.8 🔴 Due permission set rompono ora un deploy pulito

`Full_Permission` concede `Mexal_External_Credential-Mexal_Principal` e
`Integration_Management` concede `Anticipay_External_Credential-Anticipay
Principal`. `force-app/` **non ha alcuna cartella `namedCredentials/` né
`externalCredentials/`**. Un deploy pulito fallisce **due volte**.

### 36.9 🔴 Copertura

`ApexCodeCoverageAggregate`: **0 coperte, 4.737 non coperte, 0%, 60 voci** —
contro **2.957 su 42** dell'08/09. **+1.780 righe non coperte in sei giorni**, il
salto più ripido registrato, e i nuovi arrivati sono classi di callout che
scrivono su un ERP esterno. Ultima esecuzione dei test ancora **4 agosto**.
Registrato come brief; nessuna azione intrapresa.

### 36.10 ⚠ Invariato dall'08/09

**43** prodotti che generano biglietti, **3** con una mappatura edizione attiva —
**40 non mappati** (#121). **3** inviti, tutti Pending/Ready, **tutti senza
destinatario**. **15** Asset, **0** con QR id. `AnticipayErrorNotificationService`
indirizza ancora una casella di sviluppo ROMI hardcoded (#119). **Nessun Flow
scritto dal progetto**: tutti i 66 flow attivi sono standard Salesforce o
template gestiti.

## 37. Aggiornamento 14/09/2026 (sera) — la catena che esisteva solo nell'org arriva in source control, insieme al blocco

Sette ore dopo che la verifica org del mattino aveva segnalato l'intera
integrazione ordine-Mexal presente nell'org e in nessun branch, **`e06a1b4`**
(Anita Aga, push alle 18:05 CEST su `DevAnita`) l'ha portata in source control.
**La PR #43 è stata aperta alle 16:06Z ed è aperta e non mergiata** alla data di
questa verifica. **40 file, +2.057 / −143.**

Letto solo dal commit. **L'org non è stata aperta questa sera**: ogni affermazione
qui sotto è evidenza di repository, salvo dove cita la verifica del mattino.

### 37.1 🟢 Otto delle nove classi presenti solo nell'org sono ora committate

`OrderMexalIntegrationService` · `OrderMexalIntegrationQueueable` ·
`MexalOrderSendService` · `MexalCustomerSyncBatch` · `MexalCustomerSyncScheduler` ·
`MexalSyncCursorService` · `MexalCustomerUpdateQueueable` ·
`MexalIntegrationLogger` — più `Order.Mexal_Integration_Status__c` e
`Order.Mexal_Order_Number__c`.

### 37.2 🟢 Il repository non contraddice più l'org

`OrderTriggerHandler.afterInsert` chiama ora
`OrderMexalIntegrationService.enqueueForCreatedOrders` e
`AnticipayOrderAutomation.cls` è **eliminata**. Il rischio «un deploy da `DevMain`
riporta indietro la catena e lascia orfane nove classi» finisce quando la PR #43
viene mergiata — e **non prima**.

### 37.3 🟢 Il blocco di OI-117 esiste, e con esso una regola di conflitto

Una regola di validazione **attiva** su Account, `Lock_Mexal_Synced_Admin_Fields`,
rifiuta tredici campi amministrativi agli utenti non amministratori una volta
valorizzato `Codice_Cliente_Mexal__c`, con un messaggio in italiano che rimanda
all'amministrazione. I campi commerciali restano fuori, come richiesto dalla
sessione del 3 settembre.

Separatamente, `AccountTriggerHandler.setBypassMexalCustomerUpdate` è un flag di
soppressione impostato da `MexalCustomerSearchService` attorno alla DML della
sincronizzazione in entrata: la lettura notturna **non può** rimbalzare in uscita
attraverso la push. Il ciclo di eco è chiuso.

🔴 **Restano due lacune.** Il principal è `$Profile.Name <> "System
Administrator"` — un nome di profilo letterale, non il raggruppamento
amministrazione richiesto dalla sessione. E **il blocco copre tredici campi
mentre la push ne copre quattro**: un amministratore che modifica
`Codice_Fiscale__c`, `PEC__c`, `Codice_Destinatario_SDI__c` o l'indirizzo di
fatturazione cambia Salesforce e non Mexal, in silenzio.

### 37.4 🟢 Il watermark di OI-116 ha una memoria, e un gemello per gli articoli

Quattro campi su `Integration_Configuration2__c` — `Last_Successful_Sync__c`,
`Last_Sync_Status__c`, `Last_Sync_Error__c`, `Initial_Sync_Lookback_Hours__c`.
`MexalSyncCursorService` legge il primo e ripiega sulle ore di lookback a freddo.
**La finestra di sincronizzazione non specificata dal 3 settembre è ora una riga
di configurazione.**

Con esso sono arrivati `MexalArticleSyncBatch` e `MexalArticleSyncService` (534
righe), azione `Mexal_Articoli_Ricerca`, che fanno upsert degli articoli Mexal su
`Product2` per `External_Product_Code__c` e **scartano — senza fondere** — un
codice che collide con un prodotto non Item. 🔴 **Non è la mappatura edizioni**:
40 dei 43 prodotti che generano biglietti restano non mappati (#121).

🔴 **Nulla è schedulato.** Committare uno `Schedulable` non lo schedula.

### 37.5 🟢 Le named credential arrivano in source, senza i loro segreti

`namedCredentials/Mexal` e `Anticipay`, e le due external credential. Gli header
di autenticazione sono **riferimenti a merge field**
(`$Credential.<nome>.<parametro>`): il token resta nell'org — esattamente la forma
che il rischio chiedeva. 🔴 **`DocuSign` è ancora solo nell'org**, e nulla di
tutto questo è su `DevMain`.

### 37.6 🟢 La PUT è stata eseguita contro Mexal, e la PATCH non esiste

DM Slack, 14/09: Aurel Mrruku ha eseguito un aggiornamento cliente **da
Salesforce** ed è andato a buon fine (12:07:44); `PUT /clienti/{codice}`
restituisce **204 No Content** con i dati utili negli header; e Andrea Di Cicco ha
confermato alle 15:18:38 che **la PATCH non esiste**. 🔴 L'obiezione dello stesso
Aurel — una PUT a corpo pieno può sovrascrivere i campi che Mexal compila da sé —
**resta senza risposta**.

🔴 **Il test è stato eseguito su Mexal in produzione.** _"ricordati che è sempre
produzione"_ (Andrea Di Cicco, 12:07:03), dopo che Aurel aveva già creato lì un
record cliente da Salesforce. In tutto questo record non esiste alcun ambiente di
test Mexal.

### 37.7 🔴 Ciò che il commit non risolve

`MexalHttpClient` **non è committata né referenziata** in nessun punto del diff,
mentre la verifica del mattino l'aveva trovata nell'org con
`MexalCustomerCreateService` ripuntata su di essa. Quello che è arrivato è una
versione **riconciliata**, non un retrieve grezzo — ⚠ dedotto da due registrazioni,
non verificato contro l'org. La PR #43 non ha **né descrizione né review**, terza
PR Mexal consecutiva. E la **copertura**: +2.057 righe sopra lo 0 coperte / 4.737
non coperte / 0% del mattino, ora comprensive di due batchable, due queueable e un
percorso asincrono guidato da trigger. Solo registrazione.

## 38. Aggiornamento 15/09/2026 — tre pull request in un giorno, e l'integrazione viene spenta in UAT

La giornata di rilascio più consistente del progetto, e il giorno in cui la sua
integrazione centrale ha smesso di essere eseguibile nell'ambiente che dovrebbe
accettarla.

### 38.1 🟢 PR #43 mergiata — il rischio di custodia è chiuso

`23f1375`, **08:07:04Z**. L'intera catena ordine → Mexal, la regola di validazione
dell'OI-117, la sincronizzazione articoli ed entrambe le named credential sono su
`DevMain`. L'`org-status-check` del 15/09 lo conferma dall'altro lato: **tutte le
48 classi e trigger Apex del repository sono deployate, 44 equivalenti a livello
di token rispetto a UAT**, e `MexalHttpClient` è assente da entrambi i lati —
quindi la questione della classe orfana del 14/09 si risolve con **nessun orfano**.
Il rischio «un deploy da `DevMain` annulla silenziosamente la catena» è finito.

Finisce anche il **fallimento di deploy sul permission set**: `Full_Permission` e
`Integration_Management` referenziano la external credential Mexal, e ora
`namedCredentials/` esiste nel sorgente con i segreti lasciati nell'org come
riferimenti a merge field. 🔴 **DocuSign resta solo nell'org.**

### 38.2 🔴 `1830fce` — e la catena non gira in UAT

Cinque minuti prima di quel merge sono entrate otto righe, con il messaggio
_"Added an check to not do the callout on order creation"_:

```apex
public static void enqueueForCreatedOrders(List<Order> newOrders) {
  if (isSandbox()) { return; }
```

**La UAT è una sandbox.** Il trigger scatta e a valle non succede nulla: nessun
passaggio Anticipay, nessuna creazione cliente, nessuna creazione ordine, nessun
campo di stato, nessuna riga di log. Spiega esattamente il _«tutti i 31 Order
hanno lo stato integrazione Mexal vuoto»_ del controllo org: è comportamento
voluto.

🟢 Letto come risposta al **rischio dell'ERP di produzione** registrato la sera
prima, è la cosa responsabile da rilasciare: un ordine in UAT non può più creare
un ordine vero nel sistema di fatturazione di Pienissimo. ⚠ **Questa lettura è
dedotta** — il messaggio di commit non lo dice, la PR #43 non ha descrizione, e
nessun messaggio su alcun canale ne parla.

🔴 **La UAT va dal 23 settembre al 13 ottobre; il go-live è il 21 ottobre.** La
prima esecuzione end-to-end della catena a partire da un ordine avverrebbe quindi
**in produzione, dopo l'accettazione**. Un meccanismo più fine esisteva già e non
è stato usato — `buildEndpoint` sceglie tra una named credential di sandbox e una
di produzione dal 10 settembre, e lo stesso custom setting porta `Use_Mock__c`. E
il guard è asimmetrico: una sandbox può ancora scrivere **clienti** su Mexal in
produzione, che è proprio ciò che è già successo il 14 settembre.

### 38.3 🟢🔴 PR #44 mergiata — la pagina partecipanti passa ai token, e acquisisce una scrittura pubblica

`f51365b`, **13:43:52Z**, Rexhina Hysi. **+2.487 righe.** Il lavoro su inviti e
partecipanti che il controllo org del 15/09 segnalava come divergente dal sorgente
è ora **nel** sorgente: `ContactTriggerHandler`, un
`ParticipantRegistrationController` riscritto, `Event_Invitation__c.Token__c`, le
date evento su Campaign, una record page Campaign e una Contact, e `Rinuncia` come
stato Asset reale. Il commit porta con sé anche la propria nota di recap in
`notes/objects/` — la **terza** volta che una decisione arriva in questo
repository attraverso un commit di codice.

🟢 **Il link di invito è ora un token opaco per invito** — 64 caratteri
esadecimali da `Crypto.generateAesKey(256)` — al posto degli id Account e Campaign
in chiaro. Questo **supera di fatto BIG-18**, e ora lo dicono sia i due documenti
in prosa sia il registro.

🔴 **La stessa pagina può portare un ordine a `Incassato`.**
`ParticipantRegistrationController` è `public without sharing` ed espone
`markOrderIncassato(String token)`, reso come pulsante **«Segna ordine
incassato»** sulla landing pubblica. Il token è robusto; il problema è che cosa
autorizza — uno stato di pagamento, impostato da un utente guest, senza scadenza,
senza revoca se non invalidando il link già inviato, e senza traccia di chi sia
stato. **Nessun requisito lo autorizza e nessuno ne ha parlato.** Nuova riga
**#136**.

### 38.4 🟢 PR #45 aperta — finalmente il roll-up delle tranche

`400c195`, **16:07:59Z**, Anita Aga, **aperta**. **+2.290 righe, sette classi Apex
nuove.** `OrderItemTriggerHandler` ricalcola una tranche ogni volta che cambia la
tranche o lo stato di pagamento Mexal di una riga e la porta a `Pagata` **solo
quando tutte le righe sono `Paid`** — `ORD-03` e `AC-06` alla lettera, ed è
proprio lo scrittore che quella mattina il controllo org dava per mancante. Lo
stato per riga arriva da Mexal tramite `MexalScadenzarioSearchService` e
`MexalInvoiceOrderLineMappingService`; `MexalOrderMappingService` riscrive sulle
coordinate del documento Mexal sull'Order e sulle sue righe.

🟢 **Il principal dell'OI-117 è corretto** — la regola di validazione passa da un
nome di profilo letterale a `NOT($Permission.Edit_Mexal_Synced_Admin_Fields)`
contro un nuovo custom permission, che è ciò di cui «modificabili solo
dall'amministrazione» ha bisogno. 🔴 **Nessun permission set lo concede ancora**,
il che blocca i campi per tutti, amministrazione compresa.

🔴 **Un terzo batch non schedulato.** `MexalMaggazinoSyncBatch` si aggiunge ai
batch clienti e articoli su uno scheduler che **ancora nessuno invoca**. Esistono
sei righe `Integration_Configuration2__c`; **nessuno dei 7 job schedulati
nell'org è Mexal.** La finestra di sincronizzazione è non specificata da dodici
giorni.

### 38.5 🔴 Copertura, e la prima esecuzione dei test in quarantadue giorni

Il controllo org del 15/09 registra un'esecuzione su UAT: **37 passati, 4
falliti** — tutti e quattro metodi di `OrderTriggerHandlerTest`, **bloccati dalle
mappature edizione mancanti del #121**, dove 40 prodotti su 43 che generano
biglietti sono ancora non mappati. Copertura **0 coperte / 5.095 non coperte /
0%**, e quello snapshot **precede entrambe le pull request della giornata**. Il
repository contiene ora **40 classi Apex, tre delle quali di test**, e la
superficie non testata comprende ora una scrittura sullo stato Ordine
raggiungibile da utente guest. **Solo brief — nessun test scritto, proposto o
abbozzato.**

## 39. Aggiornamento 16/09/2026 — il cliente ha aperto anagrafica prodotti e preventivi, e un pulsante è sparito senza una decisione

La quinta sessione di data model è durata **2h21m30s** contro una prenotazione
di due ore e ha coperto più terreno di ogni precedente. Sul fronte delivery: PR
#45 mergiata, una pull request aperta, e l'evidenza più grave del 15 settembre
rimossa dal codice da qualcuno che non ha lasciato traccia del perché.

### 39.1 🟢 Data Model Parte 5 — dieci decisioni su prodotti, preventivi e testate ordine

**16 settembre, 11:00 CEST, con il cliente.** Elena Spini, Elisa Migliano e
Aurel Mrruku per tutta la durata; **Fabrizio Paganelli è entrato, ha salutato ed
è uscito verso 00:06**; **Sabatino Rinaldi non ha partecipato**. Verbale
completo: [la nota di sessione](../notes/meetings/2026-09-16%20Data%20Model%20Parte%205.md).

**Anagrafica prodotti.** Eliminati i campi superflui (`tassabile`, costo
commissione, quantità, date di vendita) — secondo la normativa di **San Marino**
l'IVA non si applica e l'anagrafica articoli Mexal usa codici di esenzione
fissi. Unità di misura **`NR`, numeri interi**. **Lo stato attivo del prodotto è
di Salesforce**: i prodotti nascono sempre attivi, la disattivazione è manuale e
Mexal non la sovrascrive mai; un prodotto disattivato sparisce da nuovi
preventivi e bundle ma resta sugli ordini storici. **La `natura` di Mexal si
mappa su due checkbox Salesforce** — `genera biglietto` e `is bundle` — tramite
una trasformazione custom. `tipo biglietto` assume `Executive` / `Gold` /
`Diamond`, **non obbligatorio**; `Academy` ricade in `categoria statistica`.
`gruppo merceologico` resta come picklist vuota. I **`livelli 0–6`** di
riclassificazione diventano picklist.

**Preventivo e ordine.** 🔑 **Un'offerta vinta e il suo ordine accettato sono
congelati** — nessuna riga aggiunta o rimossa, nessun prezzo o codice articolo
modificato, si modifica solo in fase di opportunità e preventivo
([OI-138](../notes/items/OI-138%20Quotes%20and%20orders%20freeze%20once%20the%20order%20is%20accepted.md),
non costruito). **`Tipologia attività` viene creata sull'Account di tipo Locale**
come picklist globale non restrittiva e pre-popola il preventivo, il che rende
obbligatoria lì la selezione del locale. Nome preventivo = numero preventivo +
partita IVA; il numero preventivo è lo stesso codice con cui Mexal fattura.
**Scadenza preventivo a cinque giorni** dall'ingresso in _trattativa_,
modificabile dal tutor. Un preventivo principale perso chiude l'opportunità come
persa con la stessa motivazione. 🔑 **`Codice agente`, `classificatore rete` e
`codice zona` sono storicizzati su preventivo e ordine** — una riassegnazione
successiva sull'Account non raggiunge i record esistenti. La testata ordine
adotta la struttura campi del preventivo; **le righe ordine sono state
rinviate**.

**Rimasto aperto.** Le vendite post-evento dei tutor potrebbero essere **solo
bundle**, in attesa di Sabatino Rinaldi. **I preventivi complessi dei tutor non
hanno un meccanismo per le tranche** — i tutor costruiscono preventivi a più
righe le cui scadenze non coincidono con le fatture mensili Mexal e spiegano le
rate a mano nel campo note del PDF; Elisa Migliano ha chiesto una tabella di
sintesi, Aurel Mrruku ha indicato il limite strutturale, Elena Spini ha portato
il caso di un contratto da ~20.000 € suddiviso in tranche, e si è rinviato a
venerdì. **I link WooCommerce per offerte multiprodotto non in bundle** non sono
testati; i link effettivamente inviati ai partecipanti portano id di bundle
predefiniti.

🔴 **Utenti, Profili, il piano di caricamento iniziale e la tabella Lead non
sono stati aperti — sesta sessione consecutiva**
([OI-24](../notes/items/OI-24%20Data%20model%20workbook.md)).
🔴 **Va sciolto un conflitto di calendario**: la Parte 4 aveva fissato la Parte 6
il 18/09 su Campagne/Lead con Rebecca Marmo; la Parte 5 ha fissato venerdì 18/09
per le righe ordine.

### 39.2 🟢 PR #45 mergiata — il roll-up delle tranche arriva su `DevMain`

`0d2b779`, **08:21:19Z**. `OrderItemTriggerHandler` — `Tranche__c.Pagata__c` vero
solo quando ogni riga è `Paid`, che è `ORD-03` e `AC-06` alla lettera — è sulla
linea principale. Non è mai stato eseguito.

✅ **E una correzione al record del 15 settembre.** La lettura di quella notte
diceva che il nuovo permesso personalizzato `Edit_Mexal_Synced_Admin_Fields` non
era concesso da nulla. Era concesso nello stesso commit che lo creava, in
`Full_Permission.permissionset-meta.xml` righe 43–46; l'affermazione derivava
dagli **hunk di diff** di quel file, che non includono il blocco
`customPermissions`.

🔴 **Il difetto reale è più stretto ed è concreto.** `Full_Permission` è l'unico
permission set in `force-app/` che lo concede, ed è il set sviluppatore ad
accesso totale. Onorare ciò che il 3 settembre è stato promesso
all'amministrazione significa o concedere il permesso da un permission set
**amministrazione** — che in questo repository non esiste — o assegnare
`Full_Permission` all'amministrazione, che sarebbe una regressione di sicurezza
travestita da correzione
([OI-117](../notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)).

### 39.3 🟢🔴 Il pulsante `Incassato` è stato rimosso, su un branch, senza alcuna decisione alle spalle

`4132dab` (Rexhina Hysi, **09:24:55 CEST**, `DEV_ComponentBundle`) — **3
inserimenti, 122 cancellazioni**. `markOrderIncassato`,
`collectLinkedOrderIds`, il flag `canMarkOrderIncassato` e il ciclo che lo
impostava, e il pulsante nella LWC: tutto eliminato. **Nel
`ParticipantRegistrationController` non resta alcuna DML su `Order`.**

🔴 **Non è su `DevMain` e nessuna pull request lo propone.** Il branch ha nel
frattempo accolto altri quattro commit di lavoro non correlato, quindi la
correzione viaggia con loro. La scrittura su `Order.Status` raggiungibile da
guest è ancora su `DevMain` e ancora in UAT.

⚠ **Il perché non è registrato da nessuna parte.** Il report del 15 settembre è
arrivato al gruppo dev alle 23:51 CEST e il commit è delle 09:24 del mattino
dopo; quell'ordine temporale è tutta l'evidenza disponibile. Nessuno ha risposto
al report, nessun canale nomina il pulsante, il commit non ha descrizione. **Una
persona ha agito; nessuna ha deciso** — e **a Elisa Migliano, autorità operativa
sulla fatturazione, non è ancora stato chiesto** se un attore lato cliente debba
mai poter dichiarare incassato un ordine
([OI-136](../notes/items/OI-136%20Public%20participant%20link%20can%20mark%20an%20order%20Incassato.md)).

🔴 **`QuoteAcceptanceController` è invariato** — ancora `public without sharing`
su un `quoteId` nudo, e lo stesso giorno alle 14:21 CEST è stato incollato in
Slack un URL `/gestione-preventivo?quoteId=…` funzionante.

### 39.4 🔴 Entrambi gli interlocutori dell'integrazione sono usciti di scena lo stesso giorno

**Andrea Di Cicco è stato sollevato dal progetto alle 18:04 CEST** — Elena
Spini, _"per ora ti puoi lentamente staccare"_ — con quattro domande alle
spalle: l'aggiornamento JSON e il test send di OI-110 (**14 giorni**), la
collection WooCommerce filtrata di OI-102 (**8 giorni**), l'obiezione senza
risposta sulla PUT di OI-125 e il "chi devo avvisare" senza risposta di OI-135.
Tre delle quattro non sono rispondibili da nessun altro in ROMI
([OI-139](../notes/items/OI-139%20Andrea%20Di%20Cicco%20is%20winding%20down%20with%20four%20integration%20questions%20unanswered.md)).

**Anche Sabatino Rinaldi è irraggiungibile** — in tour con la direzione del
cliente, nessuna risposta su WhatsApp la settimana precedente, secondo Elisa
Migliano alla Parte 5. Deve le due nuove risposte su WooCommerce ed è in attesa
della collection filtrata.

**La UAT apre il 23 settembre, fra sette giorni.**

### 39.5 ⚠ Lavoro in corso, non mergiato

**PR #47** (`7cabe51`, Anita Aga, aperta 16:03:27Z, **aperta**, senza
descrizione) — un endpoint `Indirizzo Spedizione` su
`MexalCustomerCreateService`, un `OpportunityQuoteDefaultsController` con
un'azione a schermo **Nuovo Preventivo**, `Order.Tipo_Ordine__c` e modifiche di
layout: **+883 righe su 13 file.**

**`DEV_ComponentBundle`** (Rexhina Hysi) — oltre alla rimozione del pulsante,
generazione del PDF preventivo per i preventivi in `Bozza` con un campo di
istruzioni di pagamento `Modalita_Pagamento_PDF__c`, un'azione email **Invia per
accettazione**, lavoro sui bundle nei prodotti e il livellamento di `Rinuncia`.
🔴 **Altre due classi fissano a codice le grafie di stato del preventivo**
(`Bozza`, `In Attesa Accettazione`), quattro dal 09/09, mentre la grafia
canonica di [OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md)
resta senza decisione da sette giorni.

⚠ **Dentro quei commit sono arrivate altre due note scritte da sviluppatori** —
`How the Quote acceptance email action works.md` e
`Quote PDF generation for Bozza quotes.md`. Entrambe sono oneste sui propri
limiti ("non deployato né verificato", "nessuna classe di test Apex"). Sono la
quarta e la quinta nota ad arrivare in questo repository tramite un commit di
codice anziché tramite una riunione. Indicizzate come sono, non riscritte.

## 40. Aggiornamento 17/09/2026 — la lacuna sulla posta si chiude senza nulla dentro, e due fonti mai lette vengono finalmente aperte

**Gmail è stato riconnesso** all'inizio di questa sessione, dopo tre run
consecutivi in cui rispondeva _"needs you to sign in again"_ e nessuna query di
posta veniva eseguita. Il watermark della posta era fermo a
**2026-09-11T22:00Z** da cinque giorni: ora è stato spazzato e **il watermark
doppio è chiuso**.

### 🟢 I cinque giorni non controllati non contengono posta del cliente

Una ricerca esplicita per mittente/destinatario sul dominio del cliente
nell'intervallo **11/09 → 17/09** restituisce **zero thread**. L'ultimo messaggio
da chiunque su `@pienissimo.com` è di **Fabrizio Paganelli, 09/09 alle 07:08Z**,
che dava riscontro alla mail di stato di Elena Spini dell'08/09 aggiungendo
Daniela Morgese in copia.

Quindi il rischio che i tre run falliti si portavano dietro — una risposta del
cliente alle quattro decisioni bloccanti dell'08/09 rimasta non letta — **non si
è materializzato**. Il dato è più semplice e peggiore: **il cliente tace via mail
da otto giorni**, e nessuno dei quattro artefatti dovuti per posta è arrivato —
le credenziali WEBAPI Mexal, la lista eventi, i codici articolo solo-bundle, i
prezzi di listino. 🔴 **Nella casella non esiste alcuna mail da Kreosoft**: il
consiglio ricorrente di "chiedere a Mirko Merendi" significa aprire un contatto a
freddo, non rispondere a un thread.

### 🟢 Il workbook del data model è stato letto nella versione di Parte 5

`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`, salvato alle
**11:20:06Z durante Parte 5** e lasciato non letto dal run precedente, è stato
aperto.

**Le decisioni sui prodotti ci sono** — `NR` come unità di misura a numeri
interi, `Categoria statistica` e `Gruppo Merceologico` come picklist di
provenienza Mexal, `Natura` annotata _"genera biglietto SI/NO"_, `Tipo Biglietto`
come `Executive / Gold / Diamond`. 🔑 **`LIVELLO_0` ha finalmente dei valori** —
Eventi, Consulenze, Prodotti, Software, Addebiti — mentre il 03/09 i sette campi
livello risultavano assenti da ogni nota e da ogni sessione verbalizzata. Il
foglio **Preventivo** ha acquisito `Codice_agente`, `Classificatore_rete` e
`Zona`, i campi provvigionali storicizzati.

🔴 **Ma `Tipologia Attività` è diventata obbligatoria e il suo promemoria è stato
cancellato.** La cella è ora marcata `TRUE` obbligatoria e tipizzata `Global
picklist`; il 03/09 riportava _"Picklist non restrittiva >> PIENISSIMO TO DO:
Inserire i valori esistenti"_. Il testo TO-DO non c'è più e **nessun valore lo ha
sostituito**. Il cliente ha rimosso il segnalibro che tracciava il proprio debito
senza saldarlo, e il costo è salito: una picklist globale obbligatoria senza
valori non è nemmeno distribuibile. Quattordicesimo giorno.

🔴 **Le quattro lacune sopravvivono a una sesta sessione.** Il foglio Ordine
contiene ancora solo i campi standard Salesforce più la nota di tre righe secondo
cui l'ordine deve portare `Codice Agente`, `Classificatore Rete` e `Codice Zona`;
`Utenti` e `Profili` non contengono altro che la riga di intestazione, e sono
metà del titolo del file; gli slot di flusso `F-3`–`F-7` e tutte le righe di
caricamento iniziale `C-1`–`C-6` sono ancora vuoti.

### 🔴 Il diagramma di design è stato decodificato dopo cinque run saltati — e non ha assorbito nulla

`Flows & Objects.drawio` risultava non decodificabile da cinque run consecutivi,
sulla base corretta che il lettore Drive restituisce ~178 KB di base64 in
contesto. **Quel vincolo non vale più** — i risultati troppo grandi vengono ora
scritti su file — e il file si è decodificato in tre comandi.

Decodificato nella versione **`2026-09-16T08:42:38Z`**, diciotto minuti prima
dell'inizio di Parte 5: 133.644 byte, tre pagine, tutte le celle di testo
confrontate con il rilievo del 26 agosto.

🔴 **Non una sola decisione da Parte 1 a Parte 5 è presente.** Ricerca condotta
sull'XML grezzo e non su un riassunto: `natura`, `categoria statistica`, `gruppo
merceologico`, `LIVELLO_0`–`LIVELLO_6`, `Executive`, `Diamond`, `Codice_agente`,
`classificatore`, `Tipologia Attività` e ogni termine di congelamento
restituiscono **zero occorrenze**. La modifica del 16/09 era preparazione alla
sessione, non un suo verbale, e nessuna modifica successiva ne ha riportato
dentro l'esito.

🔴 **Il link partecipanti riporta ancora _"Link (con Account ID nel link)"_** e
`token` non compare da nessuna parte nel file. La PR #44 ha sostituito quel
meccanismo il 15/09 con un token a 64 caratteri esadecimali per invito, e la riga
di registro **`BIG-18`** è stata superata esattamente su quella base. **`DGM-2` è
la `source:` citata di diverse righe del registro e ora documenta il design
ritirato**: chi verifica il registro rispetto alla sua stessa fonte troverà la
fonte concorde con il testo ritirato.

Entrambe le celle obsolete dal 26 agosto sono **ancora obsolete**: lo scarto fra
`middleware Pienissimo` e `Anticipay` sulle due pagine, e la regola abbandonata
_"solo una campagna attiva"_. ⚠ Il file inoltre **si contraddice sullo stato
dell'ordine**: `Incasato` (una `s`) è il box di stato su entrambe le pagine,
`Incassato` compare una volta nel blocco delle regole, e l'Apex distribuito usa
`Incassato`. È la stessa classe di difetto di
[OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md), un oggetto
più in là.

🟢 **Resta la formulazione più completa del design dei Lead che esista** — la
macchina a stati, i criteri di qualifica e squalifica, il task automatico a 48 ore
dopo `Non Risponde`, la coda di assegnazione `CODE` e il ramo di
autoqualificazione `LEAD SOURCE: Diretta`. **Chi conduce Parte 6 venerdì dovrebbe
leggere quella pagina per prima.**

### 🟢 Venerdì non è sovrapposto, e il trigger era invertito

Il run precedente segnalava venerdì 18/09 come conteso fra Parte 6
(Campagne/Lead) e le righe d'ordine, chiedendo a Elena Spini di dirimere. Il
calendario lo risolve senza che nessuno debba essere interpellato: **venerdì
ospita un solo evento Pienissimo**, ` [ROMI-PIENISSIMO] - Data Model: Parte 6`,
11:00–13:00 CEST, focus Campagne e Lead, con Rebecca Marmo invitata.

🔴 **Il rinvio cade quindi dal lato opposto a quello temuto.** La tabella Lead non
viene rinviata una sesta volta: ottiene finalmente la sua sessione. **Le righe
d'ordine, rinviate da Parte 5, non hanno alcuna prenotazione**, e il foglio Ordine
non ha alcuna strada per essere completato con lo UAT a sei giorni.

### ⚠ Un allineamento interno del 16/09 che nessun run aveva visto

`Sync flussi Pienissimo`, 16/09 15:00–16:00 CEST, organizzato da Aurel Mrruku con
Rexhina Hysi e Anita Aga. Non ha prodotto note né registrazione, e la sua unica
traccia è la mail di accettazione del calendario — motivo per cui era invisibile
mentre Gmail era fuori uso.

⚠ Corregge una frase del recap precedente. Sulla rimozione del pulsante
`Incassato`, il §39 concludeva _"la sequenza è il report del 15/09 alle 23:51 e il
commit alle 09:24 del mattino dopo — questa è tutta l'evidenza"_. Non lo era: fra
il commit e la sera c'è stata una riunione dei tre sviluppatori. **Questo non
dimostra che il pulsante sia stato discusso**, non esistendo alcun artefatto della
riunione, ma l'affermazione che il record contenesse tutta l'evidenza era
sbagliata.

### ⚠ La ricostruzione su WooCommerce è stata prodotta per dirimere una discussione

Il §39 riportava il testo NotebookLM incollato da Elena Spini il 16/09 fra le
18:51 e le 19:04, ma non ciò che lo precedeva. **Tre messaggi di Aurel Mrruku
alle 15:55–15:56 CEST** contestano direttamente il meccanismo — _"non mi pare di
aver parlato di menu a tendina"_, _"sta cosa che è uscito oggi dei boundle noon
boundle noon mi torna"_, _"mai sentito e disegnato un caso del genere"_.

La sequenza è dunque: **un partecipante contesta il design → viene interrogato
NotebookLM → il riassunto viene incollato → Elena Spini conclude _"a quanto pare
Sabatino aveva ragione"_**. L'output è stato prodotto per dirimere un disaccordo,
e **il partecipante che lo ha contestato non lo ha accettato**. Resta un riassunto
AI di riunioni già presenti in questo record.

### Il build è fermo, e due cose restano in attesa

Un solo commit dal run precedente, quello della procedura notturna. **La PR #47 è
ancora aperta e intatta** dal 16/09 16:03Z, ancora priva di descrizione. 🔴
**`4132dab`, la rimozione di `Incassato`, non ha ancora alcuna pull request**:
la scrittura sullo stato di pagamento dell'ordine raggiungibile da ospite resta
su `DevMain` e in UAT.

🔴 **Dietro Andrea Di Cicco ci sono ora cinque domande**, non quattro. La quinta è
disegnata sul file di design dal 20 agosto — il post-it `Scadenziario MEXAL -
Check con Andrea` che chiede se una fattura non pagata possa riportare un Asset
allo stato precedente, il che determina se il pulsante `Aggiornamento Incasso`
riservato all'amministrazione possa funzionare. Ha declinato la riunione interna
di oggi ed era attivo su Slack stamattina per un altro cliente: non è
indisponibile, è non assegnato.

## 41. Aggiornamento 17/09/2026 (nightly) — una seconda fonte citata documenta un disegno ormai superato

La run notturna ha spazzato una finestra di **novanta minuti**: la run
interattiva dello stesso giorno si è chiusa alle 11:00Z e ha committato alle
12:17Z, questa è partita alle 12:27Z. Un risultato scarno era il risultato
atteso. Ha prodotto un solo rilievo, e quel rilievo ha la stessa forma di quello
del mattino.

### 🔑 La specifica WooCommerce del 31/07 è stata modificata, e nulla al suo interno ha ricevuto risposta

`Integrazione_Salesforce_WooCommerce.docx` — la specifica di Sabatino Rinaldi del
31 luglio, il documento da cui è stato disegnato il flusso del link di checkout
di questo progetto — riporta `modifiedTime` **2026-09-17T07:40:42Z**.

⚠ **Nessuna nota di trace precedente a stanotte registra quella modifica**,
benché il timestamp cada dentro la finestra spazzata dalla run delle 11:00Z: la
query Drive di quella run partiva da 2026-09-16T21:00:00Z e riportava cinque
elementi, _"tutti modificati prima del watermark"_. Il file è stato mancato o
classificato male in quella sede. Viene registrato qui come difetto di quella
run, non come una modifica avvenuta stanotte.

**Il documento è stato letto integralmente. Nulla al suo interno si è mosso.**

- La sezione finale elenca ancora gli **stessi cinque punti da concordare tra i
  due team** — il nome del parametro URL, il formato dell'ID, la gestione dei
  prezzi, la direzione dell'integrazione e se l'id opportunità viaggi in chiaro o
  come token firmato. Il record segue quei cinque punti dallo sweep esterno del
  14 agosto. **Nessuno è risolto.**
- Specifica ancora il **mu-plugin `sf-opportunity-tracker.php` v1.0.0**, superato
  dalla sessione del 27 agosto: il componente lato cliente è il plugin di
  Sabatino Rinaldi, v1.3, che lui stesso ha scritto e mantiene.
- Specifica ancora l'**URL lungo** — id prodotto concatenati da virgole con
  quantità per singolo id — superato dalla stessa sessione, quando il link si è
  ridotto al **solo id opportunità**, perché i carrelli Funnel Kit contengono già
  il prodotto.
- **Nessuna delle due risposte dovute da Sabatino Rinaldi dal 16 settembre è
  presente:** se l'id prodotto nel link generato da Salesforce sia sempre un id
  di bundle, e che cosa avvenga delle offerte multiprodotto non racchiuse in un
  unico bundle.

⚠ **Il documento non è una risposta a quelle due domande.** Il suo _Esempio 2_ è
proprio un'offerta multiprodotto: tre id prodotto concatenati da virgole più una
quantità per id — il meccanismo che il 27 agosto ha sostituito. Ciò che il file
documenta è il disegno da cui la build si è allontanata.

⚠ **Una corruzione visibile.** La risposta REST di esempio riporta ora
`"line_items": [ciao`, una parola spuria dentro un blocco di codice JSON. **Non è
databile da questo repository** — nessuna nota cita quel blocco alla lettera — e
Drive restituisce il proprietario del file ma **nessun ultimo autore della
modifica**. **Chi ha effettuato la modifica di stamattina è ignoto e qui non
viene inferito.**

### 🔴 Due fonti citate descrivono ora meccanismi superati

È il difetto rilevato nel
[diagramma di design](../notes/The%20newest%20design%20diagram.md) quella stessa
mattina, che si ripresenta una seconda volta in un secondo documento di
proprietà del cliente. Sia `Integrazione_Salesforce_WooCommerce.docx` sia il
`Flows & Objects.drawio` noto come `DGM-2` sono citati come `source:` — il primo
in `REQUIREMENTS.md`, in `REQUISITI.it.md` e nella riga 49 del tracker, il
secondo in diverse righe del register — ed entrambi documentano meccanismi che la
build ha abbandonato.

La differenza conta: **il diagramma non ha assorbito nulla in tre settimane,
mentre questo documento viene ancora toccato.** È vivo, non abbandonato, e chi
segue la citazione si trova in mano il disegno superato.

**Riconciliare un documento del cliente non spetta a uno sweep**, ma la pratica
di citazione è ormai una questione da sign-off, non un dettaglio di archiviazione.

### ⚠ Tutto il resto era fermo, e una riunione era ancora in corso

Nella finestra, Slack a livello di workspace ha restituito venti risultati e
**nessuno era Pienissimo**; Gmail non ha restituito posta del cliente; l'unica
riunione su Fathom appartiene a un altro cliente; e la build ha prodotto **un
solo commit, quello della run interattiva**. **La #47 è ancora aperta e
intoccata**, e 🔴 **`4132dab` — la rimozione di `Incassato` — non ha ancora una
pull request**, quindi la scrittura raggiungibile da ospite sullo stato di
pagamento dell'ordine resta su `DevMain` e in UAT per il secondo giorno.

⚠ **`[PIENISSIMO] - Follow-up Interno`, 17/09 14:15–15:15 CEST, è iniziata dodici
minuti prima dell'avvio di questo sweep.** Drive non contiene note, registrazioni
né documenti per essa e Fathom non contiene la riunione — **che è lo stato atteso
per una sessione in corso, non la prova che non abbia prodotto nulla.** È la sede
dei due punti WooCommerce, e la prossima run è la prima in grado di vederne un
artefatto.

Negativi ricorrenti, ciascuno peggiore di un giorno: il cliente tace via posta da
un **ottavo** giorno con quattro artefatti dovuti; `#tproj-pienissimo` non ha uno
status da **quattordici** giorni e indica ancora un go-live del 6 ottobre; e le
righe d'ordine non hanno **ancora alcuna prenotazione**, con la Parte 6 domani e
l'UAT il 23 settembre.

## 42. Aggiornamento 17/09/2026 (sera) — sei decisioni da una sessione interna, e cinque merge in un pomeriggio

Il maggiore movimento di build in una sola giornata di progetto, e la sessione
che ne ha guidato la maggior parte era **interna a ROMI, senza cliente in
sala.**

### La sessione

[`[PIENISSIMO] - Follow-up Interno`](../notes/meetings/2026-09-17%20Follow-up%20Interno.md),
17 settembre ore 14:15 CEST, prenotata per un'ora e durata almeno 1h22m.
**Aurel Mrruku** (388 turni), **Elena Spini** (381) e **Fabrizio Mastracci**
(83); **Andrea Di Cicco è stato invitato e ha declinato.** Nessun partecipante
Pienissimo.

Sei decisioni, dal blocco `Concordato` delle note stesse:

1. **Data Cloud viene bypassato** per i flussi biglietti — i flussi si alimentano
   direttamente dall'oggetto `event invitation`, perché Data Cloud duplica i
   record per le persone unificate e rallenta il percorso (`00:12:10`).
2. **La rinuncia è bloccata una volta compilato un asset.** Altrimenti
   selezionare la rinuncia annulla tutti gli eventi associati (`00:14:41`).
3. **Tre record type per l'Opportunità**, scelti alla creazione (`00:25:26`) —
   §42.1.
4. **Un prodotto bundle blocca il resto dell'ordine** (`00:28:26`, `00:33:19`);
   gli ordini WooCommerce devono trasmettere la propria tipologia via API
   (`00:29:31`). ⚠ Esplicitamente in attesa di validazione con il cliente nella
   call di venerdì (`00:31:21`).
5. **Anagrafiche prodotto frazionate** per rateizzare i corsi ad alto costo
   (`00:34:58`, approvato `00:38:21`) — OI-142.
6. **Un record Contract creato automaticamente** per gli ordini Performance Plus
   e attivazione/rinnovo, nel momento in cui l'ordine arriva a Mexal
   (`00:40:30`, `00:47:16`) — OI-141.

⚠ **Tutte e sei sono posizioni ROMI.** Nessuna è stata portata a Pienissimo.

### 42.1 Che cosa è stato realizzato e mergiato

Cinque commit sono arrivati su `DevMain` tra le 14:29Z e le 15:01Z.

| PR  | Mergiata  | Che cosa porta                                                          |
| --- | --------- | ----------------------------------------------------------------------- |
| #48 | 14:29:39Z | `4132dab` — **la rimozione di `Incassato`**, con cinque commit estranei |
| #47 | 15:01:32Z | `af8a42b` — **il generatore di link WooCommerce e i tre record type**   |

🟢 **OI-136 è chiuso sul lato build.** `4132dab` è un antenato di `DevMain`;
`markOrderIncassato`, `canMarkOrderIncassato` e il pulsante «Segna ordine
incassato» sono del tutto assenti da `force-app/`. 🔴 **La domanda non è
chiusa** — nessuno ha deciso, e a Elisa Migliano non è ancora stato chiesto.
🔴 `QuoteAcceptanceController` resta `public without sharing` su un `quoteId`
nudo.

🟢 **I tre record type esistono**: `Recall_Tutor`, `Standart` (_Vendita
Standart_) e `Plus_Attivazione_Rinnovo`, su un nuovo business process
`Sales_Process`. 🔴 **`Standart` è scritto male sia nel nome API sia
nell'etichetta**, e il nome API è di fatto permanente una volta che dei record
lo portano. Lo stesso commit aggiunge `QuoteLineItemTriggerHandler`, che impone
un solo Bundle **oppure** prodotti Item su un preventivo — ⚠ la riunione lo
aveva deciso per l'_ordine_.

### 42.2 🔴 Il generatore di link contraddice il disegno a registro

`wooGenerateLink` emette
`https://www.pienissimo.it/checkout?add-to-cart=<id woo>&sf_opportunity_id=<id Opportunità>`,
e l'ID prodotto WooCommerce si **digita a mano** in un campo di testo libero.

Il record dice l'opposto su entrambi i punti. La sessione di disegno del 27
agosto ha ridotto il link al **solo ID opportunità** — i carrelli si costruiscono
con Funnel Kit, quindi niente `add-to-cart` e niente `quantity` — traendone la
conclusione esplicita che il pulsante non avrebbe avuto bisogno di alcun
selettore prodotto. La spiegazione dello stesso Sabatino Rinaldi, come ribadita
il 16/09, è che il tutor non deve mai conoscere né digitare un ID WooCommerce, e
si appoggia a un cron di sincronizzazione del catalogo che **non esiste**.

🔑 **E chiude per via implementativa le due domande aperte di Sabatino
Rinaldi.** Un solo ID prodotto, nessuna concatenazione: si comporta come se ogni
link portasse un bundle senza imporlo, e non ha risposta per un'offerta
multiprodotto. **È la seconda volta che questo filone vede una decisione presa
dal codice invece che da chi la possiede** — esattamente il fallimento che la
tabella dei cinque punti in OI-49 esiste per prevenire.

### 42.3 Il calendario

🟢 **Lunedì 21/09 16:00–18:00 — `[ROMI-PIENISSIMO] - Test Interni Pre-UAT`**,
con Aurel Mrruku, Rexhina Hysi e Anita Aga. La prima sessione interna di test
pre-UAT a registro, **due giorni prima dell'apertura dell'UAT**. Ha soppiantato
il `Follow-up Interno` ricorrente, annullato con la nota _«Annullo per altro
meeting»_.

🟢 **Venerdì 18/09 non è sovrapposto.** `[PIENISSIMO] - Temi Mexal` 10:00–11:00
con **Andrea Di Cicco** — la sessione sulle API Mexal che serve a OI-141 e la
prima prenotazione che rimette in sala il referente di OI-139 — e poi **Parte 6**
11:00–13:00 su Campagne/Lead. 🔴 **Le righe d'ordine restano senza
prenotazione.**

### 42.4 Che cosa non si è mosso

🔴 Il cliente è ora **in silenzio via mail da otto giorni**; credenziali Mexal,
elenco eventi, codici articolo e prezzi di listino sono tutti ancora dovuti.
🔴 `#tproj-pienissimo` non ha uno status dal 4 settembre e continua a indicare il
go-live al 6 ottobre. ⚠ `Flows & Objects.drawio` è stato modificato una decima
volta alle 17:20:06Z e **non è stato riletto**. Il registro non è stato
modificato: nulla al suo interno è diventato falso.

## 43. Aggiornamento 21/09/2026 — il cliente è tornato, l'UAT è in calendario, e il legame tranche-Mexal si rivela impossibile

Quattro giorni spazzolati (18–21/09) e **sei riunioni drillate** — la finestra più densa
del progetto. Fonti: [Data Model Parte 6](../notes/meetings/2026-09-18%20Data%20Model%20Parte%206.md),
[Flusso Recall Tutor SFDC-WooCommerce](../notes/meetings/2026-09-18%20Flusso%20Recall%20Tutor%20SFDC-WooCommerce.md),
[l'interna del 18/09](../notes/meetings/2026-09-18%20Interna%20Temi%20Mexal.md),
[l'interna Mexal del 21/09](../notes/meetings/2026-09-21%20Interna%20Temi%20Mexal.md),
[Test WooCommerce e Temi Mexal](../notes/meetings/2026-09-21%20Test%20WooCommerce%20e%20Temi%20Mexal.md),
[Test Interni Pre-UAT](../notes/meetings/2026-09-21%20Test%20Interni%20Pre-UAT.md).

### 🔑🔴 Mexal non può ricevere una data di scadenza fattura, e il cliente non lo sa

**Il rilievo della finestra.** Mexal **non espone alcun campo attraverso cui Salesforce
possa impostare una data di scadenza fattura.** `data scadenza riga` (riga d'ordine,
inviata da Salesforce) e **`Data scadenza PG`** (scadenziario/fattura) **non sono in
relazione uno a uno**: `Scad PG` è calcolata da Mexal in base alla modalità di
pagamento. Aurel Mrruku ha dimostrato che il campo indicato nell'Excel condiviso su
`scoperto clienti` non esiste; Andrea Di Cicco ha confermato.

**Esistono solo due API in uscita** — cliente e ordine. Un'API `evasione riga`
creerebbe le fatture per riga, ma **Fabrizio Paganelli ha stabilito che le fatture si
creano a mano su Mexal**, quindi non viene usata. Di conseguenza **la data di scadenza
della fattura non esiste finché una persona non la digita**, e un utente
dell'amministrazione deve **leggere le date delle tranche su Salesforce e reinserirle in
ogni fattura Mexal**, per ogni ordine bundle e Performance Plus. **Quella data è
l'unica chiave che lega fattura e tranche.**

🔴 **È stato posto a Fabrizio Paganelli alle 16:00 del 21/09 e interrotto dopo due
minuti**, quando Daniela Morgese lo ha chiamato in un'altra riunione. Il cliente ha
confermato la fatturazione manuale e **non è stato informato di quanto gli costa.** →
[OI-143](../notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)

🔴 E **un bundle non può portare n date di tranche come riga unica**, quindi i bundle
vanno spacchettati in n righe d'ordine — cambiando il calcolo del totale e
contraddicendo la regola vigente dell'elemento unico. →
[OI-144](../notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)

⚠ **Entrambi i meccanismi prima sul tavolo sono ora esclusi da qualcuno**: Elisa
Migliano ha obiettato ai prodotti frazionati il 18/09, e la sua stessa controproposta è
sconfitta da questo rilievo il 21/09. La sessione `Logiche Spacchettamento Righe` del
22/09 si apre senza alcuna proposta in piedi.

### 🟢🔑 Il link di checkout è risolto, e il rilievo del 17/09 è superato

Il **18/09** Sabatino Rinaldi ha respinto il link `add-to-cart` mergiato — lo shop
costruisce i carrelli con **Funnel Kit** — e ha dato l'anatomia reale: **il nome del
funnel, non un id prodotto**. Ha inoltre **risposto a entrambe le domande che doveva dal
16/09 eliminandone il presupposto**: un prodotto o bundle per link, multiprodotto
rinviato.

Ricostruito due ore dopo (`479d076`, mergiato nella PR #50) come
`https://shop.pienissimo.com/checkouts/<funnel>/?sf_opp_id=<id>`, e **provato
end-to-end con il cliente il 21/09**: ordine trasmesso, id ordine restituito,
Opportunità collegata. 🔴 I fallimenti lungo il percorso sono il rilievo — **prodotti
senza SKU e SKU inesistenti su Salesforce** — e il percorso verde è passato su un
**articolo omaggio a prezzo zero**. 🔴 La lista di recall non ha titolare, e la
tipologia d'ordine non viaggia ancora. →
[OI-49](../notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)

### 🔑 L'UAT è fissato e confermato — con un tema mancante

Proposta 18/09, conferma del cliente 21/09, **sei inviti inviati**: 24/09 Lead e
Opportunità · 25/09 Preventivi · 30/09 Biglietti, Campagne ed Eventi · 02/10 Flussi MKT
· 05/10 Performance Plus + date pagamento · 06/10 Integrazione Mexal. **Approvazione
entro il 13/10, go-live 21/10.** Il 1 ottobre è stato escluso come festività
sammarinese e il 3–4 ottobre perché fine settimana; ⚠ il cliente ha chiesto per
iscritto il 3 o il 4 ottobre e **non ha ricevuto risposta scritta**.

🔴 **Il settimo tema proposto — WooCommerce e il link di checkout — non è mai stato
fissato.** →
[OI-158](../notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)

🔴 **Non esiste un ambiente UAT full.** Aurel Mrruku, 18/09: _«non abbiamo una full»_ —
tutto ciò che si chiama UAT è una **Partial Copy**, e la catena ordine→Mexal è spenta in
ogni sandbox. →
[OI-153](../notes/items/OI-153%20There%20is%20no%20full%20UAT%20sandbox.md)

### 🟢🔴 Il cliente ha consegnato i dati di migrazione, senza classificazione

Otto tabelle il 21/09, tra cui **Lead** e **Locali**, le lacune aperte da sei sessioni —
e **`ARTICOLI` non ha né il flag biglietto né il flag bundle**. Aurel Mrruku:
_«Non ha fatto niente, praticamente.»_ 40 dei 43 prodotti biglietto restano non mappati,
con l'UAT biglietti il 30/09. →
[OI-154](../notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)

### Data Model Parte 6 — l'ultima sessione

Sconti **solo sulle righe articolo**, sconto di testata eliminato
([OI-145](../notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)) ·
**campagne padre/figlio** con date di competenza e controllo di sovrapposizione · una
nuova entità **`ingressi`** per gli eventi plurigiornalieri, **sospesa da Elena Spini la
sera stessa** ([OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)) ·
**i biglietti non scansionati si chiudono tre giorni dopo l'evento**
([OI-147](../notes/items/OI-147%20Unused%20tickets%20close%20three%20days%20after%20the%20event.md)) ·
**`tipologia evento` obbligatoria alla creazione**
([OI-148](../notes/items/OI-148%20Tipologia%20evento%20is%20mandatory%20at%20event%20creation.md)) ·
la **suddivisione dei ricavi San Marino**
([OI-155](../notes/items/OI-155%20San%20Marino%20revenue%20split%20and%20warehouse%20causale.md)).

### La sessione interna pre-UAT

**Due record type per il Lead** ([OI-149](../notes/items/OI-149%20Two%20Lead%20record%20types.md)) ·
**tipologia Opportunità da una picklist sul Lead**, il meccanismo che mancava a OI-140
([OI-150](../notes/items/OI-150%20Opportunity%20type%20comes%20from%20a%20Lead%20picklist.md)) ·
**uno step di firma sul preventivo** prima della generazione dell'ordine, con il set
documentale finalmente noto
([OI-151](../notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md)).
🔴 Una lacuna di permessi è stata aggirata **condividendo l'utenza di Aurel Mrruku**,
cosa impraticabile in UAT. Le due mail di eccezione su `QuoteTrigger` dalla sandbox
partial sono spiegate da questa sessione: un **trigger rilasciato senza il metodo del
proprio handler**, corretto in sessione.

### 🔴 Sicurezza e governance

- **`QuoteTriggerHandler` è ora `public without sharing` su `DevMain`** — una riga
  dentro un commit di 1.068 righe intitolato ad altro, senza requisito, senza
  descrizione, e adiacente a un errore di permessi guest che nessuno ha collegato.
  → [OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)
- 🟢 **I metadati DocuSign sono arrivati in source** (PR #54, aperta) **senza alcun
  segreto** — verso l'ambiente demo, quindi è dovuto uno switch di produzione. Il
  contratto DocuSign del cliente è arrivato il 21/09; le credenziali sono ancora dovute.
- 🔑 **Il referente di progetto è passato da Sabatino Rinaldi a Fabrizio Paganelli**,
  dallo status di Elena Spini del 21/09 — il primo in diciassette giorni, e il primo che
  riporta `21.10`.
- 🟢 **Il cliente ha confermato l'interesse per una quotazione di Fase 2**, primo
  movimento su [OI-83](../notes/items/OI-83%20No%20phase%202%20estimate.md) da settimane.
- 🔴 **`Standart` è ancora scritto male** in sei punti su `DevMain`. **L'UAT apre fra tre
  giorni.**
- 🔴 **Un modulo RID rivolto al cliente finale è promesso nel copy delle email
  contrattuali e non esiste.**
  → [OI-152](../notes/items/OI-152%20The%20RID%20mandate%20form%20promised%20to%20customers%20does%20not%20exist.md)
- 🔴 **Note di credito e storni sono usciti dal piano senza una decisione.**
  → [OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)

## 44. Aggiornamento 22/09/2026 — cinque sessioni in un giorno, e il titolo del §43 era sbagliato

Un giorno analizzato e **cinque riunioni approfondite**. Fonti:
[Temi QR Code Biglietti](../notes/meetings/2026-09-22%20Temi%20QR%20Code%20Biglietti.md),
[Logiche Spacchettamento Righe](../notes/meetings/2026-09-22%20Logiche%20Spacchettamento%20Righe.md),
[Update Interno Aurel Elena](../notes/meetings/2026-09-22%20Update%20Interno%20Aurel%20Elena.md),
[Test Mexal](../notes/meetings/2026-09-22%20Test%20Mexal.md),
[Test Interni Pre-UAT Parte 2](../notes/meetings/2026-09-22%20Test%20Interni%20Pre-UAT%20Parte%202.md).

### 🟢🔑 La correzione: nessuna data di tranche va reinserita a mano

**Il §43 affermava che un utente dell'amministrazione deve leggere le date delle tranche
su Salesforce e reinserirle in ogni fattura Mexal, e che quella data è l'unica chiave di
collegamento. Entrambe le affermazioni sono sbagliate.** Due sessioni cliente del 22/09
hanno stabilito il perché.

1. 🟢 **Le date viaggiano già.** Una vendita Performance Plus è **n righe d'ordine con
   lo stesso codice articolo**, ciascuna con la propria `data scadenza`, e l'ordine
   _«passa paro paro su Mexal»_ — Fabrizio Paganelli l'ha dimostrato dal vivo su Mexal,
   ed è così che il cliente lavora da anni.
2. 🟢 **Data fattura e data scadenza non devono coincidere.** La lettura del 21/09 che lo
   pretendeva era l'errore. La data di riga è **commerciale** — quando il cliente deve
   pagare — e l'amministrazione la **traduce**: una riga in scadenza il 30/06 si fattura
   il **01/06**. _«ai tutor non li possiamo far ragionare con la testa amministrativa.»_
3. 🟢 **La chiave di collegamento è strutturale.** Fabrizio Paganelli: _«lavorare sulla
   data di scadenza ci creerà dei casini in futuro. Noi dobbiamo lavorare su elementi
   strutturali delle tabelle.»_ Mirko Merendi ha nominato i campi: la fattura porta
   **sigla + numero ordine** dell'ordine, e lo scadenziario porta **codice cliente, serie
   documento, numero documento, data documento**.
4. 🔴 **Agganciarsi alla data sarebbe stato attivamente sbagliato.** Le date di scadenza
   dello scadenziario si spostano: una Ri.Ba. insoluta **rigenera** la data, e i piani di
   rientro si concordano caso per caso. _«sulle date di scadenza è bene non fare nessun
   tipo di automatismo di programma perché è un casino.»_

Aurel Mrruku, tre ore dopo: _«tutte le complicazioni che avevo previsto non succedono
più… Non so perché l'hanno complicato all'inizio.»_ →
[OI-143](../notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)
(superata, conservata come registrazione del 21/09)

🟢 **`ORD-02` non è più contraddetta dall'argomento della data.** _«tutto l'ordine passa
poi a Mexal con entrambi i valori a livello di riga»_ è esattamente ciò che il cliente
fa. Il testo del registro non viene riscritto qui, perché resta aperto un passaggio
meccanico:

🔴 **Ciò che sopravvive è l'identificativo.** L'id Salesforce da 18 caratteri non può
viaggiare; Fabrizio Paganelli ha chiesto un campo **`numero riga ordine`** sull'ordine, e
la sessione del pomeriggio ha scelto invece **il numero d'ordine di Mexal**. La fattura
Mexal referenzia l'_ordine_, lo scadenziario referenzia la _fattura_ — quindi **quale
_riga_ d'ordine Salesforce venga saldata non è ancora stabilito da nessuno dei due
capi**, ed è esattamente il caso che conta per n righe di un solo codice articolo. →
[OI-166](../notes/items/OI-166%20The%20order%20line%20needs%20a%20shared%20identifier%20for%20Mexal.md)

### 🟢 Il meccanismo delle tranche concordato, costruito lo stesso giorno

Un **campo numerico sul prodotto** porta il numero di tranche; il prodotto inserito una
volta genera **n righe d'ordine** con una griglia di date, nominate `1 di n`, `2 di n`.
Le cadenze in uso sono **5, 10 e 12**, e il meccanismo è dinamico. Concordato alle 11:22,
confermato col fornitore alle 15:00, **dimostrato funzionante alle 17:00**. →
[OI-167](../notes/items/OI-167%20Plus%20orders%20explode%20from%20a%20tranche%20count%20on%20the%20product.md)

⚠ Supera la _forma_ della
[OI-142](../notes/items/OI-142%20Fractional%20product%20records%20for%20tranche%20payment.md):
i record frazionari esistono, ma come un codice ripetuto n volte. **L'obiezione di Elisa
Migliano del 18/09 è superata e lei non ne è stata informata.**

### 🟢 I bundle non sono mai stati un problema

Fabrizio Paganelli ha mostrato un ordine bundle che arriva a Mexal come **articoli
componenti**, ciascuno con la propria data di scadenza. Il totale viene spalmato sui
componenti **in modo ponderato sul valore di listino e sulle quantità**, con **modifica
manuale riga per riga** — il suo caso è azzerare un evento gratuito dentro il bundle. Ha
rifiutato qualcosa di più sofisticato; i bundle si costruiscono _«8-10 volte all'anno»_.
→ [OI-144](../notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)
(risolta)

🔴 **Residuo di sviluppo**: non viene creato alcun `PricebookEntry` per il prodotto
bundle (_«I have missed this one»_), la testata richiede `totale bundle` e `totale
listino prodotti`, e selezionare un secondo bundle sostituisce silenziosamente il primo.

### 🔴 Le condizioni di pagamento per riga sono impossibili, e cambierà il comportamento commerciale

Mirko Merendi: la condizione di pagamento esiste **solo nella testata dell'ordine**,
**l'unico campo disponibile sulla riga è la data di scadenza**, e Mexal **non ha campi
nascosti**. Il gruppo ha deciso **all'unanimità** di non forzare il sistema e di
**adattare i comportamenti commerciali**; Fabrizio Paganelli ripulirà i codici di
pagamento obsoleti e ne creerà di nuovi strutturati per Salesforce. 🔴 **Nessuno ha
definito quale sia il cambiamento di comportamento**, e nessun tutor era presente in
nessuna delle due sessioni. 🔴 **La Mastery non ha alcun meccanismo**: un biglietto di
valore alto, nessuna suddivisione in righe, nessuna condizione per riga. →
[OI-160](../notes/items/OI-160%20Payment%20conditions%20cannot%20vary%20by%20order%20line.md)

### 🔑 È emersa un'intera integrazione: l'app di check-in eventi

Tutto ciò che è registrato sui QR code riguarda la loro _generazione_. Nulla stabiliva
che cosa li _legge_. Andrea Parmeggiani gestisce un'**applicazione Android custom** su
REST verso Zoho, distribuita con TestFlight e pacchetti APK, aggiornata circa ogni
novanta giorni.

🟢 Concordato per la Fase 1: l'app chiama Salesforce, l'asset passa a **`utilizzato`**,
**la validità si verifica sulle date della campagna figlia**, **un check-in per evento**
e non per giornata, e lo stato del campaign member deriva dall'asset via formula. →
[OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)

🟢 **Infopoint è rinviato alla Fase 2** da Elena Spini ed Elisa Migliano — crea biglietti
senza ordine, cosa che Aurel Mrruku ha mostrato falsare le statistiche, e richiederebbe
quattro endpoint. ⚠ **Il rinvio toglie l'integrazione, non la situazione**: gli ingressi
last-minute e i pagamenti in loco avvengono anche in Fase 1. →
[OI-162](../notes/items/OI-162%20Infopoint%20and%20orphan%20tickets%20are%20deferred%20to%20Fase%202.md)

⚠ Elena Spini ha nominato come è sfuggito: _«di questa app non ne hanno mai parlato»_, e
aveva letto _«QR code fatto»_ come comprensivo di scansione e aggiornamento asset.

🔴 È il **secondo deliverable di Fase 1 in capo a Pienissimo Software Srl**, accanto al
middleware Anticipay — l'entità che ROMI sostiene non essere il cliente di questo
progetto.

### 🟢 La classificazione degli articoli c'era da sempre

`natura articolo` porta l'intera classificazione come **codice a quattro valori** —
genera biglietto / solo bundle e le loro negazioni — e non come due flag popolati
separatamente. Fabrizio Paganelli l'ha dichiarato in sessione, e Aurel Mrruku l'ha
confermato sullo stesso file. 🔴 **La legenda è arrivata come due mail di soli
screenshot** (14:21Z e 14:23Z) che nessuno strumento a disposizione di questo job può
leggere, e `Articoli Salesforce.xlsx` è stato aggiornato alle 14:36Z. →
[OI-154](../notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)

Deciso anche sull'anagrafica: `categoria statistica` **memorizzata e mostrata combinata**
(stile `C10 Performance Plus`), `tipo articolo` eliminato perché solo-Mexal, `livelli`
articolo come picklist sul testo esatto dei valori di livello zero, prefissi di
ordinamento `A`/`B`/`C`/`D` compresi.

### 🔴 A due giorni dagli UAT Lead, il percorso Lead ha tre problemi aperti

- **I Lead arrivano senza record type.** Il test Web-to-Lead di Elena Spini alle 18:18
  CEST: il parametro viene inviato e non applicato. →
  [OI-164](../notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
- **La conversione non ha una regola sui duplicati.** Sollevata dagli sviluppatori; la
  direzione è deduplicare sulla sola P.IVA, non decisa, mai posta al cliente. →
  [OI-163](../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
- **Una regola `agente` che blocca la conversione è in costruzione mentre il cliente ci
  sta pensando** — _«he said he's going to think about it, but I'm putting it right
  now»_. L'accordo diceva soltanto che l'agente appartiene al cliente. →
  [OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)

E l'ortografia è ora incoerente con se stessa: il nuovo record type del Lead è
**`Standard`**, quello dell'Opportunità è ancora **`Standart`**, in sei punti su
`DevMain`. → [OI-140](../notes/items/OI-140%20Three%20Opportunity%20record%20types.md)

### 🟢 La catena preventivo-ordine ha girato end to end

Preventivo → PDF → DocuSign → documento firmato → preventivo `Accettato` → **ordine
creato automaticamente**, verificato nel log di integrazione. ⚠ La mail arriva
dall'utenza della sviluppatrice sull'account DocuSign demo, sopravvivono sia il
preventivo firmato sia quello non firmato (il non firmato va eliminato), e **il corpo del
contratto non è stato toccato**. 🔴 **Anticipay è costruito e disattivato**, con il
controllo P.IVA ancora da rendere obbligatorio alla creazione dell'account.

### 🔴 La logica del contratto non è iniziata, ed è negli UAT del 5 ottobre

Aurel Mrruku: _«we haven't even started with it… I haven't even started thinking about
it.»_ `Contratto` è nell'agenda validata dal cliente per il **5 ottobre**, l'approvazione
è attesa entro il 13 ottobre, e le domande a cui ha bisogno di risposta non sono scritte
da nessuna parte. →
[OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)

### 🔴 La migrazione dati non è mai stata pianificata né stimata

_«non avevo calcolato il tempo per la migrazione dei dati. Non sarà una cosa che si farà
in un giorno.»_ Il go-live è il 21 ottobre, Zoho scade il 31 ottobre, i dati del cliente
non sono puliti, e la produzione significa portare le strutture, migrare i dati e poi
dare gli accessi, in quest'ordine, senza uno slot dedicato. 🟢 `Check Data Import` è
fissato per il 23/09 10:00–12:00. →
[OI-165](../notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md)

### Lo sviluppo

- 🟢 **PR #54 mergiata alle 07:38Z** — i metadati DocuSign sono su `DevMain`
  (`cf9b6b6`).
- 🔴 **`ab47b42` porta altre tre classi a `without sharing`** e ne crea una quarta già
  così, in un commit il cui oggetto lo dichiara. Cinque nello stack preventivi ora;
  **undici già su `DevMain`.** Aperta nella PR #55. →
  [OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)
- 🟢 **Lo stesso commit automatizza l'invecchiamento a 5 giorni del preventivo**
  (`QuoteNegotiationAgingBatch`, cron `0 0 3 * * ?`, nuovo `In_Trattativa_Dal__c`),
  realizzando la regola concordata _«Validità 5 giorni»_ del registro — il primo
  movimento su quella macchina a stati in quindici giorni. ⚠ Gli alert del registro al
  secondo giorno e alla scadenza non sono ancora realizzati.
- 🟢 **Entrambe le PR aperte puntano a `DevMain`**, quindi lo schema del target `main`
  non si è ripetuto.
- ⚠ **`54e0be1` modifica anche due note** (OI-149, OI-150) su `DEV_leadDiagnose`. Le
  modifiche sono pulite, con frontmatter corretto e `updated:` aggiornato — **la seconda
  volta che gli sviluppatori mantengono `notes/` da sé.** Questo passaggio ha
  deliberatamente lasciato intatte entrambe le note su `DevMain`, perché la PR #55 non
  trovi un conflitto.

### 🔴 La sospensione degli `ingressi` ha cinque giorni e il cliente l'ha estesa

Fabrizio Paganelli ha chiesto per mail alle 15:05Z **un fattore di conversione sul
prodotto per determinare il numero di ingressi**. Aurel Mrruku ha rinviato al giorno dopo
senza menzionare che la struttura è sospesa. 🔴 E il perimetro concordato dell'app di
check-in è **un check-in per evento**, dove gli `ingressi` erano pensati per registrare
ogni ingresso — una collisione diretta di cui nessuno ha parlato. Gli UAT biglietti sono
il 30 settembre. →
[OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)

### 🟢 Gli UAT sono ri-validati, e la sessione mancante era una dimenticanza

Il tema WooCommerce era stato **perso nella riscrittura delle date**, non eliminato. Ora
è incluso in **ven 25/09 `UAT: Recall Tutor + Bundle`** con Marco Montesi, inviti
aggiornati alle 16:34–16:35Z, ed Elena Spini ha pubblicato il **calendario validato dal
cliente** alle 18:37 CEST. **Il 1 ottobre è sparito** (festivo a San Marino), il 6
ottobre copre ora anche **Anticipay** e va dalle 10:00 alle 13:00. ⚠ La richiesta scritta
di Fabrizio Paganelli per il 3 o 4 ottobre è ancora senza risposta scritta. →
[OI-158](../notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)
(risolta)

## 45. Aggiornamento 23/09/2026 — verifica org alla vigilia dell'UAT: ciò che il cliente testerà non è ciò che contiene `DevMain`

> ⚠ **Questa sezione registra SOLO lo STATO DELLA BUILD.** Sostituisce le
> affermazioni delle sezioni precedenti su ciò che **esiste** nell'org. **Non**
> sostituisce quanto le sezioni precedenti registrano come **concordato**: una
> decisione resta presa anche dove l'implementazione la contraddice.

Verifica in sola lettura di **Pienissimo UAT** (`00DMA000004nMMr2AM`, sandbox
parziale, API 68.0) il **23/09/2026, 08:01–08:40Z**, rispetto a `force-app/` su
`DevMain` al commit `61f2a53`, worktree pulito. **442** chiavi di componente del
repository confrontate con **1.382** componenti dell'org, nessun tipo non disponibile.
Ogni classe Apex, trigger e LWC non gestito è stato confrontato token per token, e
ogni corpo diverso è stato confrontato con ogni commit di ogni branch remoto. Nessun
test eseguito, nessun deploy, nessun dato dell'org modificato.

### 45.1 🔑 Perché i Lead da Web-to-Lead non hanno record type (OI-164)

Tutti e **quattro** i Lead arrivati dal form web il 22/09 sono senza record type.
Vengono creati dal creatore predefinito dei Lead, **`Amministratore Pienissimo`**, con
profilo **System Administrator**. Un retrieve di riferimento mostra quel profilo con
**`Lead.Diretta` e `Lead.Standard` entrambi `visible=false` e nessun default**. L'unica
concessione di questi record type è il permission set `Full_Permission`, e **quell'utente
non ce l'ha**. Il form invia un record type che l'utente creatore non può usare, e il
Lead finisce su Master.

**La correzione è di configurazione, non di codice**, e va fatta prima della sessione
del 24/09. Non è stata applicata: il controllo è in sola lettura.

### 45.2 🔴 Lavoro in merge mai arrivato in UAT (OI-170)

| Componente                                             | In UAT                                | Su `DevMain`       | Effetto in UAT                                                                       |
| ------------------------------------------------------ | ------------------------------------- | ------------------ | ------------------------------------------------------------------------------------ |
| `LeadConversionQueueable`                              | `08b97cc` (21/09)                     | `54e0be1` (PR #55) | **Ogni Opportunità convertita diventa `Standart`**; la tipologia del Lead è ignorata |
| `QuoteLineItemTrigger` + `QuoteLineItemTriggerHandler` | `2d31ebe` (18/09)                     | `ab47b42`          | Nessun ritorno in `Bozza` quando si aggiunge una riga                                |
| `QuoteLineItemsController`                             | `e992e6a` (17/09)                     | `ab47b42`          | Ancora `with sharing`                                                                |
| `QuoteNegotiationAgingBatch`                           | una versione del 21/09, stessa logica | `ab47b42`          | Ancora `with sharing`; la pianificazione giornaliera è attiva                        |

[OI-150](../notes/items/OI-150%20Opportunity%20type%20comes%20from%20a%20Lead%20picklist.md)
registra un _«deploy check-only»_ della mappatura il 22/09. **Un deploy check-only
non cambia nulla nell'org.** Campo e record type sono deployati, quindi in UAT la
picklist sembra funzionare ma alla conversione non fa nulla.

### 45.3 🔴 Lavoro deployato che nessun commit contiene (OI-171)

Alle **07:59–08:00 UTC di oggi** l'utente amministratore condiviso `ROMI COMPANY` ha
modificato in UAT `QuoteManageProductsController` e l'LWC `quoteManageProducts`. La
modifica aggiunge a Gestisci Prodotti uno **sconto percentuale o un prezzo manuale solo
per i bundle**. **Il contenuto non corrisponde ad alcun commit su alcun branch.** È la
quinta volta che si trova lavoro nell'org e non nel controllo sorgente.

**L'ordine conta:** un deploy di `DevMain` per risolvere il §45.2 lo sovrascriverebbe,
quindi va prima fatto il commit. Quel deploy porterebbe in UAT anche le quattro
modifiche `without sharing` di
[OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md):
19 classi di questo tipo su `DevMain`, 15 nell'org.

### 45.4 Cosa è cambiato dal §36

| Al 14/09                                                    | 23/09                                                                                          |
| ----------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| Catena Mexal solo nell'org (9 classi)                       | 🟢 **Nel controllo sorgente e deployata**; l'org coincide con `DevMain` salvo la formattazione |
| Credenziali solo nell'org, deploy pulito fallisce due volte | 🟢 3 named credential e 3 external credential in `force-app/`                                  |
| Mappatura edizione 3 su 43                                  | 🟢 **13 su 51**, 38 ancora senza mappatura                                                     |
| `Happy Team` assente da `Evento__c`                         | 🟢 Presente                                                                                    |
| Invecchiamento preventivi non costruito                     | 🟢 Pianificato ogni giorno alle 01:00 UTC, tre esecuzioni completate                           |
| DocuSign                                                    | 🟢 15 job di busta in sette giorni; il log mostra 11 riusciti e 4 errori                       |
| Tranche sulle righe ordine 3 su 36                          | 🟢 **15 su 60**; 58 su 76 righe preventivo                                                     |
| Sincronizzazione notturna Mexal non pianificata             | 🔴 Ancora non pianificata                                                                      |
| La catena Mexal non è mai partita                           | 🔴 **0 su 45** ordini con stato Mexal; la guardia `isSandbox()` è ancora presente (OI-137)     |
| Copertura 0 su 4.737                                        | 🔴 **0 su 7.756**, 79 voci; ultima esecuzione di test il 04/08                                 |

### 45.5 Non costruito, con una data di UAT

- **Contratto** — `Contract` ha zero campi custom e nulla lo scrive. **UAT 5/10.**
  [OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)
- **Check-in** — 0 su 31 Asset hanno un id QR e non esiste un endpoint di check-in.
  **UAT biglietti 30/09.**
  [OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)
- **Agente dall'anagrafica cliente** — nessun campo su nessuno dei quattro oggetti.
  **Correzione:** la validazione che blocca la conversione, registrata il 22/09 come
  costruita, è stata annunciata, non costruita.
  [OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
- **Regola duplicati Lead** — solo le cinque regole standard.
  [OI-163](../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
- **Automazione dichiarativa** — zero Flow di progetto, invariato.

⚠ L'org ha **tre utenti umani attivi, tutti System Administrator**, uno dei quali è il
login condiviso `ROMI COMPANY`. Non esiste ancora alcun account di test del cliente
(promessi per il 6–13 ottobre).

## 46. Aggiornamento 23/09/2026 — la migrazione ottiene un perimetro, la sospensione ingressi si scioglie, e il record type del Lead è ancora vuoto

Passaggio esterno, watermark **2026-09-22T22:00Z**. Due riunioni drillate:
[Check Data Import](../notes/meetings/2026-09-23%20Check%20Data%20Import.md) (cliente,
2h29m — la sessione più lunga del progetto) e
[Test Pre Demo](../notes/meetings/2026-09-23%20Test%20Pre%20Demo.md) (interna, 1h33m,
⚠ trascrizione deformata dalla macchina e non utilizzabile come evidenza).

### 🟢 La sospensione degli ingressi si scioglie — perché il cliente è stato informato

[OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md) è
**risolta**. Fabrizio Paganelli ha posto al gruppo, di persona, la sua stessa richiesta
scritta del 22/09: un fattore di conversione sull'anagrafica prodotto. Aurel Mrruku ha
risposto _«di anagrafica articolo, no. Di anagrafica campagna»_: i record di ingresso
stanno sull'**edizione di campagna**, come blocchi di date copiati sul biglietto alla
generazione. Elena Spini ha stabilito che l'intero meccanismo è **Fase 2**. Fabrizio
Paganelli ha ripetuto il meccanismo due volte e l'ha accettato.

🟢 **Il comportamento di Fase 1, enunciato dal cliente stesso:** _«Oggi facciamo che un
biglietto è un ingresso, anche se viene 6 giorni diversi.»_ **Un biglietto, un ingresso —
Mastery di sei giorni compresa.** Vedi
[la decisione](../notes/decisions/Decision%20-%20ingressi%20live%20on%20the%20campaign%20edition%20and%20are%20Fase%202.md).

🔑 **E l'integrazione del check-in trova il suo scopo.** La scansione è una **chiamata API
in ingresso verso Salesforce**, che deve restituire un _errore parlante_ quando gli
ingressi del blocco precedente non sono completi — non l'aggiornamento unidirezionale
dell'asset che questo record porta dal 22/09. Anche questo è Fase 2, **benché il riepilogo
automatico della sessione lo elenchi tra i passaggi successivi**; la trascrizione non
sostiene quella lettura
([OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)).

### 🟢 La migrazione ha un perimetro, per la prima volta

> **Elena Spini** (`02:04:53`): _«Una cosa super importante. Tutto ciò che è preventivi non
> verrà \[portato\] su Salesforce […] Verrà portato su Salesforce tutto ciò che deve finire
> su Mexal, che è già su Mexal per storico.»_

**Si migrano solo gli ordini storici.** Preventivi, offerte e opportunità nascono **ex
novo** →
[OI-172](../notes/items/OI-172%20Historical%20quotes%20and%20offers%20are%20not%20migrated.md).
🔴 **I tutor dovranno quindi reinserire a mano ogni preventivo pendente, e Marco Montesi
non era presente.**

Deciso nella stessa sessione e confluito in
[OI-165](../notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md):
la chiave di aggancio dell'account è il `codice cliente esterno`; si importano solo i
contatti con un nome azienda, gli altri in attesa delle indicazioni della direzione **dal
1° ottobre**; i dati di test sono filtrati a mano sui record con P.IVA. 🟢 **Lo stesso
giorno 1.010 articoli sono stati caricati via Bulk API senza errori**, con voci di Listino
Standard per tutti — registrato dagli sviluppatori stessi su `DEV_LeadAgenteBundle`.
🔴 **Restano assenti stima, sequenza di produzione e responsabile del cut-over.**

### Modifiche al modello dati concordate col cliente

L'`IBAN` è **rimosso** dal modello dei locali e sostituito da un testo libero
**`Categoria statistica Mexal`**; `tipologia attività` diventa **multi-selezione** e vive
sul locale, non sull'account; i campi di stato cliente complessi sono **eliminati**
anziché nascosti per una fase futura; lo stato attività ATECO diventa una **picklist
ristretta**; `codice fiscale`, `codice SDI` e ATECO arrivano tutti dalla **chiamata
Anticipay**, con il codice fiscale posto uguale alla P.IVA **solo** quando Anticipay non
restituisce nulla. `classificatore rete` è rinominato **`categoria provvigioni cliente`** e
la **`zona` passa dall'utente tutor all'account**.

### 🟢 OI-159 risposta in venti ore

Fabrizio Paganelli ha annotato riga per riga l'elenco di campi di Mirko Merendi il **23/09
alle 12:16:50Z**. **Salesforce deve `Tipologia pagamento` e `Agente`**; cinque campi
appartengono alla procedura Mexal; **`Gestione ratei di riga`** — l'unica voce che questo
record non copriva — è **spazio di progetto senza casistiche attuali**. Una riga è stata
trattenuta di proposito, il ramo italiano della fatturazione elettronica, ed è diventata
[OI-173](../notes/items/OI-173%20San%20Marino%20fiscal%20transcoding%20table.md), in scadenza
alla **call del 24/09 alle 10:00 con Mirko Merendi** — lo slot liberato dal rinvio della
sessione ordini/migrazione.

### 🔴 Il percorso Lead, la sera prima del test

- **[OI-164](../notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
  è ancora aperta.** La causa è stata pubblicata nel gruppo dev alle 10:26 CEST; Elena Spini
  ha sollecitato alle 12:51; alle **18:28:13** ha scritto **_«il rt è sempre blank»_**. La
  correzione è ora prevista per **la mattina del giorno dell'UAT**. Nello stesso messaggio
  ha aggiunto una seconda aspettativa: dal record type `Diretta` si attende **solo `New` e
  `Qualificato`**.
- 🔴 **NUOVA —
  [OI-174](../notes/items/OI-174%20ROMI%20mail%20blocks%20DocuSign%20envelopes%20to%20the%20dev%20team.md):
  il gateway di posta ROMI blocca le buste DocuSign** verso Aurel Mrruku e Rexhina Hysi.
  DocuSign è la **seconda metà della sessione del 24/09**, e **nessuno ha verificato se un
  destinatario del dominio cliente sia coinvolto.**
- 🟢 **[OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
  è costruita dopotutto**, superando la correzione della mattina: `7eab757` alle 18:47 CEST
  crea `Agente__c` su Account, Lead, Quote e User più la validation rule che blocca la
  conversione. ⚠ **Su un branch senza pull request**, senza `zona` né `categoria provvigioni
cliente`, **e la regola blocca ancora la conversione mentre il cliente sta valutando.**

### La build

Due merge su `DevMain` alle 09:41 CEST (PR #55 `DEV_leadDiagnose`, PR #56
`DevAnitaDocuSign`), poi due push serali che **non** sono su `DevMain`: `7d0f990` di Anita
Aga (**PR #57, aperta** — branding set e tema Pienissimo, automazione delle voci di
listino, `Quote.Is_Primary__c`, `Opportunity.Preventivo_Primario__c`, `ProductCodeTrigger`,
+212 righe su `QuoteTriggerHandler`) e `7eab757` di Rexhina Hysi (**nessuna PR**).
🔴 **`Standart` è invariato**, al quinto passaggio;
[OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md) è
invariata; la copertura è **0 su 7.756**.

## 48. Aggiornamento 25/09/2026 — il flusso di recall funziona, ma il bundle da palco poggia su un presupposto che nessuno ha costruito

Sweep su richiesta, watermark **2026-09-24T22:00Z**. Una riunione analizzata:
[UAT: Recall Tutor + Bundle](../notes/meetings/2026-09-25%20UAT%20Recall%20Tutor%20e%20Bundle.md) (cliente, 2h13m50s — la seconda sessione di collaudo).

### 🟢 Cosa ha funzionato

Sono stati mostrati l'opportunità Recall Tutor, il link di checkout, l'email di checkout e
un ordine WooCommerce agganciato all'opportunità. Concordato seduta stante: un **pulsante**
al posto del link in chiaro; l'**email del contatto principale** precompilata; il **nome
del cliente** e il **nome del tutor** al posto di _"gentile cliente"_ / _"team
Pienissimo"_. 🟢 **Configura Bundle** blocca il salvataggio se le righe non tornano con il
prezzo del bundle, il controllo che Fabrizio Paganelli aveva chiesto. 🟢 **I prodotti
singoli arrivano solo da Mexal; solo Fabrizio Paganelli crea i bundle in Salesforce**
([decisione](../notes/decisions/Decision%20-%20single%20products%20come%20only%20from%20Mexal%20and%20only%20bundles%20are%20built%20in%20Salesforce.md), conferma di `BUN-06`).

### 🔴 La scoperta: le tranche devono esistere sul bundle, non solo sul preventivo

Una vendita da palco funziona così: Fabrizio Paganelli crea il bundle **con una data di
scadenza su ogni riga**, e Sabatino Rinaldi mette su WooCommerce il codice del bundle e
l'importo della prima tranche. **Salesforce deve poi ricevere l'intero ordine del bundle.**
ROMI ha costruito le tranche solo sul Preventivo, e **una vendita da palco non ha
preventivo**. Aurel Mrruku: _"questo peso proprio mi mancava"_. Concordato: le tranche si
potranno definire anche alla creazione del bundle, ereditate e modificabili dai preventivi.
**Circa una settimana di lavoro, re-test dal vivo il 2 ottobre** ([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md)).
⚠ `ORD-02` del registro dice ancora solo Preventivo; non modificato.

### Altre decisioni

- **Quattro tipi di vendita**: palco diretta (nessuna opportunità), Recall Tutor, Pack
  Tutor (entrambe via WooCommerce), e preventivi personalizzati, che **non** passano mai da
  WooCommerce.
- **Il tipo `Recall Tutor` diventa `WooCommerce`**, con origine obbligatoria Recall Tutor /
  Pack Tutor ([OI-182](../notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md)).
- 🔑 **L'anno del bundle è l'`Anno accademico`**, ribaltando la regola dell'anno solare del
  23/07; `Evento` → `Evento di origine`; nuovo flag `Presenza piattaforma` ([OI-46](../notes/items/OI-46%20Bundle%20classification%20picklists.md)).
- Il template email (codice oppure modificabile da admin) è **una scelta del cliente**,
  dopo revisione con la direzione ([OI-183](../notes/items/OI-183%20The%20checkout%20email%20template%20choice%20is%20with%20the%20client.md)).

### 🔴 Calendario

**Il 02/10 diventa il re-test WooCommerce; il marketing slitta al 07/10**, un giorno dopo
la chiusura della finestra UAT, perché il marketing si può collaudare solo in produzione. Il
deploy parziale in produzione del 28–29/09 proposto da Elena Spini è rimasto aperto
([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)). Marco Montesi: _"una parte di questa riunione… la dobbiamo rifare"_.
Il cliente non considera accettato il flusso di recall.

### La build

Le PR **#59, #60 e #61 sono in merge** il 25/09. 🔴 **La #59 ha portato `Account.Agente__c`
su `DevMain` accanto a `Codice_Agente_Esterno__c`**, quindi il conflitto tra i due campi è
ora sulla linea principale ([OI-178](../notes/items/OI-178%20Two%20agent%20field%20implementations%20exist%20on%20two%20branches.md)). 🔴 `Firmato` non è ancora in `force-app`, e
`Standart` è invariato (settimo passaggio).

### ✅ Deciso via sessione drill-me (25/09/2026)

- **La settimana del 28/09 va alle tranche a livello di bundle**; il deploy parziale in
  produzione slitta alla settimana del 5/10 (da chiedere a Elena Spini) (drill-me 25/09/2026).
- **Il registro viene aggiornato subito, come v1.6**, nello YAML e in entrambi i documenti
  (`Firmato`; `ORD-01/02`, `DM-17`; `BUN-08`; `SAL-21`), e **inviato al cliente come unico
  insieme di modifiche alla chiusura dell'UAT** ([OI-184](../notes/items/OI-184%20Register%20v1.6%20goes%20to%20the%20client%20as%20one%20change%20set%20at%20UAT%20close.md)).
- **Restano entrambi i campi agente**, con una sincronizzazione: il lookup per persone e
  validazione, il codice per Mexal (drill-me 25/09/2026).
- **Nuovi record type puliti `Standard` e `WooCommerce`**; `Standart` e `Recall_Tutor`
  vengono ritirati dopo la rimappatura dei record UAT (drill-me 25/09/2026).

⚠ Il §47 (24/09) non è mai stato scritto in italiano; va recuperato.

## 49. Aggiornamento 25/09/2026 (sera) — la lacuna bloccante è stata costruita lo stesso giorno, e il Contratto si è ristretto a una sola famiglia di prodotti

Sweep notturno, watermark **25/09/2026 13:00Z**. Due sessioni interne e una PR unita.

### 🟢🔑 La build: `Bundle_Tranch__c` esiste, otto ore dopo la scoperta della lacuna

**La PR [#62](https://github.com/Calm-Coders/pienissimo/pull/62) è stata unita su
`DevMain` alle 18:07 CEST** (`a5f9370`), dal branch `DevAnita25/09` di Anita Aga. Commit
`04696bd` alle 17:03 CEST: _"Created an object for Bundle Tranch, created a new component
for tranch creation, edited the existing logic for quotes that contain an bundle."_

Il nuovo oggetto è un **template di tranche sul prodotto bundle**, cioè la forma che il
cliente ha chiesto quella mattina:

| Campo              | Tipo   | Descrizione nei metadati                                                    |
| ------------------ | ------ | --------------------------------------------------------------------------- |
| `Bundle__c`        | Lookup | A `Product2`, **filtrato sul record type `Bundle`**                         |
| `Data_Scadenza__c` | Data   | _"Due date copied to the quote tranche created from this bundle template."_ |
| `Sequenza__c`      | Numero | _"Order of this tranche in the bundle payment plan."_                       |

Con **`Tranche__c.Bundle_Tranch__c`** — _"The bundle tranche template that generated this
quote tranche"_ — così una tranche ereditata è distinguibile da una creata a mano, e
**`BundleComponent__c.Bundle_Tranch__c`** per la riga. Inoltre
`BundleTranchController.cls`, l'LWC `bundleCreateTranch` (532 righe di JS), un layout, una
record page, un permission set `Full_Permission` e un ampio rifacimento di
`bundleProductAssignment` — il componente che il cliente ha visto fallire in mattinata.

🔴 **Resta bloccante.** Il **lato ordine WooCommerce non è nel diff**: un ordine che prende
le tranche dal bundle ignorando il prezzo WooCommerce non ha alcun file a supporto, e il
02/10 è il ri-test WooCommerce. `Data_Scadenza__c`, `Sequenza__c` e `Bundle__c` sono tutti
opzionali, quindi nulla impone un piano coerente. Una sera ha prodotto l'oggetto e il lato
preventivo — **la stima di "almeno una settimana" non va letta come battuta**
([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md)).

🟢 La stessa PR ha portato su `DevMain` i **campi Campaign** — `Anno_Accademico__c`,
`Data_Inizio_Evento__c`, `Data_Fine_Evento__c`, `Data_Avvio_Bruciatura__c`,
`Tipologia_Evento__c`, `Luogo__c`, `Indirizzo__c`, `Parcheggio__c`, `Orario_Inizio__c`,
`Zoom_Meeting_Id__c`, `Link_Iscrizione_Infopoint__c`, `Prodotto__c` — e il record type
**`Campagna_Figlio`**, per la sessione del 30/09.

### 🔑 Contratto: solo `Performance Plus`, creato a `Firmato`, e il suo sviluppatore obietta

[Interna post UAT Contratto e Fase Due](../notes/meetings/2026-09-25%20Interna%20post%20UAT%20Contratto%20e%20Fase%20Due.md)
(17:00 CEST, 1h05m05s, Aurel Mrruku ed Elena Spini) ha ripercorso il Business Blueprint
sezione per sezione.

- 🔑 **L'oggetto `Contract` di Salesforce è per `Performance Plus` e nient'altro.** Elena
  Spini, due volte: _"Oggetto contratto su salesforce è solo performance plus."_
  L'ampiezza `attivazione/rinnovo` si restringe alla famiglia Plus.
- 🔑 **Viene creato al passaggio a `Firmato`**, superando la collocazione del 17/09 alla
  trasmissione a Mexal — il trigger è quindi
  [OI-151](../notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md),
  **che è ancora assente da `force-app`.**
- 🟢 `stato` è **`nuovo` / `rinnovo`**; il terzo valore `in corso` è stato eliminato perché
  non rintracciabile, e il valore si legge dal **record type dell'opportunità**, dato che
  esistono sia `Plus` sia `Rinnovo Plus`. `valore totale` è il valore dell'ordine.
- 🔴 **Il suo sviluppatore sostiene che non debba esistere.** I ritorni notturni di Mexal
  aggiornano le tranche, che già contengono lo stato finanziario: _"contratto non vedo
  nessun legame… che senso ha."_ Azione concordata: **portarlo a Fabrizio Paganelli lunedì
  28/09 alle 10:00 e chiedere la struttura Zoho da replicare**
  ([OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
  [OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)).

### 🔑 Gli stati della tranche, letti dall'org in diretta

Il Blueprint diceva `creato` / `chiuso` / `acquisito`. Aurel Mrruku ha aperto l'org durante
la call e ha letto **`aperto` · `parzialmente pagato` · `pagato`** — errati tutti e tre.
`parzialmente pagato` significa che solo alcuni item di quella tranche sono pagati. E
l'ordine arriva a **`Incassato` solo quando ogni tranche è `pagato`**, non all'ultima:
_"perché l'ultima trance non è corretta."_ Una tranche **può** coincidere con una singola
riga d'ordine ([OI-50](../notes/items/OI-50%20Tranche%20object.md)).

### 🟢 Il Business Blueprint non è stato consegnato al cliente

Elena Spini: _"non glielo darò mai oggi perché non se lo merita"_; Aurel Mrruku concorda nel
merito — la mattinata aveva cambiato la macchina a stati del preventivo e la logica dei
bundle. Un documento che ometteva `Firmato` sarebbe uscito sbagliato; **non è uscito**
([OI-179](../notes/items/OI-179%20The%20Business%20Blueprint%20goes%20to%20the%20client%20with%20unchecked%20points.md)).
Al cliente è andato invece il **testbook UAT**
([OI-187](../notes/items/OI-187%20The%20UAT%20testbook%20is%20with%20the%20client%20for%20comment.md)).

### 🔴 Calendario: il marketing scavalca la data di approvazione

`UAT: Flussi MKT Biglietti` è stata riprogrammata **due volte in diciannove minuti** — alle
16:34Z a giovedì 15 ottobre, alle 16:52Z a **venerdì 16 ottobre**. La nota al cliente ne dà
la ragione e risolve la questione: _"la nostra priorità attuale è stabilizzare e validare la
piattaforma in ambiente di test, così da arrivare nelle migliori condizioni al passaggio in
produzione, dove verranno poi condotti i test per i flussi Marketing."_ 🔴 **Il 16 ottobre è
oltre la data di approvazione del 13 ottobre**: il marketing diventa l'unico modulo il cui
test di accettazione cade fuori dal periodo di accettazione, dopo essere passato da 02/10 a
07/10 a 16/10 in due giorni
([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
In calendario anche: **Test WooCommerce** venerdì 02/10 12:00–13:00, e il follow-up interno
settimanale spostato dal lunedì al **martedì alle 17:00**.

### Punti nuovi

- 🔴 **[OI-185](../notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)**
  (bloccante) — il cambio nominativo **rigenera il biglietto come nuovo Asset con un nuovo
  QR code**, deliberatamente, perché sopravviva il dato storico. Un bottone sull'Account
  elenca tutti i biglietti di quell'account. 🔴 Aurel Mrruku: _"Io non ce l'ho pronta questa
  roba"_ — e l'UAT biglietti è il **30/09**. Il rinvio deve coprire **tutti i biglietti
  dell'account**, perché il marketing non può sapere quale sia il nuovo.
- 🔴 **[OI-186](../notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)**
  — ruoli, profili e permessi **non sono mai stati discussi con il cliente**. Quattro profili
  sono dedotti dall'organigramma, e **non esiste un elenco utenti** — solo ~18 codici agente.
  Il go-live è il 21 ottobre.
- **[OI-187](../notes/items/OI-187%20The%20UAT%20testbook%20is%20with%20the%20client%20for%20comment.md)**
  — `Testbook_UAT_Lead_Opportunita` è andato al cliente alle 17:27Z con una richiesta di
  commenti e **senza data**, mentre il cliente ancora non può accedere.

### Altre decisioni

- **Fase 2, per decisione ROMI e non ancora confermata dal cliente:** note di credito,
  storni e correzione dei pagamenti
  ([OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)).
  🔑 È ora a verbale il motivo per cui il bottone sull'asset è stato abbandonato: **le
  tranche stanno a livello di prodotto e possono non contenere alcun biglietto.** Anche
  l'app di check-in è Fase 2.
- **La generazione del QR code alla creazione del biglietto ha per la prima volta un
  responsabile** — Rexhina Hysi, assegnataria
  [nella call di allineamento delle 15:31](../notes/meetings/2026-09-25%20Alignment%20Interno%20Prodotti%20e%20Bundle.md),
  con il QR collegato al documento standard.
- **Pulizia dei campi prodotto e bundle:** da rimuovere `product family`, `bundle selling
price` e `product price`, da mantenere `is active`. 🔴 Il prezzo impostato su un bundle non
  coincide con quello calcolato dalle sue righe, e gli sconti vanno impostati riga per riga.

### Non fatto

- L'org **non** è stata aperta, quindi `STATUS.md` non è stato rigenerato; la picklist delle
  tranche qui sopra è una persona che legge in condivisione schermo, non una query.
- Nessuna trascrizione è stata copiata in `meetings/` e nessun recap per riunione è stato
  scritto in `meetings/results/`, come in ogni run dal 27/08.
- ⚠ **Il §47 (24/09) manca ancora nel recap italiano.** Terzo run che lo segnala.

## 50. Aggiornamento 28/09/2026 — il cliente ha dato uno scopo al Contratto, e la lacuna bloccante sull'ordine bundle è stata costruita

Sweep notturno, watermark **2026-09-25T22:00Z → 2026-09-28T22:00Z**. Tre giorni, una
sessione con il cliente, sedici commit.

### La domanda sul Contratto ha avuto risposta ribaltandola

ROMI è entrata in
[Tema Contratti e Open Point](../notes/meetings/2026-09-28%20Tema%20Contratti%20e%20Open%20Point.md)
(28/09 10:02 CEST, 1h03m02s, Aurel Mrruku · Elena Spini · **Fabrizio Paganelli**) con
l'intenzione di chiedere se l'oggetto Contratto potesse essere eliminato. L'obiezione
di Aurel Mrruku del 25/09 era che i ritorni Mexal aggiornano le tranche, che già
contengono lo stato finanziario, e ha posto l'alternativa direttamente al cliente: i
cinque campi possono stare sull'ordine.

🔑 **L'oggetto sopravvive, e per una ragione che il record non conteneva.** Fabrizio
Paganelli non lo ha difeso in ottica per-ordine, lo ha riformulato come **storia
contrattuale del cliente**:

> _"l'importante è che noi da qualche parte abbiamo un contenitore dove per ogni
> cliente io posso vedere quando è stato attivato da data a data, qual era l'importo
> complessivo, si è pagato tutto."_

🟢 Aurel Mrruku lo ha accettato su questa base e lo ha ribadito lui stesso — _"è
collegato al cliente, quindi serve un'entità"_. **L'obiezione è superata, non
respinta.**

Cosa ha deciso la sessione:

- 🔑 **Un Contratto per ordine.** La vista pluriennale si legge dai diversi Contratti
  dell'Account, non collegando più ordini a un unico Contratto.
- 🟢 **Tre campi finanziari, ognuno con un uso dichiarato:** `ordinato` dall'ordine,
  `fatturato` e `incassato` dalle letture notturne Mexal. `ordinato − fatturato` è
  quanto resta da fatturare; **`fatturato − incassato` misura la puntualità del
  cliente.**
- 🔑 **`data di attivazione` è un campo distinto e manuale, e i dodici mesi decorrono
  da quella** — non dalla firma né dall'ordine — perché i clienti acquistano e
  rinviano l'attivazione.
- 🔑 **Due nuovi campi testo, `strategist` e `digital`**, per la quindicina di persone
  che seguono un contratto. Deliberatamente non lookup: **non hanno licenza Salesforce
  e non l'avranno.**
- **Tre usi di reporting**, su tre livelli: clienti attivi (direzione), contratti in
  scadenza il mese prossimo (commerciale), chi fatturare questo mese (amministrazione).

🔴 **La struttura Zoho richiesta il 25/09 non è mai stata fornita** — ha risposto da
principi primi e nessuno ha insistito. 🔴 **Nulla è costruito, e `Firmato` è ancora
assente da `force-app`.** L'UAT del Contratto è il **5 ottobre**.
([OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
[OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md))

### 🟢 La lacuna bloccante su WooCommerce è chiusa nel repository

`0086681` (Anita Aga, 15:25 CEST, portato su `DevMain` con la PR
[#64](https://github.com/Calm-Coders/pienissimo/pull/64) alle 16:09) riscrive
**`WoocommerceOrderService.cls` (+525/−187 righe)**. Letto a `DevMain` `55101d2`, non
desunto dal messaggio di commit:

- 🟢 Gli ordini con bundle creano una `Tranche__c` per ogni template
  `Bundle_Tranch__c`, copiandone scadenza e sequenza e collegandosi a ritroso tramite
  `Tranche__c.Bundle_Tranch__c`.
- 🟢🔑 **Il prezzo WooCommerce è ignorato per le righe di bundle** — ogni riga
  componente prende l'importo da `BundleComponent__c.Unit_Spread__c`. Il prezzo del
  payload è usato solo per le righe non-bundle. È esattamente l'accordo del 25/09.
- 🟢🔑 **L'ordine non va più direttamente a `Incassato`** — succede solo per un ordine
  privo di tranche. Un ordine con bundle resta allo stato iniziale con tranche
  `Aperta`.
- 🟢 Una configurazione errata solleva errori parlanti in italiano prima
  dell'acquisizione dell'ordine.

🔴 **Nulla è stato eseguito, e nessun bundle in UAT ha i componenti mappati su una
tranche — il codice ora rifiuta per progetto un ordine così.** I bundle li crea solo
Fabrizio Paganelli e nessuno gli ha chiesto di mapparli. **Il 02/10 è la riprova.**
([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md))

### 🟢 `Standart` → `Standard`, sette run dopo

`3bd0801` elimina i record type Opportunity `Standart` e `Recall_Tutor` e aggiunge
**`Vendita_Standard`**, **`WooCommerce`** e **`Plus_Attivazione_Rinnovo`**, oltre a
`Opportunity.Origine_WooCommerce__c`. La rinomina ha raggiunto l'Apex, i LWC, entrambi
i campi `Tipo_Opportunita__c`, i layout e le record page. ⚠ Sopravvivono due
riferimenti **nel codice di test** (`TestDataFactory.cls:257` e un commento alla 260),
che falliranno contro i nuovi record type. 🔴 **Le opportunità in UAT puntano ancora ai
record type eliminati; nessuno le ha rimappate.**
([OI-182](../notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md))

### 🔑 Performance Plus si riconosce dalla categoria articolo Mexal

Nuova riga
[OI-188](../notes/items/OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md),
bloccante. Il codice prodotto che la
[OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md)
dava per inesistente esisteva: è la **`categoria articolo`** Mexal — **`C10`
attivazione, `C11` rinnovo**, con **`C20` (servizi spot, inclusi i servizi Google) che
è una vendita normale** e non genera né ordine né contratto. 🟢 Aurel Mrruku ha
ritirato la propria proposta di tabella di mappatura una volta appurato che la
categoria basta.

🔴 **Fabrizio Paganelli deve i nuovi codici articolo Plus, ciascuno con un numero di
tranche**, e intende portare a `annullato` i ~20 codici `C10` attuali. **Il 28/09 non
è riuscito a produrli e non ha dato una data**; l'UAT Performance Plus è il
**5 ottobre**. ⚠ **I servizi Google sono stati classificati in due modi nella stessa
sessione**, e la riconciliazione che ha proposto — ricodificarli come `C10`/`C11` —
**non l'ha decisa.**

### 🟢 Note di credito e correzione incassi: ora Fase 2 confermata dal cliente

Il record del 25/09 le dava come **decisione ROMI, non confermata**. Fabrizio
Paganelli ha confermato entrambe di persona: _"rimandiamo sia al tema della nota di
credito che questo qui alla fase due."_ Le sue motivazioni sono nuove — volumi bassi e
🔑 **su Mexal la nota di credito non ha un ordine sottostante**, quindi è doppio
inserimento manuale su entrambi i sistemi. ⚠ **Ha chiesto che sia verificato e nessuno
è stato incaricato.** 🟢 La Fase 2 sarà rilasciata in modo incrementale, con priorità
interne; la Fase 1 no, perché tutte le strutture devono esistere per accogliere la
migrazione. 🔴 **Ha chiesto in quali mesi cada la Fase 2 e non ha avuto risposta.**
([OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md))

### 🔑 Permessi: la prima dichiarazione del cliente

**`tutti vedono tutto` a livello di record**, confermato come modello operativo del
cliente stesso — _"facciamo che al momento tutti vedono tutto e poi l'importante è che
non tutti possano modificare tutto."_ **Lettura aperta, modifica ristretta.** 🔑 La sua
motivazione è un episodio Zoho in cui una modifica di configurazione non annunciata
**ha bloccato la sua fatturazione per giorni**, e vuole la configurazione riservata a
persone nominate. 🟢 Forma concordata: **un profilo più permission set, senza gerarchia
di ruoli** — che supera i quattro profili dedotti da ROMI dall'organigramma. 🔴 **Quali
funzioni riceveranno un permesso ad hoc è rinviato a dopo l'UAT**, cioè dopo
l'approvazione del 13/10. 🔴 **La lista utenti era l'altro scopo della sessione e non è
mai emersa.**
([OI-186](../notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md))

### Altri movimenti

- 🟢 **`rifiutato` è risolto:** lo stato resta `Rifiutato`, la motivazione diventa
  **`sostituito da altro preventivo`**. Confermato anche: si può lavorare su più
  preventivi in parallelo, e uno può essere modificato e reso principale invece di
  essere sostituito.
  ([OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md))
- 🟢 **Le credenziali DocuSign sono arrivate alle 10:27Z**, sollecitate da Fabrizio
  Paganelli stesso entro l'ora. 🔴 Inviate in chiaro nel corpo della mail — **i valori
  non sono riportati in nessun punto di questo repository**. 🔴 La Named Credential in
  Prod punta ancora a `demo.docusign.net`.
  ([OI-111](../notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md))
- 🟢 **La generazione del QR è stata costruita** (`AssetQrService`,
  `BarcodeGenerator`, `TicketQrImage`, Rexhina Hysi) ed è arrivata su `DevMain` con la
  PR #63. 🔴 **La rigenerazione da cambio nominativo no**, e l'UAT biglietti è il
  **30/09**.
  ([OI-185](../notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md))
- 🔑 **Infopoint è confermata in Fase 2** e nominata per la prima volta; resta valido
  il disegno _la scansione aggiorna Salesforce via API_. `TicketQrLookupService.cls`
  (317 righe) esiste su `DevMain_exposeEndpoint`, **non su `DevMain` e senza PR**.
  ([OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md))
- 🔑 **Ora una data di PROD sostiene l'UAT marketing: 12/10.** ⚠ E PROD è già avvenuto
  — `DevMain` è stato deployato in Produzione il **28/09 alle 11:28Z** — ma l'org non
  è utilizzabile così com'è (nessuna assegnazione di permission set, nessuna riga di
  configurazione integrazioni, DocuSign ancora sull'host demo). ⚠ **Elena Spini non è
  stata informata**, e pianifica sul 12/10.
  ([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md))
- 🟢🔑 **`#tproj-pienissimo` esiste** — `C0B5T3RB4FM`. Tre run precedenti lo davano per
  inesistente perché `slack_search_channels` non lo trova; la ricerca sui messaggi e
  una lettura diretta sì. Vedi
  [la nota sul canale](../notes/The%20Pienissimo%20Slack%20channel%20and%20its%20id.md).

### Date

**30/09** UAT biglietti, campagne ed eventi · **02/10** WooCommerce e Bundle, poi test
tecnico WooCommerce · **05/10** Performance Plus e date di pagamento · **06/10**
integrazione Mexal ↔ Salesforce · **16/10** flussi marketing, con obiettivo PROD entro
il 12/10 · approvazione attesa entro il **13/10** · go-live **21/10** · Zoho dismesso
il **31/10**. Stima di Elena Spini: **circa 27 giornate a finire**.

🔴 **Pienissimo è irraggiungibile il 29/09** — il loro evento aziendale più importante
dell'anno. ⚠ Un DM Slack alle 13:01 dice _"Fabrizio ha confermato per domani
mattina"_, **in contraddizione con quanto ha detto nella call registrata**. Irrisolto.

### Avvertenze

L'org **non è stata aperta**: ogni affermazione su cosa è costruito è aritmetica di
repository contro `DevMain` a `55101d2`, e `STATUS.md` non è stato rigenerato, quindi
il mirror Notion resta obsoleto. **Nessun test Apex è stato scritto, proposto o
abbozzato.** ⚠ **Il §47 (24/09) di questo documento è ancora mancante — quarta
segnalazione.**

---

## 51. Aggiornamento 29/09/2026 — un requisito dimenticato riemerge alla vigilia del suo UAT, e `Firmato` finalmente arriva

Sweep notturno, watermark **28/09/2026 22:00Z**. Il cliente è stato irraggiungibile
tutto il giorno — il loro evento aziendale più importante dell'anno — quindi quanto
segue è interamente interno a ROMI. Una sessione interna analizzata, 56m06s.

### 🔴 Il biglietto è un documento, e il record se n'era dimenticato

Alla **[sessione MKT pre-UAT del 29/09](../notes/meetings/2026-09-29%20Pre%20UAT%20Check%20giro%20MKT.md)**
(09:31 CEST, Aurel Mrruku · Elena Spini · Fabrizio Mastracci) è stato aperto a
schermo l'artefatto che il partecipante riceve davvero:
`Pienissimo_Scheda di Partecipazione ai corsi_da firmare.pdf`, **consegnato dal
cliente il 26 giugno 2026** — un documento multipagina con il QR code, i campi
dinamici di evento e partecipante e _"i Documenti di Iscrizione al corso che sono 7
pagine da consegnare al personale al check-in"_.

Il record ha sempre trattato l'artefatto come un QR code, e così anche il
responsabile tecnico: _"Serviva solo il QR Code per scaneggiare col palmare."_ Elena
Spini l'ha corretto assumendosi l'omissione — _"Questa è la base di tutto questo
progetto, va fatto, non è una scelta, purtroppo, perché noi l'abbiamo dimenticato."_
Il file era stato visto una volta, nello sweep del 14 agosto, e mai trasformato in
una nota. 🟢 La firma DocuSign è stata abbandonata; il documento no.
🔴 **L'UAT biglietti è il 30/09.** Previsione dello stesso Aurel Mrruku: _"col
cavolo che riusciamo domani. Andrà male anche domani."_
([#194](open-items.it.md))

### 🔴 WhatsApp implica una community mobile mai progettata

Leggendo il template WhatsApp del cliente, Aurel Mrruku ne ha tratto la conseguenza:
_"Di WhatsApp vuol dire che devono aprire la community da mobile. Noi non abbiamo
mai parlato di mobile fino adesso."_ I componenti custom della community **non hanno
mockup mobile né specifica responsive**, e il pulsante di rinuncia, quello di
conferma e il form partecipanti non sono mai stati aperti da telefono. Il canale era
documentato nel recap del cliente del 20 agosto; **la conseguenza mobile non era mai
stata tratta.** ⚠ Anche i template WhatsApp restano da realizzare.
([#195](open-items.it.md))

### 🔴 La regola di invio contraddice il documento di funnel del cliente

Concordato internamente: i biglietti partono **solo** a nominativi completi. Il
`SEGMENTI FUNNEL BIGLIETTI.docx` del cliente dice che chi ne compila uno su tre
**esce dal funnel** e non viene più sollecitato. Quindi quell'acquirente non viene
sollecitato e non riceve mai nulla. Nessuno dei due ha richiamato il documento.
Elena Spini l'ha messo all'ordine del giorno del **30/09** con il cliente.
([#196](open-items.it.md))

### 🟢 Cosa è stato rilasciato

- 🔑 **`Firmato` è in `force-app`**, cinque segnalazioni dopo l'accordo. `f53016d`
  (Anita Aga) lo aggiunge a `QuoteStatus` e riscrive la logica in
  `QuoteTriggerHandler`, `DocuSignQuoteEnvelopeService` e
  `QuoteAcceptanceController`; su `DevMain` alle 17:49 CEST con la PR #68.
  Verificato come sorgente, non come comportamento.
- 🔑 **Costruito lo stack del documento partecipante e diagnosticato un bug reale.**
  Un job in sandbox è fallito alle 11:20Z generando PDF da 789 byte; la causa è
  l'**utente guest del sito**, che non può renderizzare una pagina Visualforce.
  Ricostruito come platform event gestito da un utente interno, con 10 Asset → 10
  PDF in ~13 s. 🔴 **Tre dei quattro commit sono su `DevMain_exposeEndpoint` senza
  PR**, la sera prima dell'UAT che ne ha bisogno.
- 🟢 **Una via d'uscita datata dal blocco dei test marketing.** Marketing Cloud non
  è installabile in sandbox UAT: è il meccanismo dietro una riga aperta da cinque
  settimane. Aurel Mrruku porterà oggetti e record di test puliti **in produzione
  entro lunedì 5 ottobre**, con una sessione già fissata per verificarlo lì.

### 🔴 Invariato e attivo

La **mappatura edizione continua a lanciare eccezione**: errore in sandbox alle
08:59Z, `Nessuna mappatura edizione trovata per il prodotto PIENISSIMO LIVE LIVE`.
Terza occorrenza, mappatura ferma a **13 su 51**, UAT biglietti domani.

### Avvertenze

L'org **non è stata aperta**; ogni affermazione sulla build è aritmetica di
repository su `DevMain` a `4c9b121`. `STATUS.md` non è stato rigenerato, quindi il
mirror Notion resta obsoleto. **Nessuna classe di test Apex è stata scritta,
proposta o predisposta** — un fallimento confermato in `TestDataFactory.cls:257` è
solo registrato.
⚠ **Il §47 (24/09) di questo documento è ancora mancante — quinta segnalazione.**

## 52. Aggiornamento 30/09/2026 — l'UAT biglietti si è svolto, e il cliente ha ribaltato due decisioni che ROMI aveva già preso

Requirements-check notturno, watermark 30/09/2026 (2026-09-29T22:00Z). **Il contatto
con il cliente è ripreso** dopo il blackout del 29/09. Due sessioni, entrambe
analizzate integralmente dalle trascrizioni su Drive.

### 🔑 L'UAT biglietti, ore 14:00 CEST, ~1h55m

Aurel Mrruku, Elena Spini e Fabrizio Mastracci per ROMI; **Fabrizio Paganelli,
Rebecca Marmo, Sabatino Rinaldi ed Elisa Migliano** per Pienissimo. Perimetro: il
backend a monte del flusso di marketing — il flusso di marketing vero e proprio è
stato ancora rinviato.

**Ne sono uscite cinque decisioni.**

1. 🔑 **Il vincolo di pagamento è diventato una direttiva del cliente, a livello di
   tranche.** Nessun biglietto, codice QR o richiesta di nomina può partire se la
   fattura di **quella tranche** non è stata integralmente pagata e incassata.
   Fabrizio Paganelli ne ha tratto lui stesso la conseguenza sui bundle: i biglietti
   dentro un ordine bundle si rendono disponibili per tranche, non a saldo
   dell'intero ordine, _"sennò agli eventi non viene nessuno."_ Il marketing elabora
   solo gli asset in `Disponibile`, cioè la fattura saldata a livello di tranche.
2. 🟢 **La regola del tutto-o-niente è superata.** Il 29/09 ROMI aveva concordato
   internamente che i biglietti partono solo a conferma di tutti i partecipanti. Il
   cliente ha deciso il contrario: chi ne nomina tre su cinque **riceve i tre**, e i
   due non nominati restano `Disponibile` fino a essere bruciati a ridosso
   dell'evento. **Anche la premessa del progetto ROMI era falsa** — il sollecito
   quotidiano indiscriminato contro cui era stato costruito non esiste; Rebecca
   Marmo gestisce la scaletta con ritardi configurati e verifica già le iscrizioni
   parziali. La regola di uscita dal funnel scritta dal cliente, che la riunione del
   29/09 non ha mai richiamato, risulta corretta.
3. 🔴 **La finestra della tabella di mappatura passa alle date di competenza** — e
   con essa, un ordine non può più ricadere su due edizioni. Aurel Mrruku ne ha
   dichiarato il costo in riunione e Fabrizio Paganelli lo ha accettato: _"Ma infatti
   deve essere così."_ **Questo ribalta la risoluzione per riga d'ordine che lui
   stesso aveva confermato il 26 agosto**, e nessuno dei due ha rilevato il
   ribaltamento. Stimato in mezza giornata; non sviluppato; la mappatura è ancora a
   **13 su 51**.
4. 🟢 **Gerarchia delle campagne confermata come costruita** — campagna di tipo
   evento padre, tipo edizione figlia, esercitata dal vivo con date di competenza,
   date evento, anno accademico, luogo e data di avvio della comunicazione
   marketing.
5. 🟢 **Il pulsante di rinuncia scompare dopo la prima nomina.** È una regola di
   interfaccia, non una decisione sul picklist — se `Rinuncia` sia uno stato
   dell'Asset resta la domanda aperta dal 19 agosto, e non è stata posta in una
   stanza che conteneva entrambe le persone in grado di rispondere.

Inoltre: i **preventivi firmati e non pagati** ottengono una procedura (fattura
emessa alla firma indipendentemente dall'incasso; in caso di rinuncia concordata,
nota di credito e stato asset dedicato di annullamento), e i **pagamenti
dell'ultimo minuto** una proposta di meccanismo (tag su Salesforce gestiti da job
notturni, con forzatura manuale) che **nessuno è stato incaricato di realizzare**.

### 🔑 Il Post UAT, ore 16:09 CEST, ~1h23m, interno ROMI

Convocato dieci minuti dopo l'uscita del cliente, nelle parole di Elena Spini perché
_"è esploso il mondo su sto flusso che coinvolge anche MKT."_ Ha definito l'intero
contratto di invio Salesforce→Marketing Cloud:

- un **flag booleano** portato a `true` alla conferma di **almeno un** partecipante;
- una **query di Marketing Cloud** su quel flag;
- un **invio transazionale per singolo partecipante**, ciascuno al proprio
  indirizzo, immediato e non notturno — l'elaborazione batch è stata esplicitamente
  eliminata;
- una **riscrittura post-invio** sull'asset per impedire i reinvii;
- un ottavo stato asset, **`Inviato`**, scritto appena il record cambia;
- e una pagina partecipanti che mostra **tutte le tranche pagate insieme**, non una.

🔴 **Nulla di tutto questo esiste.** Su `DevMain` `0b6b828` `AssetStatus` porta sette
valori e `Inviato` non è tra questi; `Asset` non ha flag di invio, né data di invio,
né **alcun campo che nomini la propria tranche** — `Fattura_Pagata__c` è una semplice
casella di controllo, quindi un asset di bundle non può distinguere la propria rata
da un'altra. Aurel Mrruku deve a Fabrizio Mastracci la specifica del campo e
**nessuna delle due azioni ha una data**, contro un **rilascio in produzione
impegnato per lunedì 5 ottobre** e l'UAT marketing del **16 ottobre**. Il lato in
lettura è rinviato esplicitamente: i criteri di filtraggio dei biglietti pagati sono
l'unico punto classificato come _Da approfondire_, in attesa di un documento di
flusso che deve Elena Spini.

### 🟢 Cosa si è mosso nel repository

`DevMain` è passato da `4c9b121` a **`0b6b828`** con le PR #69, #70 e #71. **Lo stack
del documento partecipante è arrivato su `DevMain`** — `e2bdb1f`, `1e1ab6d` e
`963e582` sono ora antenati della head, verificato per ascendenza e non dal messaggio
di commit, chiudendo il 🔴 sollevato dal recap del 29/09. 🔴 **Il cambio nominativo
resta non sviluppato, e non è stato discusso in nessuna delle due sessioni.**

### 🟢 Una lacuna di provenienza chiusa dopo settimane

**L'indicazione dei ~60 giorni prima è di Sabatino Rinaldi, dal kickoff del 27
maggio** — riletta dagli appunti dello stesso Aurel Mrruku. Cade l'avvertenza che
quella cifra fosse stata scelta da ROMI per il cliente.

### 🔴 Invariato e attivo

- **Gli eventi su più giorni restano indecisi, e il primo ha ora una data.**
  Pienissimo Live si tiene **dal 24 al 26 novembre** con un unico check-in; la
  Mastery si divide tra aprile e maggio e il suo biglietto richiede più ingressi.
  Rinviato senza data.
- ⚠ **I due punti bloccanti sollevati la notte precedente — il documento di
  partecipazione di sette pagine e la community mobile — non sono stati discussi in
  nessuna delle due sessioni.** Il documento di partecipazione era la ragione per cui
  il sweep del 29/09 aveva dato questo UAT a rischio, e l'UAT si è svolto senza.
- L'**eccezione sulla mappatura edizione** del 29/09 non è mai stata menzionata in
  riunione.

### Avvertenze

L'org **non è stata aperta**; ogni affermazione sullo sviluppo è aritmetica sul
repository contro `DevMain` `0b6b828`. `STATUS.md` non è stato rigenerato, quindi il
mirror Notion resta obsoleto. **Nessuna classe di test Apex è stata scritta, proposta
o predisposta.** Vale la pena conservare anche l'ammissione di Aurel Mrruku: i test
UAT sono stati fatti _"troppo tardi rispetto ai test con i clienti"_, e ha terminato
la generazione dei biglietti alle **4:00** del mattino precedente. ⚠ **Il §47
(24/09) di questo documento è ancora mancante — sesta segnalazione.**

---

## 53. Aggiornamento 01/10/2026 — le logiche concordate sono andate al cliente per iscritto, e il flag di invio è stato costruito sull'oggetto sbagliato

Giro notturno, watermark **2026-09-30T22:00Z**. **Tre sessioni interne ROMI e nessun incontro con il cliente**; l'unico coinvolgimento del cliente è stata una mail ricevuta alle 18:25Z. Fonti: Gmail, Drive, Slack (tre conversazioni), Fathom, git. Le affermazioni sul costruito sono aritmetica di repository su `DevMain` **`618e646`**.

### 53.1 ✅ La specifica scritta esiste, ed è quella che il §52 attendeva

Elena Spini ha messo per iscritto le logiche del biglietto durante la notte, le ha riviste riga per riga con Aurel Mrruku all'[Interna del 01/10](../notes/meetings/2026-10-01%20Interna.md) (10:01 CEST, 40m29s) e le ha inviate a Fabrizio Paganelli, Rebecca Marmo, Sabatino Rinaldi, Marco Montesi e `amministrazione@` alle **18:25Z**, in copia Aurel Mrruku. Il §52 registrava il filtro dei biglietti pagati come _rinviato in attesa del documento scritto di Elena Spini_; **quel rinvio è superato**. Vedi [la nota sul documento](../notes/The%20agreed%20Asset%20and%20ticket%20send%20logic%20document.md).

Il flusso come scritto: asset generato in `Ordinato` alla firma del preventivo → `Disponibile` solo quando la fattura **di quella tranche** è pagata (o, in assenza di tranche, quando l'ordine arriva a **`Incassato`**) → il link `Event_Invitation__c` parte **quando almeno un asset è `Disponibile`** → la conferma di **uno o alcuni** partecipanti valorizza `Ready_for_Ticket_Dispatch__c` → Marketing Cloud seleziona su `Ready_for_Ticket_Dispatch__c = TRUE AND Ticket_Sent__c = FALSE` e invia a ciascun partecipante → la riscrittura valorizza `Ticket_Sent__c` e `Ticket_Sent_Date__c`.

🔴 **La mail chiede conferma scritta delle logiche e non è fissato alcun incontro successivo con il cliente** — lo dice la mail stessa: _"nel prossimo incontro utile (ancora da concordare, non in programma)."_

### 53.2 🔴 L'ottavo stato dell'asset concordato nel §52 è stato ritirato il giorno dopo

Il §52 registrava `Inviato` come nuovo stato dell'asset. All'Interna del 01/10 Aurel Mrruku lo ha riproposto ed Elena Spini ha declinato — _"più che assegnato. Va bene, chi se ne frega. Assegnati."_ Non compare in nessuna delle due versioni del documento. `AssetStatus` resta quindi a **sette** valori e nessuna modifica al picklist è pendente; il tracciamento dell'invio vive sui due campi.

⚠ **Nessuno dei due l'ha definito un ribaltamento**, un giorno dopo, nella stessa coppia che lo aveva concordato. Registrato qui come tale — la riga `Inviato` del §52 è superata, non pendente. ([#74](open-items.it.md), [#197](open-items.it.md))

### 53.3 🔴 I tre campi di invio sono stati costruiti su due oggetti

`5b19caa` (Rexhina Hysi, 01/10 18:43 CEST), integrato con la PR **#73**. Su `DevMain` `618e646`:

| Campo                          | Oggetto                                                                     |
| ------------------------------ | --------------------------------------------------------------------------- |
| `Ready_for_Ticket_Dispatch__c` | ✅ `Asset` — e `ParticipantRegistrationController.cls:524` lo valorizza già |
| `Ticket_Sent__c`               | 🔴 **`Order`**                                                              |
| `Ticket_Sent_Date__c`          | 🔴 **`Order`**                                                              |

**La query concordata non è scrivibile**, perché i due predicati stanno su oggetti diversi. Peggio: **una sola casella sull'ordine non può registrare che tre biglietti su cinque sono partiti** — e dopo la decisione del §52 per cui nominarne tre su cinque ne invia tre, l'invio parziale è il caso normale, non l'eccezione. La garanzia di non duplicazione per cui la riscrittura esiste si perde proprio su quegli ordini.

⚠ **Il documento lasciava aperto l'oggetto** — _"Oggetto per il Flag: Asset ? da confermare con Aurel"_ — e la revisione interna aveva messo in guardia dalla divisione **per iscritto alle 12:17 CEST, sei ore prima del commit**. 🟢 Nessun codice legge ancora i campi, quindi la correzione costa poco **prima** del rilascio in produzione del fine settimana. Nuovo punto [#199](open-items.it.md), bloccante.

### 53.4 🔴 Al cliente è stata chiesta conferma di logiche i cui open point erano stati rimossi

Il documento esiste in due versioni con testo operativo identico. La copia per il cliente perde due sezioni: `POSSIBILI PROBLEMI` (✅ corretto — è la revisione dei rischi interna a ROMI e lo dichiara) e **`Open point da confermare con il cliente`** (🔴 non corretto — per sua stessa intestazione è ciò che il cliente deve decidere). Tre dei sette sono bloccanti: **quando parte il link**, la cui formulazione attuale aprirebbe la nomina fino a undici mesi prima — caso che Fabrizio Paganelli ha escluso esplicitamente all'UAT del 30/09; **chi sblocca manualmente un incasso in ritardo**, onere operativo non assegnato; e **quale stato assume l'asset per una nota di credito** ([#157](open-items.it.md)).

⚠ Nulla indica una volontà di occultamento; il messaggio Slack di Elena Spini accorpa le due sezioni in _"op e possibili problemi"_. Il problema è l'effetto. Nuovo punto [#200](open-items.it.md).

### 53.5 ✅ La categorizzazione Performance Plus è costruita

`4f672a2` integrato con la PR **#72** alle 10:03 CEST — il diff che il §52 aveva segnalato come da leggere. Si tratta di `Product_Category_Rule__mdt`, un custom metadata type pubblico con due campi testo e due record che associano le categorie Plus di attivazione e rinnovo ai rispettivi tipi di opportunità, più `Product2.Categoria_Articolo__c`. `QuoteManageProductsController` interroga il metadato e da lì filtra il selettore prodotti, quindi **le categorie sono configurazione, non codice** — la forma che Aurel Mrruku voleva quando il 28/09 ha ritirato la tabella da mantenere a mano. `Product2.Numero_Tranche__c` esiste dal 22/09.

🔴 **I nuovi codici articolo Plus con il numero di tranche di Fabrizio Paganelli sono ancora attesi e ancora senza data.** L'UAT Performance Plus è il **05/10**. ⚠ Questo serve il [#188](open-items.it.md), **non** la mappatura edizioni del [#96](open-items.it.md).

### 53.6 ✅ Due impegni con data, e uno cade dopo il go-live

Il [Pre UAT del 01/10](../notes/meetings/2026-10-01%20Pre%20UAT.md) (17:10 CEST, ~1h33m, Aurel Mrruku · Elena Spini · Anita Aga · Rexhina Hysi) ha portato un bundle end to end in sandbox e ha prodotto:

- **Produzione nel fine settimana 03–04/10**, con creazione di record in produzione da lunedì 05/10. Il check PROD è stato re-invitato e spostato al **05/10 10:00–11:00**.
- **Una verifica end-to-end di quattro ore, tutto il team, giovedì 08/10 10:00–13:00.** ⚠ **Due giorni dopo il go-live del 06/10.**
- Le specifiche dei campi di Aurel Mrruku per Fabrizio Mastracci hanno ora **scadenza 02/10** — il §52 le registrava senza data.

### 53.7 🔴 Che cosa ha fatto emergere la prova in sandbox

- **Gli intervalli di competenza non possono sovrapporsi tra edizioni sorelle.** Un prodotto del bundle mappato su una campagna 2027 ha generato un errore in diretta; Aurel Mrruku ha escluso la sovrapposizione e Rexhina Hysi ha rimappato. L'associazione avviene per data dell'ordine compresa nell'intervallo di competenza dell'edizione. ⚠ All'obiezione di Aurel Mrruku sul passaggio d'anno si è risposto **ampliando** gli intervalli — cosa che collide con la regola di non sovrapposizione e non è imposta da nulla. ([#96](open-items.it.md))
- **Un terzo asset non è stato generato**, in silenzio, su un bundle di prova pulito. Nessuna causa accertata, nessun punto sollevato in sessione.
- **È stata rimossa la restrizione sugli sconti negativi**, quindi si può inserire qualsiasi prezzo. Nessun controllo compensativo è stato discusso.
- ⚠ **Il passaggio dell'asset a `Disponibile` è stato forzato a mano** per far proseguire la dimostrazione. Il passaggio della tranche da parzialmente a completamente pagata ha invece funzionato quando le righe d'ordine sono state marcate pagate. ([#198](open-items.it.md))

### 53.8 🔴 Ancora non affrontato, e ora più complicato

Il [#194](open-items.it.md) (il documento di partecipazione firmato, sette pagine) e il [#195](open-items.it.md) (la community mobile implicata da WhatsApp) non sono stati discussi per il **terzo giorno consecutivo**, entrambi bloccanti. ⚠ E l'Interna ha aggiunto un **vincolo sul nome del file**: l'invio preleva il biglietto dall'asset tramite un nome che inizia con `biglietto`, su un asset che porterà anche il documento del #194.

La **sequenzialità cronologica delle tranche** è nuova per iscritto — una tranche di settembre non saldata blocca i biglietti di novembre anche se novembre è pagata. ⚠ Attribuita a Pienissimo **senza citare incontro né data**, e il [#198](open-items.it.md) non ha ancora il campo tranche con cui valutarla.

### 53.9 ⚠ Stato di salute della consegna, dichiarato da entrambi i responsabili

Aurel Mrruku ha lavorato fino alle 00:24, ha _"quattro progetti in rilascio … e nessuno sta andando bene"_, dice di dover rifare interamente il componente partecipanti e alla domanda su quando sarà pronto ha risposto _"Mai."_ Elena Spini intende segnalare che il progetto è _"fuori controllo"_. **Il go-live è il 06/10.** Registrato perché è la seconda notte consecutiva in cui il record lo riporta direttamente dal responsabile tecnico.

**Registro non modificato. La versione resta 1.6** — le modifiche del 01/10 sono interne a ROMI oppure in attesa della conferma scritta del cliente, e il [#184](open-items.it.md) è il meccanismo che porta il change set alla chiusura UAT.

## 54. Aggiornamento 02/10/2026 — il fornitore dell'ERP ha definito gli stati di pagamento e il codice ne considera uno solo, e il cliente ha rifiutato le logiche di cui gli era chiesta conferma

Sweep notturna, watermark **2026-10-01T22:00Z**. **Un UAT cliente, due sessioni interne ROMI, quattro mail con il cliente** — la giornata con più contatto cliente dell'ultima settimana. Fonti: Gmail, Drive, Slack (tre conversazioni), Fathom, git, `force-app`. Le affermazioni sul costruito sono aritmetica di repository su `DevMain` **`6778b58`**.

### 54.1 🔴 I pagamenti Ri.Ba. sono letti come non pagati, e tutta la catena di disponibilità si blocca a valle

Mirko Merendi di Kreosoft ha enunciato per la prima volta per iscritto, alle 15:11Z, il dominio di valori del campo `stato_pagamento` dello scadenziario Mexal: esattamente tre valori — vuoto, `P` ed `E` — e **`E`, l'emissione della Ri.Ba., va considerato pagato al pari di `P`**. Aurel Mrruku aveva chiesto alle 14:55Z perché la chiamata reale allo Scadenziario restituiva `"E"`.

`MexalScadenzarioSearchService.cls:205` verifica solo `deadline.paymentStatus == 'P'`. Il flag che imposta attraversa l'intero progetto: `OrderItem.Mexal_Payment_Status__c` → `Tranche__c.Completamente_Pagata__c` → Asset `Disponibile` → Ordine `Incassato` → Opportunità Chiusa/Vinta → `importo incassato` del contratto Performance Plus. Quindi per qualsiasi cliente che incassi con Ri.Ba. — una modalità ordinaria in Italia — **la tranche non passa mai a `Pagata`, i biglietti non diventano mai disponibili, l'ordine non arriva mai a `Incassato` e il contratto sottostima l'incassato**, in modo permanente, perché nulla altro imposta quel flag.

`Scadenziario / Scoperto Cliente (GET)` è in agenda all'UAT di integrazione con il cliente di **mercoledì 07/10**, e il rilascio in produzione è nel weekend **03–04/10**. Aurel Mrruku ha nominato il rischio lui stesso, poche ore prima che arrivasse la risposta: _"if we start testing and the values are not defined, it's going to be a mess."_ 🟢 `Mexal_Payment_Status__c` porta già un valore `Invoiced` definito e mai scritto, quindi il caso fatturata-non-incassata ha dove stare e la correzione è un test di valore. Vedi #201.

### 54.2 🔴 La conferma che il progetto attendeva è arrivata come rifiuto

Fabrizio Paganelli e Sabatino Rinaldi hanno risposto alle 14:19:31Z: _"Non ci torna il paragrafo Regole di Business Aggiuntive, sia il punto 1 che il punto 2"_, con richiesta di una call separata mercoledì 7 ottobre. Elena Spini ha identificato le regole contestate nell'**aggregazione multievento per ordine**, e ha riferito che hanno obiettato anche sulla parte `Rinuncia`.

🟢 Quale documento intendessero è accertato e non supposto: la risposta è arrivata sul thread del Business Blueprint, e il Blueprint — letto integralmente — non ha alcun paragrafo `Regole di Business Aggiuntive`. L'obiezione riguarda il documento di logiche del 01/10, con risposta sul thread sbagliato.

⚠ **Sono le logiche che l'UAT del 30/09 ha confermato con le stesse due persone presenti.** 🔴 La risposta di ROMI non è rivederle ma dimostrarle dal vivo al meeting già fissato per lunedì, invece della call del mercoledì richiesta dal cliente — _"I really want to make them change their mind"_ — e il cliente non ha ancora accettato la sostituzione. Il #184 non può portare nel registro un testo rifiutato, e i sette open point che il #200 registra come tagliati dalla copia del cliente non gli sono ancora stati posti. Vedi #203.

### 54.3 🔑 Il Business Blueprint è stato consegnato, e porta le firme

`Business_Blueprint_Pienissimo.docx` è andato a Pienissimo alle 13:55:56Z, datato 02/10, e si chiude con le righe di firma per **ROMI Srl e Pienissimo Srl**. Era nell'elenco degli irraggiungibili dal 24/09 ed è stato letto integralmente per la prima volta. È un secondo documento che porta firme accanto a `REQUISITI.it.md`, e il repository non lo contiene.

Cosa stabilisce: la Fase 2 è enumerata (GLS, Teachable, Pienissimo Pro, automazioni multi-edizione, Info Point, note di credito); due soli profili; supporto post go-live di un mese per funzionalità rilasciata e formazione fino a 20 ore; bundle a massimo due livelli, uno per ordine, e **ammessi anche con un solo prodotto**, caso che copre già la richiesta fatta dal cliente lo stesso giorno; il ciclo di vita dell'asset a **sette stati**, confermando in modo indipendente che `Inviato` non c'è più.

🔴 Sei divergenze hanno viaggiato con esso: il trigger di sincronizzazione WooCommerce torna al solo COMPLETATO, regola superata il 27/08 da verifica dal vivo sul plugin consegnato; il §7.1 e l'elenco dei deliverable indicano **due sottodomini marketing diversi**; la `Rinuncia` è dichiarata a livello di **testata** un giorno dopo che il documento di logiche la diceva per edizione; `Firmato` compare nel flusso di accettazione ma non nella tabella degli stati del Preventivo; la mappatura edizione è descritta come **associazione** manuale, la dicitura che Aurel Mrruku aveva corretto 95 minuti prima; e **Data Cloud** è nominato come motore di deduplica mentre la Fase 1 nomina solo Sales e Marketing Cloud. Non indica inoltre **alcuna data di go-live**.

### 54.4 ✅ Il cliente ha portato a termine ordini WooCommerce, e sono state concordate sei cose

All'`UAT: WooCommerce + Bundle` del 02/10 Sabatino Rinaldi ha completato checkout tramite il link generato da Salesforce e **si sono generati quattro asset**, verificati dai log di integrazione. Un secondo ordine, effettuato in autonomia, è fallito al primo tentativo perché il codice del nuovo `pienissimo lab` non era su Salesforce; Aurel Mrruku ha mappato `ST054` dal vivo e il nuovo tentativo con `Pack 1009` è arrivato.

Concordato: **tutti i codici articolo e i bundle devono essere mappati nella tabella di mappatura edizione** sull'intervallo delle date di competenza; `unità di misura` viene aggiunta alla configurazione dei bundle; **la chiamata ad Anticipay precede l'invio di anagrafica e ordine a Mexal** sul percorso in ingresso; una **tabella di mappatura converte i codici di pagamento WooCommerce in quelli Mexal** (#204); i dati di fatturazione del checkout e il soggetto pagante popolano l'account, entrambi gli indirizzi e il contatto principale; e in caso di errore di sincronizzazione parte una **mail all'Amministrazione con appositi flag**. **La partita IVA è la chiave esterna**, confermato da entrambi i referenti del cliente.

L'approvazione formale delle logiche di integrazione è stata subordinata alla **verifica di Daniela, lunedì**. ⚠ Le fonti dicono solo "Daniela"; Daniela Morgese è l'unica nei record e il ruolo corrisponde, ma nessuna fonte riporta il cognome.

### 54.5 🔴 Fabrizio Paganelli ha sollevato un buco e la riunione l'ha lasciato cadere

Una ditta individuale può avere una partita IVA italiana perfettamente valida, non essere nel registro delle imprese e non essere riconosciuta da Anticipay. Nessuna soluzione, nessun owner, nessuna azione. Il Blueprint tratta l'esito negativo come `non applicabile` e non blocca l'ordine, quindi nulla si rompe — ma una ditta individuale non è né estera né invalida, e i ristoratori sono il target primario. ⚠ Nessuno ha stimato i volumi. Vedi #202.

### 54.6 🔴 Il #199 non si è mosso, e la finestra si è chiusa

I tre campi di invio sono esattamente dov'erano: `Ready_for_Ticket_Dispatch__c` su `Asset`, `Ticket_Sent__c` e `Ticket_Sent_Date__c` su `Order`. Nessuna decisione è registrata da nessuna parte. **La specifica dei campi dovuta a Fabrizio Mastracci il 02/10 non è comparsa**, il weekend di rilascio inizia domani, e il check interno su PROD che serve a permettergli di completare i flussi Marketing è lunedì 05/10.

🟢 Un'ipotesi che durava da due trace si chiude: `Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`, indicato come possibile risposta alla domanda sull'oggetto, è stato letto integralmente e **non lo è** — il suo blocco `Asset` elenca quattro campi e nessuno è un flag di invio. 🔑 Ma lo stesso file nomina `Data invio automatico biglietti` sulla `Campagna Figlia`: una data di invio ha una collocazione documentata sull'edizione da luglio, e il disegno costruito la ignora.

### 54.7 🔴 Altri tre buchi emersi dalla prova Performance Plus

Al Pre-UAT del 02/10 un preventivo Plus a cinque tranche è stato portato fino all'ordine firmato e al contratto. 🟢 Il Contratto corrispondeva al Blueprint clausola per clausola e la tabella di residenza fiscale ha calcolato correttamente dal vivo. Cosa ha fatto emergere: **la tranche non porta un valore**, su tutte le tranche e non solo sul Plus, e deve seguire le modifiche d'ordine (#205); **`unità di misura` manca su ogni preventivo e a livello di bundle**, risolta come `NR` e rilasciata la sera stessa; e **`Insoluto` non ha dove stare** — nessuna data di scadenza fattura persistita, nessun record fattura deciso, e i report del contratto costruiti e poi rimossi su richiesta (#206).

🔴 **I prodotti Plus non hanno ancora nomi né codici reali.** Aurel Mrruku, su quanto chiesto al cliente: _"he said I can't give you those products. Put whatever you want."_ L'UAT Performance Plus è lunedì 05/10 e `Articoli Salesforce.xlsx` non si muove dal 30/09.

### 54.8 ⬛ Correzione: il go-live è il 21 ottobre, non il 6 ottobre

Il registro porta `go_live: 2026-10-21` dal #124 — ROMI l'ha spostato per iscritto l'08/09 e Fabrizio Paganelli ne ha dato riscontro il 09/09. **Il 6 ottobre è la data di chiusura della finestra UAT.** Il recap del 01/10 e `AGENTS.md` indicavano entrambi il 6 ottobre come go-live; entrambi sono corretti. Lo status di Elena Spini del 02/10 indica indipendentemente il 21/10.

### 54.9 ⚠ Due rami non confluiti alla vigilia del rilascio, e una stima rivista

Il `73fe1bc` di Anita Aga (la mail di errore sincronizzazione, il template `Mexal_Customer_Error_Notification` e `Account.Creato_su_Mexal__c` — il flag chiesto da Elena Spini al Pre-UAT) e il `49b5401` (la logica vendita da palco, ~300 righe di `WoocommerceOrderService`) sono su `origin/DevAnita02/10` e **non in `DevMain`**. Un rilascio nel weekend da `DevMain` non porta nessuno dei due, compresa la mail di errore concordata con il cliente quella mattina.

Lo status di Elena Spini rivede la stima a **25 giornate a finire**, indica go-live 21/10 e dismissione Zoho 31/10, ed elenca nuove date: **12/10 tutto in PROD**, **16/10 UAT flussi Marketing biglietti**, test in autonomia del cliente dalla settimana prossima, e una stima di fase 2 a seguire. I suoi red flag: _"i requisiti continuano a cambiare"_ e _"sforiamo con i giorni a disposizione"_.

## 55. Aggiornamento 05/10/2026 — l'anagrafica articoli è arrivata e contraddice il modello concordato lo stesso giorno, e la regola rifiutata dal cliente è stata ricostruita prima di consultarlo

`requirements-check` notturno, watermark **02/10/2026T22:00Z**, tre giorni —
il weekend di rilascio in produzione più lunedì. **Tre sessioni il 05/10, due
con il cliente**, quattro persone lato Pienissimo presenti. Le affermazioni
sulla realizzazione sono aritmetica di repository su `DevMain` **`d526189`**.

### Il file atteso è arrivato

`Articoli Salesforce.xlsx` è stato modificato il **05/10 alle 09:24:17Z** —
poche ore prima dell'UAT che ne aveva bisogno — ed è uscito dalla lista dei
file irraggiungibili dopo quattro run notturni consecutivi. Letto
integralmente. Contiene prezzi di listino reali; **nessuno è registrato in
alcun punto di questo repository.**

È la prima affermazione autorevole di cosa siano gli articoli del cliente:
**1.010 articoli, 197 attivi.** La sua stessa tabella pivot fornisce l'elenco
delle categorie, e tre voci sono nuove per il record — `C20` è specificamente
**Servizi Google**, con un gemello di rinnovo **`C21`**, e esistono altre due
categorie di consulenza, **`C40` Manuale Operativo** e **`C41` Menù
Engineering**. Il §50 registrava `C20` come "servizi spot, inclusi Google": è
più stretto di così, e `C21` non era noto affatto.

Tre risultanze modificano punti aperti:

- **`NR_Tranche` è nell'intestazione e vuoto su ogni riga.** Il numero di
  tranche è l'unica cosa che il #188 registrava come dovuta da Fabrizio
  Paganelli, e il file che doveva portarlo non lo porta. Peggio, contraddice
  una decisione presa lo stesso pomeriggio: l'UAT ha concordato che Performance
  Plus è _un unico articolo con un campo per il numero di tranche_, e
  l'anagrafica è costruita al contrario — un articolo per tranche, col numero
  scritto nella descrizione come testo libero. Tre affermazioni incompatibili
  di un solo modello, e il nuovo punto è il **#210**.
- **`E10` nomina due eventi diversi** — Golden Numbers e Pienissimo Intensive.
  Il codice categoria è la chiave naturale per una regola articolo→edizione e
  non è univoco, quindi la mappatura del #96 non può basarsi sulla sola
  categoria. Anche il suo perimetro reale è ora misurabile: **42 articoli
  evento attivi**, su nove categorie, non 51.
- **Nemmeno un blocco `E99` attivo.** Tutti i 469 sono annullati, quindi il #48
  non ha nulla da mappare anziché un insieme parziale — coerente col #98 che
  ricrea l'anagrafica.

E un difetto di lunga data si chiude. **`E08` è Happy Team, con tre articoli
attivi**, che conferma la correzione fatta dal §40 alla lettura "Happy Team non
vende niente" — e `Product2.Evento__c` ora contiene `Happy Team`.

### La correzione Ri.Ba. è ancora a un carattere di distanza

`MexalScadenzarioSearchService.cls:205` verifica ancora solo `'P'`. Tre giorni
dopo la risposta scritta di Mirko Merendi, attraverso un weekend di rilascio in
produzione, quattordici commit e cinque PR chiuse, **nulla tocca il
predicato**, e nessuna fonte nella finestra registra una decisione.

Nel frattempo l'UAT del 05/10 ha assegnato a **Fabrizio Paganelli** di produrre
_"tutti i possibili stati e codici presenti nello scadenziario di Mexal"_ — la
stessa lista che il fornitore ha già dato, su un thread di cui Fabrizio
Paganelli stesso fa parte, cosa che nessuno in riunione ha fatto notare. E ha
acquisito un secondo dipendente: il **#208**, la nuova richiesta del cliente di
distinguere gli importi non saldati tra `scaduto` e `a scadere`, che finché `E`
è letto come non pagato segnalerebbe come scaduto ogni pagatore Ri.Ba.

### DocuSign: il piano gratuito era l'account sbagliato

Il journal del 05/10 registrava l'account DocuSign di produzione come piano
gratuito limitato a tre buste. L'UAT cliente lo ha corretto. Esistono **due**
account; l'integrazione deve usare l'utenza Pienissimo e non
`amministrazione`, che è il tenant gratuito; e Sabatino Rinaldi dichiara un
contratto chiuso per **2.500 buste annuali**. I preventivi 00000002 e 00000003
sono stati inviati e completati dalla produzione nel pomeriggio stesso, dal
vivo in sessione. ⚠ Resta solo la sua parola — nessun nome di piano né
documento è stato visto — e la mattina era iniziata con l'account inaccessibile,
costando ad Aurel Mrruku un giro end-to-end pulito dopo una notte finita alle
04:00.

### Il preventivo non è ancora un documento commerciale

Provando un rinnovo, Fabrizio Paganelli ha rilevato che prezzo di listino
unitario, quantità, unità di misura, sconto di riga e prezzo netto sono **tutti
assenti** dalla schermata del preventivo e dal preventivo. Il cliente li
richiede per riga su tutti i layout, pagine community e documenti, più il logo
— **#207**. Aurel Mrruku ha accettato e ha spiegato lui stesso l'omissione: la
realizzazione si era concentrata sulla logica di processo anziché
sull'impaginazione.

Lo schema conta più del punto. Tutti quei campi sono specificati nel file Campi
Oggetti del cliente, e così è il refresh notturno delle anagrafiche Mexal che
la stessa sessione ha deciso di andare a chiedere al fornitore — è l'`F-2`,
scritto da luglio (**#209**). Con `Data invio automatico biglietti` il 02/10,
fanno **tre disegni documentati dal cliente in quattro giorni che la
realizzazione ha trascurato**.

### La regola contestata è stata ricostruita prima del confronto

Alla sessione Lead delle 17:15 Elena Spini ha anticipato il passaggio dei link
partecipanti da per-ordine a per-edizione, come proposta per il cliente il
06/10. Il commit `4a6fe3f` è arrivato alle **17:39 CEST**: un Event Link per
coppia Ordine-Campagna, 391 righe di `EventInvitationService`, due nuovi
trigger.

L'obiezione del cliente (#203) era fondata nel merito. Alle 10:01 Aurel Mrruku
aveva ammesso che `Event_Invitation__c.Campaign__c` prendeva _"la prima
campagna che ha trovato"_ — indefinito su un ordine multi-edizione — e che
serviva un'entità molti-a-molti: _"Posso fare, però non l'abbiamo pensata."_
Quindi la modifica su cui il cliente va consultato domani era nel repository
prima del confronto, e il paragrafo che hanno rifiutato non descrive più la
realizzazione. ⚠ Internamente si continua a ritenere che non l'abbiano capito.

### Due cose sono andate bene senza che fossero chieste

**Marco Montesi ha accettato per iscritto il Business Blueprint** alle
13:20:02Z — _"direi che torna tutto, giusto tre precisazioni"_ — la prima
accettazione scritta del cliente che questo progetto abbia avuto. I suoi tre
punti sono domande, e a una di esse l'UAT Performance Plus ha risposto poche
ore dopo in un'altra stanza. **Nessuno gli ha risposto.**

E **Fabrizio Mastracci ha scritto lui stesso la specifica di invio**, quella
che Aurel Mrruku deve dal 30/09 e che era attesa per il 02/10. La sua query
legge tutti e tre i flag da `Asset` — quindi il #199 è assolto dal lato di chi
consuma — e ha aggiunto `Status = 'Assegnato'` di sua iniziativa, chiudendo il
problema #4 della tabella dei rischi del documento di logiche. **Quattro dei
dieci problemi di quella tabella sono ora chiusi**, tre per realizzazione e non
per decisione.

⏸ La prima mail marketing è comunque **sospesa**, da Elena Spini alle 18:28:50
CEST, in attesa della call col cliente del 06/10 sul link.

### Inoltre

- L'oggetto Lead è stato rivisto campo per campo per la prima volta: `Settore`
  diventa `Tipologia di attività` con la **lista di 21 valori ora consegnata**
  (#115), la deduplicazione usa email e telefono con **Partita IVA obbligatoria
  alla conversione**, i consensi si riducono a due flag, i parametri UTM
  restano nascosti.
- Matteo Distaso deve la mappatura dei campi nascosti dei due form prioritari
  **entro domani mattina** — primo passo con una data sul #14 in nove
  settimane.
- Gli strategist **condivideranno un unico account utente** per risparmiare
  licenze e compileranno la data di attivazione del contratto; il campo
  `digital` è nascosto ma mantenuto. ⚠ I fogli `Utenti` e `Profili` del file
  sono ancora intestazioni vuote (#186).
- I commit `73fe1bc`, `49b5401` e `eee1788` di Anita Aga sono ora tutti in
  `DevMain`.
- ⚠ **Il 07/10 sovrappone due impegni col cliente**: l'UAT WooCommerce e Mexal
  dalle 10:00 alle 13:00 e la call Kreosoft dalle 12:15 alle 13:00.

**Registro non modificato; resta alla v1.6.** Gli accordi del giorno sono
decisioni operative e di layout, e l'unico apporto reale del cliente — l'accettazione
di Marco Montesi — riguarda il Blueprint, non `REQUISITI.it.md`. Il #184 resta
il meccanismo.

## 56. Aggiornamento 06/10/2026 — la regola rifiutata dal cliente è stata adottata nella direzione in cui era già stata ricostruita, e tre punti bloccanti si sono chiusi nel codice

`requirements-check` notturno, watermark **2026-10-05T22:00Z**, un giorno.
**Una sessione cliente**, sei decisioni. Le affermazioni sul costruito sono
aritmetica di repository su `DevMain` **`59d4264`**.

### Il paragrafo contestato è definito, e definito come voleva il cliente

[La sessione del 06/10](../notes/meetings/2026-10-06%20Form%20Link%20per%20partecipanti.md)
si è tenuta alle 10:02 CEST per circa un'ora e mezza — Fabrizio Paganelli,
Sabatino Rinaldi, Elisa Migliano e **Rebecca Marmo** (presente nelle note
benché non nell'invito), con Elena Spini e Aurel Mrruku. È la consultazione a
cui la modifica del link era stata rimandata la sera precedente, e la prima
sessione ad affrontare il paragrafo che il cliente aveva rifiutato il 02/10.

È stata **adottata la logica di un link di nomina per edizione, non per
ordine**, e definita la `Rinuncia` per edizione: il pulsante è visibile finché
nessun partecipante è confermato per quell'edizione, poi viene nascosto e
disabilitato definitivamente, con le rinunce successive gestite offline tramite
Tutor aziendale o Assistenza. **Entrambi i punti contestati della riga 203 sono
chiusi.** Il documento corretto è stato re-inviato alle 12:47:00Z con
`per Ordine` barrato.

Il rifacimento arrivato alle 17:39 della sera prima della consultazione non è
dunque **lavoro perso**. Questo conferma la direzione, non la sequenza: l'esito
è stato deciso dal cliente che ha concordato la mattina seguente, e se avesse
chiesto altro quelle 391 righe sarebbero state buttate.

### Tre punti bloccanti chiusi nel codice in un giorno

- **La riga 201 è corretta su entrambi i percorsi.**
  `MexalScadenzarioSearchService` ora verifica `'P' || 'E'`. La correzione è
  `b74c8c4` di Anita Aga, committata il **05/10 alle 18:46 su un branch non
  unito** — ed è per questo che per quattro notti consecutive risultava immobile
  su `DevMain`, a ragione. È entrata oggi con la **PR #81**. Anche i nuovi record
  rata impostano `Pagata__c` da `P` o `E`.
- **Le righe 206 e 208 sono costruite.** `731c7ac` aggiunge **`Fattura__c`** con
  `Insoluto__c` e **`Scadenza_Fattura__c`** con una `Data_Scadenza__c` persistita
  per rata, `Stato_Scadenza__c` = `Pagata` / `Scaduta` / `A scadere`,
  `Giorni_Ritardo__c` e due viste elenco. Entrambe le formule citano il proprio
  numero di punto nei metadati. 🔴 **I report della riga 206 restano assenti** —
  i campi non sono la promessa di reportistica del Blueprint.
- **Nulla è in produzione.** Le classi sono andate su Pienissimo UAT con il job
  non schedulato; Prod non ha righe di configurazione dell'integrazione Mexal né
  job Mexal. Nessuna fattura saldata con Ri.Ba. è stata verificata end to end, e
  `Scadenziario (GET)` è all'ordine del giorno cliente del **07/10**.

### La riga 209 ha avuto il suo disegno un giorno prima della call a cui era rimandata

I campi anagrafici gestiti da Mexal sono **bloccati sull'interfaccia utente di
Salesforce**, le correzioni si fanno **su Mexal**, e un **aggiornamento notturno
passa da un'utenza dedicata che bypassa il blocco**; i campi commerciali restano
modificabili. Quindi su conflitto vince Mexal e la questione della sovrascrittura
decade. È l'`F-2` del workbook del cliente, concordato tre mesi dopo essere stato
scritto. 🔴 Nulla è costruito — né blocco, né job, né utenza — e il responsabile
della coda delle eccezioni è ancora non assegnato.

### Due consegne attese da tempo sono arrivate, e una non è leggibile

- **Tutte e quattro le picklist del Lead** — categoria, sottocategoria, origine
  lead, tipologia attività — sono state inviate da Elisa Migliano alle
  06:54:07Z, due volte, a destinatari diversi. 🔴 Il workbook esiste **solo come
  allegato di posta**: non è su Drive e questo sweep non ha strumenti per
  scaricarlo, quindi i valori non sono letti e l'elenco a 21 valori non è
  riconciliato.
- **La riga 14 si è mossa per la prima volta in nove settimane.** Matteo Distaso
  ha consegnato la mappatura dei campi nascosti la mattina in cui era dovuta e
  ha documentato **due meccanismi diversi di raccolta UTM** — i due form
  prioritari leggono gli UTM dall'indirizzo, li salvano in un cookie e li
  riattaccano all'URL dell'iframe, invece di usare campi nascosti. 🔴 **Il form
  di `pienissimolive.it` "non risulta raggiungibile"**: uno dei due,
  irraggiungibile, senza causa e senza titolare. 🔑 I form dovranno ora
  richiedere la **Partita IVA**, perché la verifica Anticipay possa girare prima
  di Mexal.

### Il funnel marketing è scritto per la prima volta

**11 email più 11 WhatsApp**, attese variabili da 2 a 8 giorni prese dal setting
dell'evento, con il controllo di uscita ripetuto a ogni passo. L'ingresso è
invariato dal 05/10. 🔴 Due domande poste a Rebecca Marmo sono senza risposta: se
WhatsApp vada in parallelo o solo come backup, e quale data evento fermi l'invio.

🔴 **Una nomina su cinque chiude il funnel.** La sessione ha eliminato i flussi
di follow-up per le nomine parziali in vista del go-live — Sabatino Rinaldi aveva
proposto follow-up dinamici ed è stato fermato per ragioni di tempo. Elena Spini
ha letto la regola di uscita, l'ha accettata, l'ha rifiutata nel merito
trentasette secondi dopo e l'ha accettata comunque: _"per me è no sense e
rischiano di aver i biglietti nominati a metà ma se va bene a loro."_ Il rinvio è
marcato `temporaneamente` e **nessuna riga di Fase 2 lo porta avanti.**

### Il go-live è stato usato per rifiutare tutto ciò che è strutturale

Dichiarato in riunione a **due settimane**, e dato come motivo per rimandare il
cambio nominativo, i follow-up dinamici, la rinuncia per singolo biglietto e la
mail di notifica sulla rinuncia totale — tutto in Fase 2.

### Cosa non si è mosso

🔴 **La riga 200, su una seconda versione.** Il documento è stato aggiornato e
re-inviato chiedendo di nuovo conferma scritta, e i **sette `Open point da
confermare con il cliente` sono ancora assenti**. Con esso sono usciti due vuoti:
la condizione della query Marketing Cloud è vuota, e riporta ancora _"Oggetto per
il Flag: Asset ? da confermare con Aurel"_ — una domanda a cui si è risposto e
che è stata deployata il 05/10. Nessuna risposta a questo watermark.

🔴 **Nuova riga 211** — Mexal rifiuta la `N` fornita dal cliente per `Codice
Fatturazione Elettronica`; Aurel Mrruku legge i valori ammessi come `P` o `S`,
esplicitamente in forma ipotetica, e ha scritto a Kreosoft. Sul percorso di invio
ordine, in agenda alla call Mexal del 07/10.

🟡 **La riga 207 è in parte arrivata** con la PR #82 — lo sconto di riga ha ora un
campo, e il PDF del preventivo, la schermata preventivo, la pagina community di
accettazione e una nuova pagina record di riga preventivo sono stati rielaborati.
⚠ Unità di misura e logo non sono toccati, e gli altri tre campi non sono stati
verificati sulle sette superfici.

## 57. Aggiornamento 07/10/2026 — il percorso dell'ordine ha funzionato da capo a fondo per la prima volta, e una decisione dello stesso giorno ha reso errato il codice dei pagamenti così come committato

`requirements-check` notturno, watermark **2026-10-06T22:00Z**, un giorno. **Due
sessioni, entrambe con il cliente** — una UAT WooCommerce/Mexal di 2h18m e la
call Kreosoft di 48m, con il fornitore dell'ERP presente. Le affermazioni sul
costruito sono aritmetica di repository su `DevMain` **`391b401`**.

### L'intera catena è andata a termine, e un incasso reale l'ha mossa

[La UAT WooCommerce](../notes/meetings/2026-10-07%20UAT%20Integrazione%20WooCommerce%20e%20Mexal.md)
si è tenuta dalle 10:00 CEST per circa due ore e un quarto — Fabrizio Paganelli,
Sabatino Rinaldi ed Elisa Migliano, con Elena Spini e Aurel Mrruku. Per la prima
volta il ciclo standard si è completato in un'unica seduta: offerta creata,
preventivo inviato, firma tramite DocuSign, cliente e ordine sincronizzati su
Mexal, fatture e scadenzari recuperati dai job schedulati, righe d'ordine e link
di pagamento aggiornati, opportunità impostata a chiusa vinta.

La parte che conta di più è l'ultimo tratto. Aurel Mrruku ha mostrato la
struttura che collega fatture a clienti, ordini e scadenzari — con chiave su
anno, tipo documento e identificativo progressivo di riga, e tracciamento di
importo residuo, stato di pagamento e giorni di ritardo. Fabrizio Paganelli ha
poi registrato un **incasso reale su Mexal**, e dopo l'esecuzione della
sincronizzazione lo stato dell'ordine su Salesforce è passato a **pagato da
solo**, aggiornando lo storico e le singole righe d'ordine. È la prima verifica
del costruito delle righe 206 e 208 su dati ERP reali, quattro giorni dopo la
creazione degli oggetti, e Fabrizio Paganelli ha espresso parere favorevole sulla
struttura integrata.

### E la decisione dello stesso giorno ha reso errato il codice dei pagamenti

Un'ora dopo, [la call Kreosoft](../notes/meetings/2026-10-07%20Temi%20Integrazione%20Mexal.md)
ha concordato come `Concordato` che una rata dello scadenzario in stato `E` è
considerata pagata **solo se la data di scadenza è nel passato**, altrimenti
_"da pagare"_. La ragione di Fabrizio Paganelli era concreta: la generazione del
flusso bancario il venti del mese porta la rata a `E` — _emesso/presentato_ —
**senza che il denaro sia arrivato** — e ha dichiarato apertamente di temere che
i biglietti venissero sbloccati su Salesforce prima del pagamento. Mirko Merendi
ha confermato che Mexal considera tale rata teoricamente pagata in base ai giorni
di esposizione.

Il codice committato non verifica la data, su nessuno dei due percorsi:

- `MexalScadenzarioSearchService.cls:205-207` imposta
  `paid = paymentStatus == 'P' || paymentStatus == 'E'`, senza alcun riferimento
  al `dueDate` letto una dozzina di righe sopra da `dt_sca_pg`.
- `Scadenza_Fattura__c.Pagata__c` è
  `OR(ISPICKVAL(Stato_Pagamento_Mexal__c, "P"), ISPICKVAL(Stato_Pagamento_Mexal__c, "E"))`.

E poiché `Stato_Scadenza__c` valuta prima `IF(Pagata__c, "Pagata", …)`, una rata
`E` non ancora scaduta risolve a **`Pagata`**, quindi l'aritmetica `Scaduta` /
`A scadere` consegnata dalla riga 208 — e il concetto di `Insoluto__c` della riga
206 — non viene mai eseguita per una Ri.Ba. **Nuova riga 212, bloccante.**

Questa è una qualificazione, non un'inversione. Il difetto della riga 201 —
contava solo `P`, quindi ogni Ri.Ba. risultava non pagata — era reale ed è
corretto. La risposta Kreosoft del 02/10 era semplicemente senza condizioni, e il
cliente l'ha qualificata cinque giorni dopo. La riga 201 resta risolta e la riga
212 porta il nuovo difetto, con entrambe le date citate. ⚠ Una cautela sulla
fonte: la riga dei _passaggi successivi_ di Gemini omette la qualifica su `E` e
marcherebbe come pagata una rata scaduta e non pagata. Fa fede il testo del
`Concordato`.

### Quattro guasti hanno impedito a un ordine di arrivare su Mexal

Ciascuno è ora una riga a sé, e tre hanno una soluzione già individuata:

- **Riga 213 — le righe arrivano sospese.** Le righe d'ordine atterrano in stato
  `S` (sospeso) anziché `E`, e un ordine sospeso non si converte in fattura.
  Fabrizio Paganelli ha corretto a mano due ordini di test. Mirko Merendi ha
  indicato il parametro — `Tipo_B_Stato_Bigga`, ⚠ trascritto dal parlato — e si è
  impegnato a una personalizzazione che copre insieme stato riga, causale,
  contropartita, tipo merce e aliquota IVA.
- **Riga 214 — il codice agente è obbligatorio.** Circa l'80% degli ordini
  WooCommerce eredita un agente dall'anagrafica cliente; il resto non ha **alcun
  valore predefinito né coda**, e l'assegnazione ricade sull'ufficio commerciale.
  Aurel Mrruku ha trovato disattivo l'agente che ha provato ad associare. Elisa
  Migliano deve chiedere a Marco Montesi quale codice usare. ⚠ Il guasto è
  visibile solo in `Integration_Log__c`, e Aurel Mrruku ne ha chiesto la
  visualizzazione nella schermata dell'ordine.
- **Riga 217 — i codici articolo.** Un codice bundle venduto dallo shop non
  esiste su Mexal. Fabrizio Paganelli vuole l'approvazione della direzione per
  rivedere circa 20–30 codici e poi pulire il database Mexal. ⚠ Nessuna data, a
  fronte di una conferma attesa il 13. **Non è una decisione sulla riga 210** —
  la contraddizione sul numero di tranche non è stata sollevata per il terzo
  giorno.
- **La causale documento** è arrivata non valorizzata, cosa che conta per la
  fatturazione elettronica di San Marino. Fabrizio Paganelli deve ad Aurel Mrruku
  il codice corretto.

### Due rilievi sui dati, non sul codice

**Riga 215 — Anticipay non copre San Marino.** Aurel Mrruku ha accertato che
risolve solo indirizzi italiani, il che ha portato la riunione a preferire lo
stato Italia per gli indirizzi compatibili. I clienti esteri lo scavalcano,
andando direttamente da Salesforce a Mexal, e devono avere la partita IVA. La
spinta è in direzione opposta un'ora dopo: la correzione ordinaria di Fabrizio
Paganelli consiste nel sistemare nazione, tipo di fatturazione elettronica e
residenza fiscale **su Mexal** quando è stata inserita l'Italia per errore. ⚠ Il
`577fc5c` non mergiato di Anita Aga aggiunge
`accountRecord.BillingCountry = 'IT'` senza condizioni — coerente con il solo
Italia, e registrato come fatto del diff anziché come difetto, perché se sia
inteso applicarsi ad account effettivamente sammarinesi non è stato accertato.

**Riga 216 — lo shop ha riversato gli arretrati.** L'attivazione manuale
dell'invio a Salesforce ha inoltrato **ogni ordine mai trasmesso**, quindi ordini
passati di clienti reali e nominati sono arrivati in Salesforce durante i test.
Sabatino Rinaldi lo correggerà nel plugin. 🟢 Questo risponde alla domanda che
Aurel Mrruku gli aveva posto alle 10:34:40Z del giorno prima e a cui non ha mai
avuto riscontro per mail: **non** erano test del cliente. ⚠ Rende inoltre la
cancellazione concordata di dieci giorni di account di test più rischiosa di un
filtro per prefisso, dato che ordini reali sono mescolati a quell'insieme.

### Il calendario di rilascio è finalmente esplicito

| Data                        | Cosa                                                                                    |
| --------------------------- | --------------------------------------------------------------------------------------- |
| **12 ottobre**, 16:00–18:00 | sessione e2e sui percorsi non testati — bundle, recall tutor, performance plus, rinnovi |
| **13 ottobre**              | conferma per il rilascio in produzione, con possibilità di modifiche successive         |
| **16 ottobre**              | test marketing sui biglietti **in produzione**                                          |
| **21 ottobre**              | go-live, Fase 1                                                                         |

⚠ **Le note di Gemini datano ad agosto ognuna di queste scadenze.** I mesi sono
un errore di trascrizione: il go-live agli atti è il 21 ottobre, e l'invito a
calendario inviato da Elena Spini lo stesso giorno colloca la sessione e2e a
lunedì 12 ottobre 2026 16:00–18:00, coerente con il "dalle 16:00 alle 18:00"
delle note stesse.

Contro quel calendario, **nuova riga 218, bloccante**: Fabrizio Paganelli ha
dichiarato in riunione che **la direzione — Daniela Morgese — non ha ancora letto
il Business Blueprint**, e ha messo in dubbio la tempistica proprio su quella
base. Il Blueprint è l'unico documento di progetto che un rappresentante del
cliente abbia accettato per iscritto, ed è stato consegnato il 2 ottobre.
Sabatino Rinaldi si è impegnato a inoltrarglielo prima della fine della riunione.
Un'obiezione sollevata dopo il 13 cade tra la conferma per la produzione e i test
marketing in produzione.

### Cosa è stato concordato, e cosa rinviato

Dalla sessione WooCommerce sono usciti cinque `Concordato`: i codici delle
modalità di pagamento (carta e PayPal → Mexal `2`, bonifico → `12`), l'agente
congelato alla creazione dell'ordine, i libri convogliati sull'unico shop, le
**utenze UAT solo a Fabrizio Paganelli ed Elisa Migliano** con esclusione del
personale commerciale, e la conferma del 13 ottobre. La call col fornitore ne ha
aggiunti altri quattro: lo stato di pagamento qualificato dalla data, l'aliquota
IVA prelevata dall'anagrafica articolo, il campo costi/ricavi lasciato invariato,
e il blocco dei campi anagrafici.

Quel blocco è la **riga 209 con l'assenso del fornitore**, il giorno dopo che il
design era stato concordato internamente, e nomina quattro campi per la prima
volta — indirizzo di fatturazione, partita IVA, residenza fiscale, agenti.
L'elenco dei campi ha ora due titolari, Fabrizio Paganelli ed Elena Spini. ⚠ Il
riassunto di Gemini comprime la sincronizzazione in _"l'anagrafica cliente debba
originare da Salesforce"_, che si legge come un'inversione del design del 06/10;
la trascrizione mostra che non lo è — le correzioni si fanno su Mexal e tornano
di notte, esattamente come registrato. ⚠ Aurel Mrruku ha indicato lui stesso il
buco residuo: un indirizzo modificato in Salesforce viene comunque spinto su
Mexal al successivo invio ordine, e il blocco è ciò che lo chiude. 🔴 Nulla è
costruito.

La **nuova riga 219** porta ciò che è stato rinviato: il metodo di pagamento
predefinito per i bundle è `Da approfondire` in attesa delle proposte di Aurel
Mrruku ed Elisa Migliano, la tabella di mappatura non è scritta, e Palco non ha
né agente né metodo predefiniti.

### La riga 211 si è mossa senza chiudersi

La call a cui la riga 211 era in agenda si è tenuta. `N` è confermato rifiutato —
Aurel Mrruku l'ha provato e Mexal l'ha respinto — e ha cambiato il valore in `P`.
Ma Fabrizio Paganelli, leggendo un'anagrafica cliente reale, riporta _"fattura
elettronica B2B S non gestita"_ e dice di aver indicato ad Aurel Mrruku la **`M`**;
l'unica parola di Mirko Merendi sullo scambio è _"Giusto"_. Quattro valori
compaiono in una sola conversazione e **nessuna tabella di transcodifica è stata
prodotta**, quindi la `P` è in uso sulla forza di un singolo tentativo fallito
anziché di una dichiarazione del fornitore. Mirko Merendi deve la risposta sul
codice nazione / residenza fiscale.

### Marco Montesi ha finalmente avuto risposta, e una domanda è tornata indietro

Elena Spini ha risposto sul thread del Blueprint alle 14:57:40Z, due giorni dopo
il suo messaggio — il "nessuno ha risposto a Marco Montesi" che la ricognizione
portava da tempo è assolto. La creazione massiva di Opportunità per il Recall
Tutor è stata declinata per ora, _"si potrebbe pensare di includere questo nuovo
requisito in una fase successiva"_ — ⚠ **un candidato di Fase 2 creato per mail,
senza una riga di Fase 2**, lo stesso schema della riga 196. Le voci dei filtri
Perso/Errato sono modificabili dall'amministratore, nel loro caso Fabrizio
Paganelli ed Elisa Migliano.

🔴 **La domanda 3 è tornata indietro** — _"Non ho capito cosa intendi"_ — benché
il record contenesse già la risposta dal 05/10, ossia che i template email sono
modificabili direttamente in produzione. Conta più oggi di allora, perché i
flussi di cui chiedeva sono il funnel di 11 email + 11 WhatsApp scritto il 06/10,
la cui governance non è scritta da nessuna parte.

### Agli atti, e una credenziale da ruotare

Il **contratto di check-in QR è stato consegnato per mail** (Rexhina Hysi,
12:35:28Z): il payload del QR è **l'id dell'Asset, non il `CampaignMember.Id`**
che la nota mergiata ancora descrive, `CAMPAIGN_MEMBER_NOT_FOUND` è scomparso, le
scansioni ripetute sono accettate senza sostituire il timestamp originale, e
l'accesso richiesto per un utente di integrazione dedicato è elencato. ⚠ **La
mail contiene un'asserzione JWT firmata e valida e lo username di integrazione.**
Nessuno dei due è riprodotto nei record; che la credenziale sia stata fatta
circolare per mail il 07/10 è registrato perché possa essere ruotata e spostata
in configurazione. Il `b08c9a8` corrispondente **non è in `DevMain`**.

Sempre agli atti: **la fatturazione elettronica di San Marino è facoltativa fino
a fine anno e obbligatoria dall'anno nuovo** (Mirko Merendi); le categorie
provvigionali non sono native sull'ordine Mexal e stanno sull'anagrafica cliente;
e gli eventi vetrina (Tour, Food) ammettono partecipanti con dati anagrafici
sconosciuti o partite IVA fittizie, sollevato e non risolto.

### Cosa non si è mosso

I sette open point della riga 200, la riga 194, la 202, la 204, la 205 e la 210 —
sulla quale, per la terza notte, non è stato trovato nulla in alcuna fonte. L'org
non è stata aperta, quindi `STATUS.md` e il mirror Notion restano obsoleti, e
ogni affermazione sul costruito qui è aritmetica di repository. Nessun test Apex
è stato scritto, proposto o impostato.

**Registro non modificato; resta alla v1.6.** Le decisioni del giorno sono
decisioni di integrazione e operative — a quale codice ERP si associa una
modalità di pagamento, quando si imposta uno stato riga, quando una rata conta
come pagata. La regola di pagamento qualificata dalla data è quella con portata
contrattuale, perché governa quando un biglietto diventa disponibile, ed è un
**candidato per la v1.6** insieme allo scope del link per edizione e agli altri.
⚠ Il veicolo è ancora bloccato: la conferma scritta del documento di logiche
emendato è stata richiesta e non ricevuta, e il #184 non può usare un testo non
confermato.

## 58. Aggiornamento 08/10/2026 — il Business Blueprint è andato in firma, e il cliente ha riaperto due delle sue precisazioni nella stessa ora

Ricognizione dal watermark **2026-10-07T22:00Z**, un giorno. **Nessuna sessione
con il cliente** — una sessione di lavoro interna ROMI di circa due ore — e
**22 commit**, la giornata di sviluppo più intensa del progetto. Ogni
affermazione sulla build qui sotto è aritmetica di repository contro `DevMain`
**`8879f08`**; l'org non è stata aperta.

### Il Blueprint è passato, e non è passato

🟢 **Il [#218](open-items.it.md) è risolto.** Elena Spini, nella group DM
marketing alle 17:26:28 CEST: _"BBP confermato, lo stanno mandando in firma"_ —
il primo documento di progetto ad arrivare a un processo di firma, con
`Business_Blueprint_Pienissimo.docx` modificato lo stesso pomeriggio alle
15:50:44Z. L'impegno di inoltro di Sabatino Rinaldi del 07/10 è stato mantenuto.

⚠ La conferma è **di seconda mano**, riportata in una chat interna, e nulla
accerta che Daniela Morgese abbia letto il documento invece che l'approvazione
sia semplicemente passata. ⚠ La frase successiva di Elena Spini è il seguito
della segnalazione stessa: _"a 10 gg del go-live ma va bene"_. "Confermato dieci
giorni prima del go-live" è esattamente ciò di cui parlava l'obiezione di
Fabrizio Paganelli: il rischio sulla tempistica è realizzato, non ritirato.

🔴 **Ventinove minuti prima, Marco Montesi ha riaperto due delle sue tre
precisazioni** nello stesso thread.

**#222, bloccante — i flussi di notifica commerciale.** Rispondendo alla domanda
che Elena Spini gli aveva rimandato il 07/10, ha elencato gli invii automatici
mail e WhatsApp che Zoho esegue **oggi** sul funnel commerciale: un messaggio di
benvenuto e la presa in carico da parte di un tutor **entro 48 ore** su
un'opportunità da form; un messaggio di mancata risposta con i recapiti del
tutor; un messaggio quando un'opportunità passa a `Perso` con motivazione
`NON RISPONDE`; e messaggi **al cliente e al tutor** nei **5 giorni** di validità
del preventivo e al suo scadere. ⚠ Ha qualificato lui stesso l'elenco come
possibilmente incompleto, rimandando a Elisa Migliano. Nulla di tutto questo è
nel Blueprint, nel registro o nella build, 13 giorni prima del go-live, e **non**
è il funnel marketing dei biglietti — la sequenza 11+11 parte dalla partecipazione
all'evento, questi partono da eventi del ciclo di vita di opportunità e
preventivo. 🔴 **La sua domanda originaria — se siano modificabili senza passare
dall'assistenza — è senza risposta da tre giorni**, benché il record contenesse
la risposta sui template dal 05/10.

**#224 — la creazione massiva di opportunità è contestata.** Elena Spini l'aveva
rinviata a _"una fase successiva"_; lui ha coinvolto Sabatino Rinaldi, _"visto
che ne abbiamo fatte alcune di recente"_. È una constatazione di prassi corrente,
non un desiderio: rinviarla rimuove un processo funzionante al go-live. Il
candidato a Fase 2 che la ricognizione del 07/10 aveva segnalato come privo di
una riga Fase 2 **non è accettato**.

### Il difetto bloccante sui pagamenti non si è mosso, seconda notte

🔴 **Il [#212](open-items.it.md) è invariato a `8879f08`.** Entrambi i predicati
verificano ancora `P || E` senza condizione di data —
`MexalScadenzarioSearchService` e `Scadenza_Fattura__c.Pagata__c` — e `dt_sca_pg`
è ancora letto in `deadline.dueDate` una dozzina di righe sopra il predicato che
lo ignora. ⚠ Aurel Mrruku è stato in questi file oggi, e la sessione interna ha
affrontato _"la logica complessa legata alla data di scadenza e allo stato di
pagamento"_ per i flussi **senza qualificare per data il test di pagato**. Cinque
giorni alla conferma per la produzione del 13/10, e questa regola decide quando
un biglietto si sblocca.

### Cosa ha prodotto la sessione interna

La sessione del 08/10 (10:00 CEST, ~2h — Elena Spini · Aurel Mrruku · Rexhina
Hysi · Anita Aga) ha portato **sei `Concordato`**: i campi dei form si mappano a
livello di **opportunità** in una sezione marketing contrassegnata da un colore;
**l'Italia è il paese predefinito per Anticipay**; circa venti prodotti sono usati
per i test delle campagne; all'utente UAT vengono assegnati tutti i permessi;
**il codice dell'aliquota IVA viaggia dall'articolo alla riga d'ordine e di
preventivo**; e **ogni modifica a un campo del preventivo deve rigenerare il
PDF**.

🟢🔑 **Ha individuato la causa radice dell'invio ordine fallito — #223.** Le
classi di integrazione girano con `with sharing`, quindi l'utente in esecuzione
non aveva visibilità sulla classe di invio degli ordini. Due mail di eccezione
dal sandbox lo documentano, alle 09:33:59Z e 09:44:48Z, entrambe terminanti in
`INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` a
`OrderMexalIntegrationService.markOrdersQueued` riga 376. ⚠ Elena Spini aveva
letto lo stesso errore come l'assenza di DocuSign nella creazione dell'ordine.
Aurel Mrruku l'ha corretto con quattro commit su **circa quaranta classi** — 🔴
una modifica ampia al modello di sharing fatta in una mattina senza alcun test,
cinque giorni prima del deploy in produzione, che amplia ciò che i controller
della community possono raggiungere.

### Tre righe chiuse nel codice

🟢 **L'errore invisibile del #214 è costruito**, esattamente come concordato in
sessione: il `12959b7` di Anita Aga aggiunge
`Order.Mexal_Integration_Error__c`, lo colloca sulla pagina dell'ordine e lo
evidenzia tramite un `uiFormatSpecificationSet` — il colore di sfondo concordato
anziché una formattazione complessa. 🔴 La metà bloccante del #214 resta: **quale
codice agente usare per un ordine WooCommerce senza agente** è ancora senza
risposta, e Marco Montesi ha scritto due volte oggi senza che comparisse.

🟢 **Il #119 è risolto.** Il `ff3e4d4` sostituisce l'indirizzo dello sviluppatore
scritto nel codice con un nuovo custom setting
`Integration_Notification_Config__c`, letto da un servizio che valida e
deduplica, e converte allo stesso modo il servizio di notifica Mexal. È anche la
**casella dedicata alle notifiche** dovuta ad Aurel Mrruku dal 07/10. ⚠ Un'org
non configurata ora non invia **nulla** — entrambi i servizi rientrano dopo un
`System.debug` — e il record di un custom setting è dato, non metadato, quindi va
impostato a mano in UAT e in produzione.

🟡 **Il #215 si è mosso in entrambe le direzioni.** L'Italia come default
Anticipay è ora `Concordato`, e il `577fc5c` di Anita Aga che fissa
`BillingCountry = 'IT'` è entrato in `DevMain`, quindi il valore fisso attua una
decisione. 🔴 Ma la decisione è stata presa senza cliente presente, e il flusso di
ritorno notturno del #209 non è ancora costruito.

### Due nuovi difetti, e un inventario finalmente identificato

🔴 **#220** — Aurel Mrruku ha segnalato che una tranche vuota si poteva salvare.
⚠ Entrambi gli LWC disabilitavano già il Salva per quel caso prima del commit di
oggi, quindi il percorso che ha usato non è identificato e nessuna regola
server-side lo impone; il `1468961` di Anita Aga ha aggiunto la spiegazione
mancante più i blocchi su date duplicate e passate.

🔴 **#221** — il `Concordato` secondo cui ogni modifica a un campo del preventivo
deve rigenerare il PDF **non è costruito**. Il `090d9e2` di Rexhina Hysi è
intitolato _"refresh on pdf generation"_ e corregge invece il ricaricamento della
pagina dopo una generazione manuale.

🟢 **Il [#14](open-items.it.md) ha il suo inventario identificato dopo quindici
settimane.** L'"Excel dei 100+ form" è `Mappatura_Zoho_Forms_Pienissimo.xlsx`,
modificato alle 08:05:35Z: **106 form attivi, 1.588 campi**, estratti il 16/07
dall'account Zoho `segreteria5`, con le colonne del CRM di destinazione **da
compilare da ROMI**. 🔴 Nessuna data per la revisione di Pienissimo, e quali dei
1.588 campi siano in ambito non è dichiarato.

🟡 **Il #207 è stato rivisto internamente** — unità di misura inclusa, la lacuna
registrata nella voce del 06/10 — ma non con il cliente; quella è la sessione e2e
del 12/10, e il logo non è stato menzionato.

### Agli atti

⚠ **La credenziale QR ha lasciato ROMI.** Rexhina Hysi ha reinviato l'assertion
JWT attiva e il nome utente di integrazione a Elena Spini alle 15:55:45Z, ed
**Elena Spini li ha inoltrati a una casella sul dominio del cliente alle
16:31:15Z**, in cc una casella amministrativa condivisa. Registrato, mai copiato
— e la rotazione chiesta il 07/10 non è avvenuta, quindi la credenziale è ora
fuori dal controllo di ROMI. ⚠ Una password UAT è stata pubblicata nella group DM
di sviluppo alle 09:26:56 CEST; ⚠ si sta adottando Proton Mail per la condivisione
delle credenziali.

Inoltre: **Elena Spini deve una stima per il supporto post-lancio**, settimanale
o mensile, perché sia lei sia Aurel Mrruku si aspettano che i clienti non leggano
la documentazione; il **test di accettazione del preventivo in community continua
a fallire** con _"Non è stato possibile completare la richiesta"_ e la causa non è
stata chiarita in sessione; Aurel Mrruku dichiara **completato il 95% dei flussi
core**; **l'80% dei destinatari apre la mail da mobile**, quindi la pagina di
accettazione richiede un lavoro mobile senza titolare e senza data; e i vecchi
prodotti Mexal non aggiornati richiedono ancora una pulizia e una rimappatura.

**Il registro non è emendato; resta alla v1.6.** Le decisioni della giornata sono
interne e operative — dove sta un campo, su quale paese Anticipay si assesta,
quando un PDF si rigenera. L'unica voce con portata contrattuale è il **#222**,
perché gli impegni delle 48 ore e dei 5 giorni sono promesse verso il cliente;
entra tra i candidati alla v1.6 anziché forzare un emendamento, poiché il
veicolo resta bloccato sulla conferma scritta mai ricevuta del documento di
logiche emendato (#184).

**Gli id OI-189–OI-193 restano riservati. Il prossimo id libero è 225.**

## 59. Aggiornamento 09/10/2026 — il cliente è tornato al tavolo, il canale di status ha rotto una settimana di silenzio, e un invio rivolto al cliente è in errore in un org che nessuno ha identificato

Ricognizione dal watermark **08/10/2026T22:00Z**, un giorno. **Una sessione
cliente** — una call di 31 minuti con Fabrizio Paganelli — **13 commit**, e il
primo status su `#tproj-pienissimo` dopo sette giorni. Ogni affermazione sulla
build qui sotto è aritmetica del repository su `DevMain` **`edc063b`**; l'org non
è stata aperta.

### Una decisione presa con il cliente, e costruita lo stesso pomeriggio

🟢 **La regola di popolamento del [#96](open-items.it.md) è definita e
consegnata.** Alla
[call del 09/10](../notes/meetings/2026-10-09%20Accesso%20e%20Tema%20Prodotti.md)
Fabrizio Paganelli ha proposto di popolare la tabella di mappatura edizioni **per
categoria merceologica invece che per codice articolo**, perché la categoria
raggruppa tutti i codici articolo di un evento: _"anziché scrivere 1 2 3 4 5 6
righe… faccio solo una riga con la categoria merciologica 02."_ Aurel Mrruku ha
accettato, ha enunciato la conseguenza che voleva confermata — ogni articolo con
quella categoria, **attivo o non attivo**, viene associato automaticamente — e ha
ottenuto _"Va bene così."_ Sei righe l'anno invece di una cinquantina.

`c5e4a1e` (19:09 CEST, PR #92) la realizza: `MappaturaEdizioneProductSearch`,
`MappaturaEdizioneTriggerHandler`, gli LWC `mappaturaEdizioneNew` e un override
del pulsante Nuovo. 🔑 **È una delle poche decisioni di questo progetto concordate
con il cliente presente e implementate lo stesso giorno** — e una correzione
all'osservazione conclusiva del §58, secondo cui nessuno dei sei `Concordato` del
giorno precedente era stato preso con un cliente nella stanza.

🔴 **La collisione `E10` resta valida**: mappare un qualsiasi prodotto `E10`
mapperebbe anche gli articoli Golden Numbers su quell'edizione.

### L'espediente che richiede una decisione che nessuno ha preso

🆕 **[#226](open-items.it.md).** Fabrizio Paganelli non può toccare il
`flag annullato` — il campo che il sync articoli dovrebbe leggere — perché Zoho ne
dipende ancora: _"sennò viene fuori casino con Zoo."_ Ha invece valorizzato a `S`
il **gruppo merceologico** di Mexal sugli articoli che devono risultare attivi,
_"un escamotage solo in questo momento"_, lasciando **poco più di 30 codici
attivi** per i test, e l'ha confermato per mail alle 10:41:49Z come _"in
sostituzione provvisoria del flag annullato"_. `c147aa0` (16:56 CEST, PR #91) fa
sì che `cod_grp_merc` determini `Product2.IsActive`.

🔴 **L'avvertimento di Aurel Mrruku è il punto**, con parole sue: _"nel momento in
cui decidiamo di non usare più il gruppo merciologico, ma il Fleg annullato, io
devo fare un cambiamento a codici in produzione, sappialo"_ — e _"se dopo 2-3 mesi
decidete di non usare più questo flag e io non sono più su sul progetto, lì è un
casino. Quindi decidiamo un momento anche con la parte di business."_ La risposta è
stata _"ce lo ricordiamo"_: **una memoria condivisa, non una decisione, un
responsabile o una data.** Il confronto con il business che ha chiesto non è
avvenuto; la scadenza naturale è la **dismissione di Zoho il 31/10**.

⚠ **Entrambe le chiavi si sono mosse a mano nell'ERP in esercizio del cliente nel
giorno in cui è stato scritto il codice che le legge.** Nella stessa call Fabrizio
Paganelli ha trovato errate le **categorie** articolo su Mexal — lo stesso codice
usato per le consulenze e per Pienissimo Intensive, _"su Maxal adesso ce l'ho un
attimo invertito"_ — e le ha corrette a mano. Quelle categorie sono la chiave su
cui si basa il nuovo mapping per categoria. Né il flag né le categorie sono stati
riverificati da Salesforce.

### La fattura non può mostrare lo sconto, e l'ha sollevato il cliente

🔴 **La verifica aperta del [#145](open-items.it.md) ha risposta negativa.**
Fabrizio Paganelli ha ribadito il suo requisito commerciale — _"quando escono le
fatture io ho bisogno che ci sia prezzo di listino, lo sconto e il netto
evidenziato nelle fatture"_ — e Aurel Mrruku ha risposto che il tracciato ordine
Mexal non ha quei campi: _"noi abbiamo solo un prezzo nel tracciato, non ci sono i
campi per prezzo di listino… sui campi che ha fornito Mirko."_ Esaminando insieme
un ordine di prova dal vivo, hanno confermato che l'unico valore inviato da
Salesforce **è il prezzo netto**.

Dei cinque valori richiesti il 18/09 — quantità, prezzo di listino, valore totale,
sconto, netto — Mexal riceve l'importo netto e **non il prezzo di listino né lo
sconto**. Il PDF del preventivo li deriva ancora tutti e cinque; la fattura, che è
il documento che il cliente riceve, no.

⚠ **Era già noto una volta e parcheggiato.** Mirko Merendi aveva indicato
**un'altra interfaccia Mexal** che accetta il dettaglio e **ne ha sconsigliato
l'uso per errori di arrotondamento** — in conflitto diretto con la preferenza del
18/09 per i prezzi fissi, adottata proprio a causa degli arrotondamenti. Due
possibilità sono rimaste aperte invece che risolte: che Mexal derivi da sé il
dettaglio dal listino dell'articolo, e che il campo esista e sia stato trascurato.
**Azione, con una data finalmente:** una call con Mirko Merendi **la settimana
prossima**, slittata dal venerdì perché lui non lavora il venerdì pomeriggio. ⚠
Non fissata.

### Un invio biglietti rivolto al cliente è in errore, in un org non identificato

🆕🔴 **[#225](open-items.it.md).** Una mail di errore di flusso alle **05:53:21Z**,
non letta a questo watermark, segnala `Automazione: Invio Biglietto assegnato Flow`
in errore su `Aggiorna_Asset_Ticket_Sent`. La traccia dell'intervista porta **tre
difetti distinti**: `Get Ticket PDF` ha restituito _"Impossibile trovare i
record"_ e la decisione successiva riporta comunque **`Esito eseguito: Si_PDF`**,
quindi il ramo "nessun record" è irraggiungibile; l'elemento di invio riporta
**`Invio Biglietto inviato/a a null`**, con tracciamento di clic e aperture attivo;
e la riscrittura sull'asset è **fallita**, lasciando non scritta la protezione
contro il reinvio del [#199](open-items.it.md). `$Record` risulta null all'avvio
dell'intervista.

🔴 **`force-app/main/default/flows/` è vuota** — questo progetto **non tiene alcun
metadato di flusso sotto controllo di versione**. Il flusso esiste solo nell'org,
non può essere esaminato in un diff e non viaggerà con un deploy di metadati. ⚠
Questo qualifica anche il **[#197](open-items.it.md)**, che elenca come non
costruito l'intero contratto di invio Salesforce→Marketing Cloud: era scritto a
partire da `force-app`, e su due delle sue cinque righe l'org è più avanti del
repository — e in errore. **Lo stato di realizzazione del contratto è ora ignoto,
non "nessuno".**

⚠ **Di quale org si tratti non è accertato, e la cosa conta.** La mail nomina
`Pienissimo srl (00Dbl000005BSMH)`, rimanda all'**host base del My Domain senza il
suffisso `--partial`**, e il suo oggetto **non** è prefissato `Sandbox:` come lo
erano le mail di eccezione Apex dell'08/10. Quell'org id non compare in alcun
documento di progetto e la partial sandbox è `00DMA000004nMMr`, quindi non è la
sandbox e la produzione è la lettura naturale — **ma nessun documento stabilisce
l'id dell'org di produzione, quindi non si avanza alcuna affermazione.** Una mail
della stessa forma e dello stesso org id è arrivata l'08/10 alle 06:45:34Z per un
altro flusso ed è stata registrata senza identificare l'org. **Se è la produzione,
un invio rivolto al cliente è guasto lì a dodici giorni dal go-live**, e l'**UAT
Marketing del 16/10** è la sessione che esiste per testarlo.

### Due form sono commissionati, e i loro campi non sono in produzione

🔑 **Il [#14](open-items.it.md) ha il suo primo lavoro circoscritto in quindici
settimane.** Fabrizio Mastracci, DM marketing 11:51:54 CEST: _"Mi hanno
commissionato due form… (camerierivenditori.com e pienissimo.live/). tutti i campi
che vedi in questi form mi servono sui lead poiche atterreranno li"_, più i campi
nascosti `utm_campaign`, `utm_content`, `utm_medium`, `utm_source`, `utm_term`,
**`Interessato a`, `Categoria`, `Sottocategoria`, `Origine Lead`**. Lo status di
Elena Spini li specifica come **Web-to-Lead in HTML con `Partita IVA`
obbligatoria, UTM nascosti e pop-up di verifica**.

🔴 **I campi non sono in produzione.** Aurel Mrruku: _"questo requisitoo ci è
arrivato ieri anche a noi, non ci sono in prod sti campi, li stiamo creando in
uat"_, e il next step dello status — _"Creazione in PROD dei campi Lead necessari
ai form di Fabrizio M."_ — **non ha né responsabile né data.**

🔑 **Quattro dei campi nascosti sono le picklist del [#115](open-items.it.md)**,
ancora raggiungibili solo come allegato di posta dopo quattro ricognizioni. **Un
invio Web-to-Lead non può scrivere un valore di picklist che l'org non ha**, quindi
il workbook irraggiungibile blocca ora un deliverable già commissionato, non uno
futuro.

🔴 **Il calendario resta incerto nello stesso thread.** Lui ha chiesto _"i form
sono post live giusto?"_; Elena Spini sperava di mostrarli all'UAT ma ha stabilito
_"priorità al giro dei flussi"_ e ha chiesto un giro interno martedì o mercoledì.
La sua risposta: _"Non appena matteo mi da il numero per whatsapp"_, poi **_"Inizio
prossima settimana"_** — subordinato a **Matteo Distaso che fornisca un numero
WhatsApp**, dipendenza che non figura in nessun altro documento. ⚠
`pienissimo.live` è il form segnalato _"non risulta raggiungibile"_ nelle tre
ricognizioni precedenti e ora è una realizzazione commissionata; ⚠
`camerierivenditori.com` è un **dominio nuovo**, senza proprietario dichiarato né
autenticazione del mittente.

### Il difetto bloccante sui pagamenti non si è mosso, terza notte

🔴 **Il [#212](open-items.it.md) è invariato a `edc063b`.**
`MexalScadenzarioSearchService.cls:205-207` e `Scadenza_Fattura__c.Pagata__c` sono
identici a prima, entrambi testano `P || E` con **nessuna condizione di data**, e
`dt_sca_pg` viene ancora letto in `deadline.dueDate` **dieci righe sopra il test
che lo ignora**. La `description` del campo documenta ancora la regola non
qualificata come comportamento voluto. ⚠ Aurel Mrruku è tornato nelle classi Mexal
anche oggi e nessuno dei due commit ha toccato il predicato. **Nessuna fonte di
stanotte lo ha menzionato. Quattro giorni alla conferma del 13/10.**

### Agli atti

🟢 **Il canale di status ha rotto un silenzio di sette giorni.** Elena Spini ha
pubblicato su `#tproj-pienissimo` alle 18:45 CEST, il primo dal 02/10. Rivede la
stima **da 25 a 20 giornate a finire**, conferma la mappatura dei pagamenti
WooCommerce (carta e PayPal → codice 2, bonifico → codice 12), registra che
**l'agente resta quello presente alla creazione dell'ordine**, e dichiara che **i
libri passano sul nuovo shop WooCommerce e quindi non saranno gestiti in
Salesforce per ora**, in attesa di una modifica che Sabatino Rinaldi non ha
pianificato. Next step: **UAT end-to-end il 12/10**, **conferma del cliente per la
produzione entro il 13/10**, la call sugli sconti con Mirko Merendi la settimana
prossima, i campi Lead in produzione, **UAT Marketing il 16/10**, calendario della
formazione e proposta di Fase 2.

⚠ **Lo status sopravvaluta però una cosa.** Riporta il Business Blueprint come
_"confermato e firmato"_. L'evidenza agli atti è il messaggio dell'08/10 della
stessa Elena Spini, secondo cui veniva _mandato_ in firma (_"lo stanno mandando in
firma"_). **Nessun artefatto firmato è stato visto da alcuna ricognizione**, e il
§58 aveva registrato la firma come la cosa da cercare poi. Registrata come
discrepanza, non risolta.

🆕 **Esiste un tracker dei passi manuali**, creato da Rexhina Hysi alle 09:21:27Z e
condiviso la stessa mattina — si veda
[la nota di riferimento](../notes/Manual%20Steps%20Pienissimo%20tracker.md). È il
primo artefatto di questo progetto che raccoglie la configurazione d'org che
nessun deploy di metadati porta con sé: le impostazioni di record type sul Lead, e
l'**utente di esecuzione e la dimensione del batch del subscriber di platform
event dietro `ParticipantDocumentRequestTrigger`**, che è l'utente run-as dei
documenti partecipante. 🔴 **Entrambe le righe sono `Done` in UAT e vuote per la
produzione**, senza responsabile né data, a nove giorni dal deploy in produzione. ⚠
Due righe non sono quasi certamente l'inventario completo.

⚠ **L'attività UAT scrive ora nell'ERP in esercizio del cliente.** Aurel Mrruku ha
avvertito, non sollecitato, di aver lasciato aperte la creazione ordini e
l'anagrafica clienti su Mexal, quindi ogni ordine che Fabrizio Paganelli crea nei
test passa: _"se crei un ordine, fai tutti i step, l'ordine andrà in Mexal."_

⚠ **`Flows & Objects.drawio` si è mosso alle 13:37:28Z**, dopo sei ricognizioni
consecutive che lo segnalavano fermo. È ancora un `mxfile` che il lettore Drive non
sa interpretare, quindi **cosa sia cambiato non è accertato** — e resta l'unica
rappresentazione grafica dei flussi. Un export PNG o PDF è ancora la richiesta.

⚠ Inoltre, agli atti: la decodifica di `Natura` è stata ribadita nella stanza —
**prima lettera biglietto, seconda lettera bundle** — ⚠ dopo una partenza falsa
nello stesso scambio, quindi vale una verifica nel codice più che darla per
assodata; **circa dieci minuti di una call cliente** sono andati nel recuperare
l'accesso a Salesforce tramite Proton Pass, durante i quali l'utenza
`amministrazione@pienissimo.com` ha incontrato _"privilegi sufficienti"_ e Aurel
Mrruku ha detto di non sapere quali accessi le avesse concesso Elena Spini; e
**Fathom non ha restituito alcuna riunione Pienissimo per la quattordicesima
ricognizione consecutiva** — la sessione del 09/10 esiste solo come artefatto
Google Meet.

🔴 **Ventuno report notturni consecutivi senza una risposta umana.** Il gruppo dev
ha portato un solo messaggio dall'ultimo watermark: il report dell'08/10 di questa
stessa procedura.

## 60. Aggiornamento 12/10/2026 — un requisito da firmare è stato riscritto per allinearlo alla build, e il test end-to-end del cliente non ha lasciato traccia

`requirements-check` notturno, watermark **09/10/2026 22:00Z**, su tre giorni —
da venerdì notte a lunedì notte, con un fine settimana dentro. **Una sessione con
il cliente che non ha prodotto nulla**, **quattro commit**, il canale di progetto
di nuovo silenzioso. Le affermazioni sulla build sono aritmetica di repository su
`DevMain` **`a061f55`**; l'org non è stata aperta.

### 🔴 Il registro e il testo da firmare si sono mossi senza una decisione del cliente

`96d77de` (Rexhina Hysi, 12:22 CEST), unito come **PR #94** alle 14:41, ha
riscritto **`SAL-20`** in `requirements/pienissimo-requirements.yaml`, in
`REQUIREMENTS.md` e in **`REQUISITI.it.md`** — il testo che Pienissimo firma:

|                 | Prima                          | Dopo                                         |
| --------------- | ------------------------------ | -------------------------------------------- |
| Meccanismo      | due **task** «da ricontattare» | due **stati di parcheggio** dell'Opportunità |
| Secondo innesco | dopo il **primo contatto**     | dopo un **preventivo**                       |
| La data         | **impostabile** dall'utente    | **popolata automaticamente** all'ingresso    |
| La motivazione  | non menzionata                 | **obbligatoria**, una per stato              |

Il blocco `opportunity` del registro ha acquisito anche lo stato
`"Da ricontattare"` e tre regole, una delle quali **non è in `SAL-20`** —
_«Chiusa/Persa porta automaticamente tutti i Preventivi collegati a Rifiutato»_ —
scritta anche nella riga `Opportunità` della tabella degli stati in entrambi i
documenti.

🟢 **La realizzazione è solida e documentata** dal suo autore in OI-59, che ne
indica l'istruzione d'origine. 🔴 **Manca una decisione dietro le parole.** Lo
`status` è ancora `to_confirm`, la `version` è ancora **1.6** e in nessuna fonte
risulta una decisione del cliente sulla nuova formulazione. Il punto **#184**
esiste perché la v1.6 arrivi al cliente come **un unico** change set rivedibile
alla chiusura degli UAT: questa modifica è ora dentro il testo da firmare e fuori
da quel change set. Tracciato come **#227**.

### 🟢 Cosa consegna davvero la PR #94

Lo stato generico `Da ricontattare` accanto all'esistente `Da ricontattare -
Prev. inviato`, ciascuno con motivazione obbligatoria e data automatica in sola
lettura; un task `Preventivo Inviato` con scadenza il giorno successivo; una mail
di promemoria configurabile elaborata **48 ore dopo l'invio riuscito della mail
di accettazione** e solo mentre il Preventivo non è né `Accettato` né
`Rifiutato`; la gestione del ciclo di invio che conserva il timestamp dell'ultimo
invio quando un Preventivo torna in `Bozza`; e una cascata di massa che porta
tutti i Preventivi collegati a `Rifiutato` su `Chiusa/Persa`. Il componente
`opportunityCustomPath`, che aveva cinque stati fissi nel codice, ora ne mostra
sei. Rilasciato su Pienissimo UAT con più deployment, tutti `NoTestRun`; **nulla
in Prod**. Il testo del promemoria di Marco Montesi è ancora atteso, quindi il
template è deliberatamente modificabile.

### 🔴 L'UAT end-to-end si è svolto e ha lasciato 59 secondi di saluti

Il cliente ha fatto prove da solo nel fine settimana e le schermate non
tornavano. Fabrizio Paganelli, 12/10/2026 06:27:47Z: _«abbiamo fatto delle prove
ma non ci ritroviamo su alcune schermate. Ci aggiorniamo nella call di oggi alle
16»_.

La call si è tenuta alle **16:01 CEST**. La trascrizione Gemini si è fermata a
**`00:00:59`** — Elena Spini, prima che arrivassero gli ospiti: _«Aspetta,
facciamo stop»_ — e non è più ripresa; nessun riepilogo, nessun dettaglio, nulla
su Fathom. ⚠ Si legge come una normale cortesia e non come una decisione di
restare fuori verbale, e la conseguenza è la stessa: **quali schermate, e
rispetto a quale aspettativa, non è recuperabile.**

🔴 Due ore dopo l'e2e è stato **rinviato a mercoledì 14 ottobre, 09:00–11:00**
(_«Posticipo come richiesto»_) e un nuovo **Feedback Test UAT** è stato inserito
per **martedì 13 ottobre alle 12:00**. ⚠ L'invito spostato dichiara per la prima
volta per iscritto il perimetro dell'e2e — prodotti standard, bundle, recall
tutor/pack tutor, Performance Plus e **`libro/videocorsi`** — e quest'ultima voce
è ciò che il post di status del 09/10, della stessa Elena Spini, diceva spostato
sul nuovo shop WooCommerce e uscito da Salesforce «per ora». **Entrambe le
affermazioni sono sue, a tre giorni di distanza.**

### 🔴 Il difetto bloccante sui pagamenti è intatto per la quarta notte

**#212** riverificato byte per byte su `a061f55`: il predicato valuta ancora solo
lo stato di pagamento, la data di scadenza è ancora letta undici righe sopra, e
il campo formula con la propria `description` documenta ancora la regola non
qualificata come intenzionale. Nessun commit ha toccato i due file e nessuna
fonte lo ha menzionato. **La conferma di produzione del 13 ottobre è domani, e il
test che avrebbe esercitato il percorso dei pagamenti è ora il 14.**

### 🔴 Un nuovo passo manuale il cui orologio si misura in ore

Il tracker dei passi manuali ha acquisito una **terza riga** alle 10:20:03Z: i
quattro job notturni — `MexalArticleSyncScheduler`,
`MexalCustomerSyncScheduler`, `MexalInvoiceSyncScheduler`,
`QuoteNegotiationAgingBatch` — devono essere schedulati **come amministratore
Pienissimo**. È la prima riga vuota in `Status Uat` oltre che in `Status Prod`. Il
testo stesso di OI-59 riporta che `QuoteNegotiationAgingBatch.scheduleDaily()` ha
creato oggi il job `08eMA00000YU7OfYAL`, `WAITING`, **prima esecuzione il 13
ottobre alle 03:00 CEST**. L'Apex schedulato gira con l'utente che lo ha
schedulato: la riga esiste perché di norma è quello sbagliato. ⚠ Stessa classe di
guasto di **#223**, che è costato un invio ordine in UAT. Tracciato come
**#228**.

### 🔑 I flussi di invio biglietto sono descritti come realizzati, e una descrizione è un indizio

Fabrizio Mastracci ha pubblicato i due flussi nella DM marketing alle 09:15:18
CEST, al presente di qualcosa che funziona — la prima descrizione scritta di essi
come realizzati, cosa che conta perché questo progetto non tiene **alcun metadato
di flusso sotto controllo di versione**.

**`Invio Richiesta conferma biglietto`** si attiva sull'invito evento quando il
link di registrazione è valorizzato, lo stato del link è `Pronto` e la data di
invio è compilata; invia **fino a 11 email**, la prima subito e le successive
distanziate da un nuovo campo `Wait Interval` sull'edizione evento; si interrompe
se un biglietto dello stesso ordine ed edizione ha un esito, o se la data
dell'evento è passata.

**`Invio Biglietto assegnato`** si attiva quando un biglietto passa ad
`Assegnato`, attende **un minuto**, recupera il PDF, crea un link pubblico e lo
invia, poi imprime la data di invio.

🔑 **Quell'attesa di un minuto è un meccanismo candidato per #225.** Il PDF è
generato in modo asincrono dal subscriber dell'evento di piattaforma della riga 2
dei passi manuali; un flusso che attende un minuto fisso e poi interroga il suo
risultato è una corsa, e `«Impossibile trovare i record»` è l'aspetto che ha
quando la si perde — il che spiega anche perché il guasto sia abbastanza
intermittente da essere passato inosservato. ⚠ **Solo un candidato**: nessuno ha
aperto il flusso, nulla misura il tempo di generazione, e spiega il primo dei tre
difetti.

🔴 Tre scostamenti dal contratto del 06/10 passano senza commento: l'attesa fra
gli undici passi è ora in **minuti, non in giorni**; il biglietto viaggia come
**link pubblico, non come allegato dell'Asset** — sullo stesso Asset c'è il
documento di partecipazione firmato di **#194**, non valutato; e **WhatsApp è
sparito dalla descrizione** mentre la domanda di Rebecca Marmo — in parallelo o
come backup — è ancora senza risposta. Insieme circoscrivono di nuovo **#197**:
la marcatura `Inviato` è descritta come funzionante, e la mail di errore dice che
è fallita.

### 🔑 La regola di codifica articoli del cliente è entrata nel record

`Regole Codifica Codici Articolo.xlsx` sta nella cartella Drive dell'anagrafica
dal 21 settembre, **mai aperto da un controllo**, e si è mosso il **12 ottobre
alle 09:11:19Z**. È uno schema unico a lunghezza fissa: prefisso evento ·
tipologia biglietto · **flag bundle** · blocco numerico, con la tabella completa
dei prefissi di dieci eventi.

🟢 **Conferma la decodifica di `Natura`** che la call del 09/10 ha ribadito dopo
una falsa partenza e che MAP aveva segnalato per una verifica nel codice.
🔑 **Consegna l'elenco eventi** dovuto per posta dai primi controlli. 🔑 Rende il
codice gemello di bundle di **#48** **posizionale** invece di un suffisso
`"(B)"`, ed è la convenzione prevista da **#98**. 🔴 I codici esistono per **due
dei dieci eventi**: è una convenzione, non un'anagrafica; l'approvazione della
direzione di **#217** non risulta ancora, e il nuovo schema **non ha alcuna
posizione per un conteggio di tranche**, quindi **#210** ne resta intatto.

Accanto a esso, `Product2.Evento__c` («Evento di origine») è stato costruito su
un branch di sviluppo — un picklist ristretto degli stessi dieci eventi,
controllato da `Anno_Solare__c` — ed è il «mettere il significato in un campo» di
**#47/#76** che finalmente arriva. 🔴 Non è in `DevMain`, e nulla lo valorizza.

### 🟡 Il codice agente ora passa per il Preventivo

`27304d7` aggiunge `Quote.Codice_Agente_Esterno__c`, valorizzato dall'agente
dell'Account alla creazione del preventivo, e il trigger dell'ordine ora
preferisce il Preventivo all'Account. 🟢 Questo realizza la decisione del 03/09
per cui il codice si congela sull'ordine ai fini della provvigione. 🔴 La domanda
bloccante di **#214** — quale codice usi un ordine WooCommerce senza agente — è
intatta. ⚠ Un percorso da far verificare a una persona: un ordine con Preventivo
prende il valore del preventivo e fa `continue`, quindi un campo vuoto produce
null e salta il fallback sull'Account; registrato come percorso, non come
regressione accertata, e senza test eseguiti. 🔴 Non è in `DevMain`.

### A verbale

🟢 **#14 ha il suo primo artefatto** — Aurel Mrruku ha inviato a Elena Spini un
`lead-web-to-lead (1).html` alle 17:59:37 CEST. 🔴 I campi Lead su cui scrive non
sono ancora in Prod e quattro sono i picklist di **#115**, solo allegato di posta
al quinto controllo. 🆕 **#229** — Elena Spini ha creato il progetto Jira `PIEN`
il 10 ottobre e la mail di invito era ancora non letta; gli id `OI-NN`
corrispondono 1:1 ai numeri di riga di questo tracker e nulla dichiara come i due
si rapportino. ⚠ Il _«ho anche una notizia bella»_ di Elena Spini è finito in una
chiamata vocale e non è leggibile. ⚠ `Flows & Objects.drawio` si è mosso di nuovo
ed è ancora un `mxfile` non interpretabile. 🔴 **Gli appunti marketing del 30/07
hanno dato 404**, con un id Drive preciso da richiedere. **Fathom non ha
restituito nulla per il quindicesimo controllo consecutivo.** Il registro resta
alla **v1.6** — si veda **#227** — e il prossimo id libero è **230**.

## 62. Aggiornamento 14/10/2026 — l'amministrazione ha guidato l'intera catena commerciale, e la project manager di ROMI ha chiesto se un requisito nel testo da firmare esista

**`requirements-check` notturno, watermark `2026-10-13T22:00Z`, un giorno. Una
sessione cliente di circa due ore — [il test end-to-end](../notes/meetings/2026-10-14%20UAT%20Test%20e2e.md)
rinviato dal 12 ottobre — quattro commit, nessuna pull request unita, e la prima
sessione in cui il verbale mostra Elisa Migliano, e non Fabrizio Paganelli, alla
guida. Le affermazioni sulla build sono aritmetica di repository su `DevMain`
`29d1002`.**

### 🔑 La gamba finanziaria dell'integrazione ha girato da capo a fondo per la prima volta

Un ordine, `OC 1023`, 20.000 €, è diventato quattro fatture differite su Mexal
tramite l'_emissione differita documenti_; la fattura 10 da 5.000 € è stata
contabilizzata sul cliente 50171 con pagamento a bonifico; lo scadenzario è
rientrato in Salesforce con importo, tranche e stato di pagamento `non pagato`; è
stato registrato un incasso di 5.000 €; e i totali dell'ordine hanno riconciliato
a **ordinato 20.000 € · fatturato 5.000 € · incassato 0 € · da fatturare
15.000 €**. Poi la stessa catena è girata di nuovo per un rinnovo, sul prodotto
`N07 / plus-06` in quattro tranche.

🔴 **Due volte nella stessa sessione i dati erano aggiornati solo perché qualcuno
ha incollato Apex in una developer console.** Aurel Mrruku ha fornito due script,
Elisa Migliano ne ha eseguito uno e ha annotato la procedura. Vedi §62.3.

### 🔴 62.1 — il `SAL-20` ha una risposta, ed è l'opposto di una decisione

L'[OI-227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)
chiedeva da due giorni se il `SAL-20` riscritto fosse stato concordato con il
cliente. Due fonti del 14 ottobre, entrambe di Elena Spini, rispondono contro la
riscrittura.

Alle **17:14:01Z** ha illustrato l'**as-is** a Marco Montesi — _«la sintesi del
flusso as-is per come è stato condiviso e tracciato nei diagrammi di processo»_ —
nella forma del modello a **task**: una TASK automatica due giorni dopo che
l'opportunità entra in `In Trattativa`, oggetto _Preventivo Inviato_, **Task
Subtype `Da Ricontattare`**, scadenza il giorno successivo, più una mail di
promemoria al cliente. **È il testo che `96d77de` ha eliminato da
`REQUISITI.it.md`.**

Poi alle **18:52:58 CEST**, in DM ad Aurel Mrruku, ha citato la stessa specifica e
ha chiesto se esista affatto — _«questa parte ce l'abbiamo? c'è la creazione di
task + invio email?»_ — seguito da _«è presente sul grafico di Drawio ma non ne
abbiamo mai parlato perchè non è stata fatta o perchè non ne abbiamo avuto
modo?»_ **Nessuna risposta di Aurel Mrruku è a verbale.**

🔑 **Quindi la project manager non conosce lo stato di realizzazione di un
requisito riscritto nel testo firmabile nove giorni prima, e sta rappresentando al
cliente la versione precedente alla riscrittura.** ⚠ La sua stessa incertezza
taglia da entrambe le parti: _«non ne abbiamo mai parlato»_ significa che nemmeno
il modello a task potrebbe essere stato concordato con il cliente, quindi
**nessuna delle due versioni ha una decisione del cliente alle spalle** — peggio
di quanto il punto registrava all'inizio. 🔑 E la riscrittura ha eliminato una
**e-mail rivolta al cliente** che ROMI attende ancora dal cliente stesso: _«Verrà
fornito copy da MM»_, _«di questo siamo tuttora in attesa»_.

⚠ **Il registro non è stato emendato, deliberatamente**, per la terza notte.
Riportare indietro un testo contrattuale sulla base di due messaggi interni non
spetta a uno sweep; l'[OI-184](../notes/items/OI-184%20Register%20v1.6%20goes%20to%20the%20client%20as%20one%20change%20set%20at%20UAT%20close.md)
esiste perché la v1.6 arrivi al cliente come un unico insieme di modifiche
rivedibile. Ciò che è cambiato è che la decisione ora è informata.

### 🟢 62.2 — i flussi di notifica commerciale hanno una risposta, in negativo

L'[OI-222](../notes/items/OI-222%20The%20commercial%20mail%20and%20WhatsApp%20notification%20flows%20are%20unspecified.md),
aperto dall'8 ottobre, ha avuto risposta nella stessa mail delle 17:14:01Z:

> _«**E-mail incluse:** Sono incluse esclusivamente le e-mail di invio,
> accettazione e firma del preventivo.»_
>
> _«**Altre e-mail e integrazione WhatsApp:** Ulteriori tipologie di e-mail o
> l'invio di messaggi WhatsApp all'interno del flusso Sales non sono stati
> previsti né mai definiti nelle specifiche concordate.»_

Offerte come _«extra-perimetro/evolutiva in una fase successiva»_. **Tutti e
cinque i trigger di Marco Montesi, e WhatsApp, sono fuori perimetro.** 🔑 Uno
sopravvive, con una dipendenza dal cliente: la mail di promemoria è nell'as-is e
il suo **copy è dovuto da Marco Montesi**.

⚠ Tre cautele. La decisione di perimetro è **di ROMI, non del cliente**, e lui non
l'ha accettata. È circoscritta _«all'interno del flusso Sales»_ e quindi **non
riguarda il funnel marketing a 11 e-mail + 11 WhatsApp**: la domanda
parallelo-o-backup di Rebecca Marmo e l'[OI-195](../notes/items/OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)
restano aperti. E 🔴 **la sua domanda originaria di governance — modificabile
dall'amministratore o solo tramite assistenza — è senza risposta da dieci
giorni.**

### 62.3 — tre decisioni, una realizzata la sera stessa, e una sincronizzazione che nessuno pianifica

Tre `Concordato`:

1. **Il preventivo deve mostrare totale di listino, totale degli sconti e totale
   netto** — sul PDF **e** sul portale, su tutte le tipologie di preventivo,
   posizionati in modo coerente su desktop e mobile. 🟢 **Realizzato la sera
   stessa**: `8186816` aggiunge `Quote.Totale_Listino__c` e
   `Quote.Sconto_Totale__c` e li porta nel PDF, nella pagina di accettazione della
   community e nel layout Quote. ⚠ **Non in `DevMain`**, e la metà «fattura»
   dell'[OI-145](../notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)
   è intatta: il tracciato dell'ordine Mexal porta ancora il prezzo netto e
   nient'altro.
2. **Un preventivo di rinnovo non è modificabile** — per i prodotti bundle e Plus,
   che generano automaticamente le tranche, una modifica richiede di eliminare e
   ricreare il preventivo. Il gruppo ha valutato il margine di errore per un tutor
   al telefono e ha mantenuto il comportamento.
3. **I rinnovi non prevedono un contratto informatico di sistema**, ma solo il PDF
   del preventivo.

E l'unico `Da approfondire` della sessione, ora
[OI-238](../notes/items/OI-238%20The%20tacit%20renewal%20path%20skips%20client%20acceptance%20and%20its%20approval%20workflow%20is%20undecided.md):
il **workflow di approvazione per i rinnovi taciti** è stato rinviato a Marco
Montesi. Il comportamento in sé è stato confermato ed eseguito in diretta — per un
rinnovo tacito Performance Plus il tutor **conferma e accetta il preventivo
internamente, trasformandolo in un ordine fatturabile senza l'approvazione del
cliente**. 🔴 Il sistema ha quindi un percorso che va dal clic di un tutor a una
fattura Mexal senza alcun documento del cliente e senza passaggi di approvazione
in mezzo, e la persona che deve decidere ha ormai tre risposte in sospeso.

L'[OI-239](../notes/items/OI-239%20The%20Mexal%20scadenzario%20sync%20must%20run%20every%20half%20hour%20and%20nothing%20schedules%20it.md)
è il corrispettivo operativo. I limiti API sono stati letti **in produzione** —
3.360.000 richieste al mese, 112.000 al giorno, due chiamate per ciclo — e si è
concordato di eseguire lo script **ogni mezz'ora o ogni ora**. Il responsabile è
`[Il gruppo]`, nulla lo pianifica, ed eredita l'utente di esecuzione irrisolto
dell'[OI-228](../notes/items/OI-228%20The%20nightly%20schedulers%20have%20no%20run-as%20user%20and%20the%20first%20run%20is%20imminent.md)
**48 volte al giorno**. ⚠ In Prod non esiste alcun job di sincronizzazione Mexal.

### 62.4 — altre sette righe, e una che riconcilia una contraddizione vecchia di un mese

🔴 **[OI-241](../notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)**
— libri e videocorsi sono stati esclusi _«temporaneamente poiché Sabatino non ha
ancora trasferito tali ordini nell'istanza corretta di WooCommerce»_. 🔑 **Questo
riconcilia tre affermazioni che per tutto il mese sono sembrate incompatibili**:
il post del 09/10 secondo cui i libri avevano lasciato Salesforce, la riga di
perimetro del 12/10 che nominava `libro/videocorsi`, e l'elenco test del 13/10 che
nominava `vendita libro`. Gli ordini sono in WooCommerce, sono nel perimetro
Salesforce, e non sono testati perché risiedono nell'istanza sbagliata. ⚠ È una
riconciliazione, non una decisione.

🔴 **Tre percorsi di ordine WooCommerce non sono esercitati nello stesso
momento** — libri e videocorsi, i pacchetti tutor, e le vendite da palco
([OI-101](../notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md)),
indicate come ancora mancanti nel minuto di chiusura della sessione. 🔑 **Tutti e
tre sono il percorso senza agente dell'[OI-214](../notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md)**,
la cui domanda bloccante — quale codice usi un ordine senza agente — non è dunque
mai stata eseguita, a sette giorni dal go-live. L'altra metà dell'OI-214 si è
mossa: la regola di ereditarietà è stata enunciata al cliente per la prima volta.

Il resto: **[OI-234](../notes/items/OI-234%20Tranche%20invoicing%20when%20the%20customer%20changes%20legal%20entity%20mid-order.md)**
(tranche già fatturate in parte alla società A che devono proseguire sulla B —
Elena Spini propone la fase 2 e il cliente non ha accettato) ·
**[OI-235](../notes/items/OI-235%20A%20contract%20is%20linked%20to%20the%20account%20but%20hidden%20in%20the%20tab.md)**
(un contratto correttamente collegato e invisibile nel tab, attribuito al volume
di ordini precedenti — ⚠ un'ipotesi formulata una sola volta, e la migrazione è
all'ordine del giorno della settimana prossima) ·
**[OI-236](../notes/items/OI-236%20The%20Mexal%20order%20carries%20no%20tipo%20merce%20and%20no%20provvigioni%20percentage.md)**
e **[OI-237](../notes/items/OI-237%20Mexal%20invoices%20cite%20the%20preventivo%20instead%20of%20the%20order%20number.md)**
(⚠ **tre richieste separate puntano ora su Mirko Merendi sullo stesso tracciato**,
da due persone, senza coordinamento a verbale — e il contatto del 13/10 che
Fabrizio Paganelli si era preso non risulta avvenuto) ·
**[OI-240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)**
(⚠ **due richieste di accesso in due giorni, nessuna delle quali corrisponde a un
profilo definito**) ·
**[OI-242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)**
(il testo statico del RINUNCIA, rinviato al rilascio in produzione; ⚠ **una huddle
alle 15:35:52 potrebbe averlo risolto e la voce non è leggibile**).

### 62.5 — la causa delle categorie era più grande del sintomo

L'e2e ha colpito il guasto previsto la notte prima — un disallineamento di codici
sulla categoria **`C10`**, una delle quindici categorie senza prodotti attivi. ⚠
Non accertato come lo stesso guasto: il verbale dice _«disallineamento nei
codici»_, non che un salvataggio sia fallito, e nessuno in riunione ha nominato la
regola dei soli prodotti attivi.

🔑 **La causa che invece è emersa è più grande.** La sincronizzazione articoli
**non aveva mai scritto `Product2.Categoria_Articolo__c`**: ogni categoria in UAT
veniva dall'import del workbook di luglio, quindi ogni articolo creato da Mexal
dopo non ne aveva alcuna. Aurel Mrruku l'ha individuato, ha mappato
`sigla_cat_sta` + `nr_cat_sta` di Mexal con il numero riempito a due cifre, ha
risincronizzato 1.078 e poi 1.079 articoli senza errori, e **ha documentato tutto
lui stesso** nella [nota sulla sincronizzazione articoli](../notes/objects/The%20Mexal%20article%20sync%20to%20Product2.md).

🟢 **Due delle quindici categorie vuote dell'OI-96 sono recuperate** — `PLUS-N05`
come `C10` e `PLUS-N06` come `C11`, entrambi attivi. 🔴 **Tredici restano non
salvabili**, la regola dei soli attivi non è stata rivista, e il punto non ha
ancora né responsabile né riga. 🆕 `E12` si aggiunge a `E11` tra i nuovi valori di
categoria, e ⚠ Mexal ha sovrascritto due valori del workbook.

🔑 **L'[OI-210](../notes/items/OI-210%20The%20delivered%20article%20registry%20carries%20no%20tranche%20count.md)
si è mosso dopo sette notti silenziose.** La sessione ha usato il modello a
**campo per il numero di tranche**, quindi il `Concordato` del 05/10 è quello
operativo. 🔴 Ma il conteggio è stato digitato da uno sviluppatore, prodotto per
prodotto, in diretta in una sessione cliente; `NR_Tranche` è ancora vuoto su tutte
le 1.010 righe, e la sincronizzazione non lo scrive.

### 62.6 — Anticipay, e il difetto che due sessioni non sono riuscite a innescare

🔑 **Il limite su San Marino è stato dimostrato al cliente** per la prima volta, e
il trigger della chiamata è finalmente a verbale: gira **una volta per account, al
primo ordine**, quando viene generato il codice Mexal, per evitare costi
superflui. ⚠ Nessuno ha tratto la conseguenza: un cliente i cui dati anagrafici
cambino dopo non viene mai riarricchito. Un **404 `«Azienda non trovata»`** è
scattato in UAT alle 08:11Z ed è arrivato solo all'indirizzo ROMI cablato.

🔴 **L'[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
non si è mosso, sesta notte**, byte per byte a `29d1002`. ⚠ **E due sessioni
consecutive hanno ormai preparato il difetto senza innescarlo**: il 13 ottobre il
cliente ha costruito quattro tranche future con condizioni della famiglia Ri.Ba. e
la gamba di ritorno non è mai girata; il 14 ottobre la gamba di ritorno è girata e
il pagamento era un **bonifico**, che ha letto correttamente `non pagato`. L'unica
combinazione che fallisce non è ancora mai stata esercitata, la sua data di
conferma è passata due giorni fa, e l'OI-239 leggerebbe il predicato 48 volte al
giorno alimentando l'`incassato` mostrato al cliente.

### 62.7 — cosa attende le persone

🔴 **[OI-231](../notes/items/OI-231%20DocuSign%20closed%20the%20Pienissimo%20onboarding%20for%20non-response.md)**
— Elena Spini ha sollevato internamente la chiusura DocuSign alle 08:31Z, _«tutto
ok no? non dobbiamo far nulla?»_, **nessuno le ha risposto**, e la domanda del
cliente del 13 ottobre è senza risposta da due giorni.
🔴 **[OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)**
— ROMI ha sollecitato Andrea Parmeggiani alle 12:35Z dopo sei giorni di silenzio;
**il passaggio in produzione attende i suoi esiti**. La rotazione delle credenziali
QR: ottavo giorno.
🆕 **Un meeting `Migrazione e Go-Live` è fissato per giovedì 15 ottobre,
14:30–15:30** — Migrazione · Go-Live · Utenza per Marco · cambi di ragione sociale
per fatturazione tranche. ⚠ In riunione la sessione successiva era stata fissata
per **venerdì 09:30/10:00–12:00**; se la sessione di venerdì resti valida non è
accertato.

### 62.8 — a verbale

⚠ Il passo successivo _«Segnalare bug»_ dell'e2e **non nomina alcun bug** — seconda
sessione consecutiva in cui un difetto lato cliente viene richiamato e non
descritto · `dbef4f4` ha **rimosso WooCommerce dalla logica lead** senza
motivazione dichiarata, e un nuovo web-to-lead è stato fatto circolare per i test
nella stessa ora · **Fathom ha restituito zero riunioni per la diciassettesima
esecuzione consecutiva** · `#tproj-pienissimo` è stato **silenzioso per il quinto
giorno** · il canvas Slack è **fermo da otto settimane** · `Campi Oggetti…xlsx`,
`Flows & Objects.drawio` e il **foglio dei passi manuali** **non si sono mossi** ·
gli id OI-189–OI-193 restano riservati e il prossimo id libero è il **243** ·
🔴 **ventiquattro report notturni consecutivi senza alcuna risposta umana**.

**Nessun test Apex è stato scritto, proposto o impostato**, come da istruzione
permanente. L'org non è stato aperto; `STATUS.md` e il suo mirror Notion restano
non aggiornati.

## 61. Aggiornamento 13/10/2026 — il cliente ha completato una vendita da capo a fondo per la prima volta, e ha ribaltato il martedì ciò che aveva concordato il venerdì

`requirements-check` notturno, watermark **12/10/2026 22:00Z**. **Una sessione
cliente di ~1h34m che ha prodotto un verbale completo**, **13 commit**, **5 PR
unite**. Le affermazioni sulla build sono aritmetica sul repository rispetto a
`DevMain` **`21d6686`**; l'org non è stata aperta.

### 🟢🔑 Una vendita completa, con il cliente alla tastiera

Il `Feedback Test UAT` inserito dopo il silenzio del 12 ottobre ne è l'immagine
speculare: verbale Gemini completo, tre decisioni `Concordato` e tredici passi
successivi. **L'ha eseguita Fabrizio Paganelli, non ROMI** — ha creato un bundle,
aggiunto i componenti, impostato quantità e sconti di riga perché le righe
quadrassero con il totale concordato, configurato **quattro rate con scadenza
31 ottobre, 30 novembre, 31 dicembre e 31 gennaio**, creato un'Opportunità e un
Preventivo con condizioni di pagamento amministrative, generato il PDF, inviato
per accettazione, **firmato su DocuSign** e ottenuto un Preventivo completato e
un Ordine. Aurel Mrruku ha poi **confermato che l'ordine è arrivato a Mexal con
stato `inviato`**, con gli Asset generati in base alle quantità dell'ordine.

🔑 **È la prima volta che una fonte registra un ordine che arriva a Mexal partendo
da un preventivo.** La catena ordine-Mexal riporta _«mai eseguita in UAT — 0 di 45
ordini con uno stato Mexal»_ dal 14 settembre. ⚠ In quale org sia girata non è
indicato nel verbale, e il verbale Gemini scrive l'ERP come _«Bexal»_.

### 🔴🔑 La regola di popolamento di #96 è stata ribaltata dal cliente che l'aveva concordata

Il 9 ottobre Fabrizio Paganelli aveva accettato, con la conseguenza enunciata
davanti a lui, che la selezione di una categoria merceologica agganci **tutti**
gli articoli della categoria, attivi o no — _«Va bene così.»_ Il 13 ottobre si è
scontrato con il volume che ne deriva (_«l'enorme mole di dati … inclusi quelli
vecchi o inattivi»_) e ha chiesto l'opposto: **la selezione della categoria
aggiunge solo i prodotti attivi, e la selezione di un prodotto aggiunge quel solo
prodotto.** Realizzato lo stesso pomeriggio, `0816bf7`.

🔴 **Il costo arriva prima dell'e2e del 14 ottobre.** Poiché `cod_grp_merc`
determina `IsActive` e lascia circa 30 articoli attivi, **15 delle 23 categorie in
UAT non hanno più alcun prodotto attivo, e un salvataggio per categoria su una di
queste fallisce.** Nessuno ne è responsabile. ⚠ Questo rende anche irrilevante la
collisione `E10` senza averla risolta.

⚠ Entrambe le decisioni sono state prese con il cliente presente e realizzate lo
stesso giorno — cosa che il 9 ottobre era stata segnalata come un punto di forza.
**Quattro giorni è quanto è durata la prima.**

### 🔴🔑 Un secondo flusso in produzione è in errore, e lo è dall'8 ottobre

**#230.** `Invio Richiesta conferma biglietto Flow` chiede a
`Event_Invitation__c` il campo `Recipient_Contact__r` — che è il nome della
relazione, non un campo — quindi la query non è valida e l'elemento **non può
riuscire**. Il campo in sé è in controllo di versione. ⚠ **Lo stesso flusso è
andato in errore l'8 ottobre alla versione 1 e di nuovo il 13 ottobre alla
versione 7**: sei revisioni in cinque giorni hanno rimosso un `Loop` e aggiunto un
secondo `Get`, spostando il guasto visibile a valle **mentre `Get Campaign`, il
primo elemento, non ha trovato nulla in entrambi i casi**. Quella è la causa
radice e nessuno l'ha cercata. ⚠ La mail dell'8 ottobre era stata rilevata e
annotata come nota a margine di **#225**, e **non è stata aperta alcuna riga.**
🟢 Aurel Mrruku ha inoltrato quella nuova a Fabrizio Mastracci ed Elena Spini — la
prima reazione documentata a questo flusso.

### 🟢🔑 L'org di #225 è identificata: è la produzione

Per chiave di istanza. Il sandbox parziale e ogni artefatto UAT registrato il
13 ottobre portano **MA**; le mail di errore di flusso portano **SW**, e così fa
l'id di record pubblicato da Elena Spini nella DM marketing dentro il resoconto di
Aurel Mrruku sul secondo lotto TEST MKT **in Pienissimo Prod**. 🔴 **Un invio
rivolto al cliente finale è quindi in errore in produzione dal 9 ottobre**, a otto
giorni dal go-live. ⚠ Resta un anello debole, e una persona con accesso all'org lo
risolverebbe in un minuto.

### 🔴 DocuSign ha chiuso l'onboarding, e il cliente ha chiesto se servisse

**#231.** La consulente di onboarding di DocuSign ha chiuso il progetto il
13 ottobre per mancata risposta, passando l'account all'Account Team. 🟢 La
comunicazione conferma che **esiste un account DocuSign di produzione** intestato
a PIENISSIMO SRL — le licenze sono state acquistate, il che chiude una domanda
aperta da giugno. 🔑 E il percorso di firma funziona anche senza onboarding, come
mostra la sessione dello stesso giorno. 🔴 Ciò che la chiusura costa è il supporto
del fornitore, nel momento peggiore: plafond buste, template e configurazione di
produzione sono esattamente ciò che un onboarding copre, la stima di ~2.500 buste
di **#194** non ha ancora un documento a supporto, e la domanda del cliente —
_«Vi è necessaria per la configurazione di Docusign?»_ — è senza risposta.

### 🔴 Altri due dalla stessa sessione

**#232** — Fabrizio Paganelli ha completato la firma su DocuSign e **si è accorto
di aver firmato con il nome di Aurel Mrruku**. La busta si è completata e
l'Ordine è arrivato a Mexal su quella firma. ⚠ Se l'identità del firmatario derivi
dal contatto del Preventivo o dall'utente che esegue non è accertato; allo stesso
modo può trattarsi di ordinaria confusione da account di test. Registrato come non
risolto. Lo stesso percorso firma il documento di partecipazione di **#194**.

**#233** — i tutor non devono poter fare preventivi o ordini sui bundle; la
definizione di quale profilo ottenga cosa è stata rinviata _«al gruppo»_. ⚠
**«Tutor» non è un profilo presente in alcun documento di progetto**, quindi la
richiesta non è realizzabile come formulata, e `recall tutor/pack tutor` è nel
perimetro dell'e2e del 14 ottobre.

### 🔴 #212 non si è mosso, quinta notte, e la data di conferma è passata

Byte per byte su `21d6686` dopo tredici commit: `paid = P || E`, nessuna
condizione sulla data, undici righe sotto il `dueDate` che lo stesso metodo
calcola. ⚠ **La sessione gli è passata accanto**: quattro rate, tutte con
scadenza futura, su condizioni della famiglia Ri.Ba., e il ritorno dello
scadenzario non è mai partito. **Il difetto è stato preparato e non innescato.**
L'e2e è la mattina dopo.

### 🔴 #228: l'esecuzione delle 03:00 è avvenuta e la riga è ancora vuota

Il foglio dei passi manuali è stato modificato alle 09:29:13Z, ha acquisito una
**quarta** riga, e la riga che richiede che i job notturni girino come
amministratore Pienissimo **non è stata spuntata** — sei ore e mezza dopo la prima
esecuzione del job che governa. ⚠ Cosa abbia fatto non è accertato. 🔴 `Status
Prod` è ora vuoto su **tutte e quattro** le righe. 🔑 Un caso con nome e cognome
della stessa classe è emerso in un flusso: **#230** gira come `Tech Romi`, un
utente ROMI, in produzione.

### 🟢 Cosa si è chiuso e cosa è stato costruito

🟢 **Entrambi i rilievi «non in `DevMain`» del 12 ottobre sono chiusi** —
`Product2.Evento__c` con la PR #95, `Quote.Codice_Agente_Esterno__c` con la
PR #96. 🟢 **Tre dei tredici passi successivi sono stati realizzati e committati
lo stesso pomeriggio** — `49b49e5` (il listino standard segue `Price_1__c`, che
era la causa radice dei componenti bundle a prezzo zero), `0816bf7` (la logica di
mappatura) e `9e97f46` (i pulsanti delle viste elenco) — e **lo sviluppatore ha
documentato ciascuno in `JOURNAL.md` e nelle note degli oggetti mentre procedeva.**
Per una volta la documentazione ha tenuto il passo della build.

🔑 **Decisioni a verbale:** `Price_1__c` è il prezzo di riferimento per la
fatturazione Mexal e entrambi i campi prezzo Mexal restano sul prodotto · la
descrizione prodotto è la concatenazione di `descrizione estesa` e `descrizione
aggiuntiva`, perché il nome ha un limite di 80 caratteri · prezzi a due decimali.
🔑 **Ed è risolto il timore sulla duplicazione annuale**: gli articoli non si
duplicano ogni anno, ci pensa la finestra di competenza della campagna, e **la
campagna deve esistere prima della mappatura.**

### 🔴 #145 riaperto, con la responsabilità sul lato cliente

Fabrizio Paganelli ha sollevato il problema della fattura per la terza volta,
partendo da una fattura generata dall'ordine che aveva appena creato, e sarà
**lui** a contattare Mirko Merendi sulla mappatura di prezzo di listino, sconto e
netto sull'ordine. 🔑 Questo risponde in parte a un punto portato avanti da giorni:
la call ha un responsabile e una richiesta definita. 🔴 Ancora nessuna data, e
**l'obiezione di Mirko Merendi sugli arrotondamenti non è stata menzionata**.
🔑 Un fatto nuovo la rende più piccola: il prezzo di listino è già in Salesforce
sul prodotto; manca un campo che lo porti sul tracciato ordine.

### Per memoria

🆕 È stata creata dal vivo una coppia di campagne `Pienissimo lab` /
`Pienissimo lab 2026` (1 ottobre 2026 → 30 settembre 2027, tipologia evento live,
data invio biglietto 1 dicembre 2026) e mappata sulla categoria **`E11`** — ⚠ una
chiave di categoria nuova per questi documenti. ⚠ Nel frattempo entrambe le
edizioni TEST MKT in **produzione** hanno ancora una data invio biglietto del
**5 ottobre, già passata**, cosa che Aurel Mrruku ha segnalato lui stesso.
🔴 **`vendita libro` è nella lista di test del 13 ottobre** — una _terza_
affermazione che riporta i libri nel perimetro Salesforce contro lo status del
9 ottobre, che nulla ha formalmente ribaltato. ⚠ Il record ordine non si apriva
per Fabrizio Paganelli; il verbale lo legge sia come problema di browser sia come
problema di accesso. ⚠ Campi `tipo merce` vuoti nella procedura di sistemazione
ordini per Mexal, senza responsabile. **Fathom non ha restituito alcuna riunione
Pienissimo per la sedicesima volta consecutiva**, `#tproj-pienissimo` è stato
silenzioso per il quarto giorno, il canvas è fermo da sette settimane, e
`Flows & Objects.drawio` e `Campi Oggetti…xlsx` non si sono mossi. Il registro
resta alla **v1.6** — vedi **#227** — e il prossimo id libero è **234**.

## 63. Aggiornamento 15/10/2026 — il go-live si sposta al 2 novembre, oltre il giorno in cui muore Zoho, e il cliente aveva già detto che la data non è rispettabile

Fonte: [la sessione Migrazione e Go-Live del 15/10](../notes/meetings/2026-10-15%20Migrazione%20e%20Go-Live.md)
(trascrizione integrale, 01:17:40 — la prima trascrizione conservata da agosto) e
la mail di Elena Spini delle 17:35:47Z. Le affermazioni sulla build sono
aritmetica di repository su `DevMain` **`544cbfd`**, che **non si è mosso in
ventiquattro ore**: due commit, entrambi fuori da `DevMain`, nessuna PR fusa.

### 🔴 La data si è spostata di nuovo, il registro no

**Go/No-Go _«entro e non oltre il 27/10»_, Go-Live _«in data 02/11»_** — inviata
nello stesso thread che portava lo spostamento dal 6 al 21 ottobre, con
`Pienissimo_Project Plan v3.pptx` coerente. Porta con sé un **congelamento del
perimetro**: solo _«affinamenti minori o piccole correzioni puntuali»_, tutto il
resto in Fase 2, 🟢 per la quale ROMI si è impegnata per iscritto a inviare
offerta e piano in un thread separato — il primo impegno di questo tipo da quando
il perimetro di Fase 2 è stato sollevato in agosto. Vedi **#243**.

🔴 **Due ore prima Fabrizio Paganelli ha detto due volte che il 02/11 non è
rispettabile**, e la ragione è la formazione, non lo sviluppo: _«non ce la
facciamo a formare 7-8 persone che ci sono di là nel commerciale … entro il 2 di
novembre»_. Può approvare **solo** ordini e fatturazione — _«te lo dico solo lato
ordini e fatturazione che è un po' limitativo»_ — quindi il Go/No-Go del 27
ottobre sarebbe dato da due persone per un terzo del sistema, mentre Rebecca
Marmo, Marco Montesi e Sabatino Rinaldi non hanno alcuna utenza. **Nulla di
questo è nella mail.** Vedi **#246**.

🔴 **Il registro resta al 21 ottobre**, secondo la regola stabilita dal **#124** e
poi validata dal cliente: `REQUISITI.it.md` è il testo firmabile e non si muove su
una proposta in attesa di riscontro. La mail aveva quattro ore e nessuna risposta.
Questa volta vi è una seconda ragione per attendere: la data è già contestata a
verbale dal cliente.

### 🔴 Zoho scade prima che il sistema vada live

**Zoho CRM scade il 31 ottobre. Il go-live è il 2 novembre.** La sovrapposizione
dual-run era di venticinque giorni con la data firmata, dieci dopo il primo
spostamento, ed è ora di **meno due**. Il registro riporta ancora l'assunzione
come _«~3 settimane»_. La pipeline aperta viene reinserita **a mano da Zoho**
(**#172**), e il carico reale di migrazione gira **il giorno del go-live**.
**Zoho non è nominato né nella sessione né nella mail.**

### 🟢 La migrazione ha un metodo, e una nuova fonte

Le estrazioni dei preventivi Zoho sono il problema dichiarato — _«lì c'è da
mettere mani»_ — quindi gli **ordini storici arrivano ora da Mexal** come foglio
di calcolo. Aurel Mrruku deve la specifica dei campi Ordine + Riga d'ordine
**entro la sera del 16 ottobre**; il cliente mappa e popola; lo stato è
**derivato** facendo girare la riconciliazione notturna sull'id Mexal invece di
essere importato; e si carica **due volte** — UAT ora, produzione il giorno del
go-live. ~51.000 **righe** d'ordine dal 01/01/2023, in calo verso ~10.000 l'anno.
🟢 Account e contatti sono **già importati in UAT** da Mexal e si aggiornano ogni
notte. Vedi **#244**.

🔴 Poggia su un fatto controverso (**#245**): se Mexal conservi un ordine dopo la
fatturazione. Aurel Mrruku, citando Mirko Merendi e un sintomo osservato via API,
dice che viene _«rasato via»_; Fabrizio Paganelli dice che l'archivio persiste e
che solo il front end lo perde. Entrambe possono essere vere — superficie API
contro archivio a database — ma nessuno l'ha detto, e l'estrazione dipende da
questo. **Gli stati delle righe non sono mappati**, e derivare `incassato` per
~10.000 ordini l'anno lo fa passare dal predicato difettoso del **#212** su
volumi.

### Permessi, e tre requisiti in attesa di profili che non esistono

🟢 **Marco Montesi riceve System Admin** come soluzione ponte, con Elena Spini che
lo guida sul flusso lead da lunedì 19 ottobre (**#240**). 🔴 La questione del
profilo è rinviata con una motivazione tecnica solida — i permission set sono
legati a campi e layout che cambiano ancora — ma a diciotto giorni dal go-live
**chiunque usi il sistema è System Admin** (**#186**), e tre requisiti dipendono
ora da profili non definiti: **#247**, **#233** e la formazione stessa.

**Nuovi:** **#247** — `Mexal dati per provvigioni` modificabili **solo** dal
responsabile commerciale, perché il controllo riguarda la titolarità dei clienti
e non i valori delle provvigioni; **#248** — `codice agente`, `categoria
provvigioni` e `zona` sull'Account mantengono i valori del **vecchio** agente
dopo un cambio, trovato a schermo dal cliente (gli ordini non sono coinvolti: la
build legge l'Utente); **#249** — la riassegnazione di un agente arriva su Mexal
**solo al prossimo ordine**, con un'azione di creazione e nessuna di
aggiornamento, contro il caso ordinario della riassegnazione massiva.

### 🔴 Il #227 è peggiorato: al cliente è stato detto che è realizzato

Elena Spini, DM alle 18:33:14 CEST: _«domani mi fai sapere se questa cosa c'è in
UAT please? e se non c'è se la possiamo mettere domani **dato che me la sono
venuta come fatta**»_. Ieri la project manager non conosceva lo stato di
realizzazione di un requisito riscritto nel testo firmabile; stasera lo ha
**venduto come fatto** e ha chiesto di realizzarlo domani — sotto il congelamento
annunciato la stessa sera. **Tre messaggi in due giorni senza risposta**, e in una
sessione di settantasette minuti con entrambi presenti `SAL-20` non è mai stato
menzionato. Il registro resta **v1.6** e lo YAML è stato lasciato intatto una
**quarta** notte — e quella motivazione scade domani.

### Risposti

🟢 **Il #222 ha finalmente una decisione lato cliente** — **Sabatino Rinaldi**, a
nome di Marco Montesi: _«Rispondo io per Marco, questa non è una priorità»_, dopo
aver confermato solo che l'automazione è **possibile**. ⚠ Marco Montesi non aveva
letto la mail e non era in riunione; i testi restano da scrivere al cliente; e la
mail di reminder in perimetro **attende ancora il suo copy**, da due settimane.
🟢 **Il #234 è stato accettato in Fase 2 dal cliente** — _«Va bene, va bene»_ —
⚠ cosa che Elena Spini ha ridimensionato lei stessa pochi secondi dopo: _«Anche
Fabrizio mi dice va bene a tutto quello che gli dico. Anche lui stanco»_.

### Trascinati

🔴 Lo sviluppo dei tre totali del **#207** è ancora **fuori da `DevMain`**, terza
notte; il merge di stanotte è andato nella direzione sbagliata, `DevMain` dentro
`DevMainOpportunityWork`. 🔴 **#161**: Andrea Parmeggiani in silenzio da sette
giorni, ora da sollecitare di persona. 🔴 La finestra di ripristino del **#226** si
è chiusa, e l'obiezione Zoho dietro il workaround scade due giorni prima del
go-live. ⚠ Il problema dei codici agente duplicati è riemerso e si è dissolto
senza decisione (**#169**). ⚠ Fathom è funzionante e non ha restituito alcuna
riunione Pienissimo per la diciottesima volta; `#tproj-pienissimo` è silenzioso da
sei giorni; la canvas è ferma da nove settimane; `Campi Oggetti…xlsx`,
`Flows & Objects.drawio`, il foglio degli step manuali e `Testbook…v2_1.xlsx` non
si sono mossi. Il registro resta alla **v1.6** e il prossimo id libero è **250**.

## 64. Aggiornamento 16/10/2026 — la catena marketing dei biglietti ha girato da capo a fondo in produzione, il cliente ha approvato l'API di check-in, e nuovo perimetro di sviluppo è stato concordato la mattina dopo il congelamento

**Fonte:** il `requirements-check` notturno del 16/10/2026, watermark
15/10/2026T22:00Z. Una sessione cliente di **02:26:15** —
[UAT Flussi MKT Biglietti](../notes/meetings/2026-10-16%20UAT%20Flussi%20MKT%20Biglietti.md),
trascrizione grezza completa — più Gmail, Slack, Drive, Fathom e il repository.
**3 commit, tutti fuori da `DevMain`; 0 PR integrate; `DevMain` immobile da 48
ore** a `73a9d59`. Ogni affermazione sulla build qui sotto è aritmetica di
repository contro quel head; nessun org è stato aperto.

### 🟢 L'integrazione di check-in è sbloccata

**Andrea Parmeggiani ha risposto dopo sette giorni** — 16/10 07:37:42Z: _«Si ho
fatto un test e confermo che potete portare in produzione»_. Aurel Mrruku ha
trovato nei log **due** chiamate riuscite, una da Postman e una
dall'applicazione reale, con la seconda che segnalava correttamente il biglietto
come già validato. L'impegno di Fabrizio Paganelli a sollecitarlo di persona è
ciò che ha sbloccato la cosa.

🔴 **Il passaggio in produzione non è fatto e non ha un responsabile**, il
controllo di validità sulle date della campagna non è realizzato, e la
**rotazione delle credenziali QR è al decimo giorno** — ora con le credenziali
di produzione destinate a seguire lo stesso percorso. Vedi
[#161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md).

### 🟢 Il flusso marketing funziona

Invito → nomina → **PDF con QR**, dimostrato in **produzione con dati
fittizi**, perché Marketing Cloud è testabile solo lì. Due campagne Marketing
Cloud: il journey di invito (fino a 11 invii, con uscita su rinuncia,
compilazione o superamento delle date) e il journey del biglietto assegnato
(riga d'ordine, PDF con QR e liberatoria, mail di download). Sabatino Rinaldi ha
ricevuto l'invito, nominato due partecipanti e ottenuto il biglietto in circa un
minuto.

### 🔴 Il cliente ha riaperto due logiche già chiuse, e su una ha vinto

**Pulsanti di rinuncia** ([#242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)):
in mail vanno **sia** `accetta` **sia** `rifiuta`, **puntando alla stessa pagina
di atterraggio** — cioè esattamente ciò che ROMI ha sconsigliato, tre volte. La
ragione commerciale di Matteo Distaso è a verbale (_«sono pigri … ci troviamo le
sale vuote»_); lo è anche l'obiezione di Aurel Mrruku (_«per sbaglio hai fatto
rinuncia, hai già spaccato tutto»_). Elena Spini ha ceduto: _«alziamo le mani»_.
🟢 La concessione di ritorno è un **pop-up di doppia conferma**, chiesto da
Matteo Distaso stesso, più un pulsante più grande e una verifica su mobile.

🔴 **Il percorso di ripristino è finito in Fase 2 nella stessa sessione**
([#253](../notes/items/OI-253%20Restoring%20a%20ticket%20after%20an%20accidental%20rinuncia%20is%20Fase%202.md)).
Quindi un'azione irreversibile rivolta al cliente, a un clic, entra in Fase 1
mentre l'annullamento no, l'unica protezione è un pop-up non ancora realizzato,
e **nessuno in riunione ha collegato le due decisioni**. ⚠ Una regola esistente
limita inoltre la concessione: inserito il primo nominativo il primo biglietto è
emesso e la rinuncia non è più possibile, quindi un pulsante `rifiuta` atterrerà
a volte su una pagina senza alcun controllo di rinuncia. Elena Spini l'ha detto
a voce; nessuno ha deciso.

### 🔴 Nuovo perimetro di sviluppo, un giorno dopo il congelamento

[#250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md).
Il flusso ha **un solo** intervallo di attesa per tutti gli 11 reminder; Rebecca
Marmo calcola a mano un intervallo diverso prima di ciascuno, sul calendario.
**Concordato: fino a 11 campi di intervallo sull'Edizione, in giorni, con un
campo vuoto che interrompe la sequenza.** È una modifica di schema da 11 campi
più la riscrittura del journey più una questione di permessi irrisolta — **e il
congelamento del 15/10, che limita la Fase 1 ad _«affinamenti minori»_, non è
stato nominato da nessuno.** Elena Spini ha sollevato l'obiezione di processo
senza invocarlo: _«questa cosa dei weight è uscita al 16 di ottobre»_. ⚠ Non
deciso: attende la riunione interna del cliente alle 15:00, il cui esito non è
in alcuna fonte. ⚠ Entrambe le parti ritengono di averlo specificato per
iscritto; nessuna delle due mail è in questo repository.

### 🟢 Gli eventi in streaming escono dal flusso biglietti

[#251](../notes/items/OI-251%20ODB%20Live%20streaming%20must%20not%20generate%20a%20ticket.md):
ODB Live è solo streaming, quindi il suo codice articolo Mexal viene marcato
**senza biglietto** — il design esistente _«genera biglietto sì/no»_ lo copre
già e **Fabrizio Paganelli ha preso in carico la modifica dell'anagrafica**.
🔑 È lui ad aver sollevato l'unica obiezione reale: senza biglietto non c'è QR,
non c'è scansione e **non c'è registrazione delle presenze**, quindi il 2028
sarebbe indistinguibile dal 2027. La risposta è **Zoom**, che dipende
interamente da
[#255](../notes/items/OI-255%20The%20Salesforce%20to%20Zoom%20connector%20is%20unverified.md)
— nessun connettore nominato, livello di abbonamento ignoto, nessun
responsabile, nessuna fase, e un'**affermazione pre-contrattuale attribuita ad
Andrea Galotto** che regge tutto. ⚠ Sabatino Rinaldi ha descritto Zoom che
prende i contatti **dal** CRM, la direzione opposta a quella che serve alla
risposta sulle presenze; nessuno ha distinto le due cose.

[#252](../notes/items/OI-252%20The%20Food%20Marketing%20Festival%20needs%20its%20own%20journey%20template.md):
il Food Marketing Festival è l'unico evento che il flusso standard non copre —
biglietti gratuiti e a pagamento, tre tipologie, funnel avviati in modo reattivo
_«oggi per domani»_. Riceve un template duplicabile **le cui condizioni di
ingresso non devono mai cambiare**. Fase non decisa; il tour è stato escluso
esplicitamente come compatibile.

### 🔴 Il cliente non è riuscito a creare i record da solo

[#254](../notes/items/OI-254%20Creating%20a%20Referente%20and%20an%20Account%20failed%20for%20the%20client.md).
Fabrizio Paganelli, 15:07:59Z: _«Abbiamo provato a creare Referente e Account.
Abbiamo avuto qualche problema»_, con quattro screenshot e il dettaglio rinviato
a una call. **Il primo tentativo documentato del cliente in autonomia, ed è
fallito** — tre giorni prima della settimana di test dei key user e della
sessione del 19/10, senza risposta. Gli screenshot non sono stati
deliberatamente aperti: immagini inline del cliente che possono contenere dati
di clienti.

### 🟡 L'agente di default WooCommerce è stato realizzato, ed è un contenitore, non una risposta

[#214](../notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md).
`4eadae8` (Anita Aga, `DevAnita15`) aggiunge
`Integration_Notification_Config__c.Default_Agent_Username__c`, lo risolve in un
Utente attivo e scrive `Codice_Agente__c` sugli ordini WooCommerce senza
Opportunità, preservando l'ereditarietà da Preventivo/Account quando non è
impostato. 🔴 **Quale codice vada dentro è ancora senza nome** — Marco Montesi,
nove giorni. 🔴 E `WoocommerceOrderService.createAccount` **solleva
un'eccezione** quando non è impostato, mentre la colonna Prod del foglio
`Manual Steps Pienissimo` è vuota su **tutte e cinque** le righe dal 09/10 — per
cui in produzione un ordine WooCommerce per un cliente **nuovo** fallirebbe del
tutto.

### Le date, e cosa implicano

Lo stato di Elena Spini su `#tproj-pienissimo` (16/10 19:20 CEST) ha rotto sei
giorni di silenzio del canale e ha datato per la prima volta la fine del
progetto: test dei key user **19–23/10**, formazione **26–30/10**, Go/No-Go
**entro il 27/10**, go-live **02/11**, con **18 giornate a finire** stimate.

🔑 **Il Go/No-Go cade quindi al secondo giorno di una settimana di formazione di
cinque giorni**
([#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)),
e lo stesso post registra l'obiezione che la mail al cliente non conteneva:
_«Fabrizio P. in call si è preso il ritardo, ma è il primo a dire che forse per
il 2 non ce la fanno»_. ⚠ Non è ancora in nulla che il cliente abbia ricevuto.

🟢 **La Fase 2 si è mossa per la prima volta da agosto**
([#83](../notes/items/OI-83%20No%20phase%202%20estimate.md)) — stima allineata con
Andrea Galotto il 15/10, offerta **per singola attività**, 🔴 ancora da inviare
mentre il congelamento continua a spostare lavoro in una fase senza condizioni
commerciali.

🟢 **La sessione con Marco Montesi è fissata** — _«Test UAT Commerciali»_, lun
19/10 15:00, al solo `marco.m@`
([#240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)).
⚠ Nulla conferma che l'utenza esista, e il _«primo accesso»_ cade il primo
giorno della settimana in cui dovrebbe formare altre persone.

### 🔴 Immobili, e il registro

- **Il go-live è stato letto ma non accettato.** Sabatino Rinaldi, in sessione:
  _«l'ho vista prima di entrare in call»_ — presa visione, da parte di chi non è
  l'obiettore. **Fabrizio Paganelli era nella stessa call e sulla data non ha
  detto nulla**, e il thread di posta è senza risposta. **Il registro non è
  stato spostato, deliberatamente, per la seconda notte**: la versione resta
  1.6, `go_live:` resta `2026-10-21`.
- **`SAL-20`**: la risposta che Elena Spini aveva chiesto per oggi non è
  arrivata. La DM ha portato 14 messaggi il 16/10, tutti su LIFE365. **Quattro
  messaggi in tre giorni, nessuna risposta**
  ([#227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)).
  Lo YAML è stato lasciato intatto per la quinta notte — questa volta perché non
  c'è nulla di nuovo da scrivere, non perché la dipendenza regga ancora.
- **[#212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  invariato all'ottava notte**, e la specifica dei campi attesa da Aurel Mrruku
  ieri sera per #244 non è in alcuna fonte — quindi la prova di migrazione non è
  iniziata e il predicato rotto è ancora quello su cui girerà.
- **[#207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  fuori da `DevMain` alla quarta notte** — 🟢 anche se il cliente ha accettato i
  tre totali in Fase 1 per iscritto, quindi non rischia il rinvio.
- **[#241](../notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)**:
  Sabatino Rinaldi è stato in call per 02:26 e non è stato sollevato. Lo
  spostamento di istanza blocca ora tre righe.

### 🔴 Una contraddizione nel livello di conoscenza, su un branch di sviluppo

`05cdd3b` (Rexhina Hysi, `Devmain_LeadFix`) riscrive **OI-100** e **OI-163** con
le decisioni di Aurel Mrruku sulla conversione dei Lead e quattro id di deploy
in sandbox. **Le due note non concordano su dove siano finite le regole di
duplicazione**: le ultime sezioni di OI-100 dicono che l'`Alert` è stato
riabilitato e che i metadati locali corrispondono all'org, quelle di OI-163
dicono che le regole sono in sola segnalazione — e i **metadati committati sono
`Allow`/`Report` su tutte e tre le regole**, cioè sola segnalazione. OI-163 è
**bloccante**, una conversione Lead bloccata è un percorso di go-live, e **nulla
di tutto questo è nel vault** perché il branch non è integrato. **Questo sweep
non ha deliberatamente modificato quelle due note** — scriverle su `DevMain`
colliderebbe con il testo redatto sul suo branch. Serve una persona che dica
quale stato sia quello voluto.

## 65. Aggiornamento 19/10/2026 — il responsabile commerciale è finalmente entrato, ha trovato dieci difetti, e il cliente ha mandato via ROMI per il resto della settimana di test

**Fonte:** il `requirements-check` notturno del 19/10/2026, watermark
2026-10-16T22:00Z — una finestra di tre giorni che copre il fine settimana. Una
sessione cliente di **01:45:49** —
[Test UAT Commerciali](../notes/meetings/2026-10-19%20Test%20UAT%20Commerciali.md),
trascrizione integrale — più Gmail, Slack, Drive, Fathom e il repository.
🟢 **`DevMain` si è mosso per la prima volta in quattro giorni: 6 commit, 4 PR
mergiate**, `73a9d59` → `926195c`. Ogni affermazione sulla build qui sotto è
aritmetica sul repository contro quel head; nessun org è stato aperto.

### 🟢 Il walkthrough è avvenuto, e la questione accessi è chiusa

**[OI-240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)
ha risposta.** Elena Spini ha creato l'utenza di Marco Montesi prima della call,
e lui era dentro Salesforce entro `00:23:10` dopo che la mail di reset password
non è arrivata due volte e lei l'ha rimandata direttamente. È poi stato portato
per tutto il percorso commerciale in 01:45 — creazione lead, controllo P.IVA via
Anticipay, transizioni di stadio, task, motivazioni di non qualifica, conversione
in Account + Referente + Opportunità, preventivo, prodotti, tranche e
l'automatismo di scadenza del preventivo.

🔴 **Ma ha il profilo System Administrator**, non quello che avrà — _«per questa
prima fase di test hai un'utenza da super admin»_ — e l'ha usato in riunione per
forzare una transizione di stadio che il percorso commerciale rifiuta. **La
questione del profilo provvisorio rinviata il 15/10 è ancora aperta e ora blocca
da quattro direzioni** (OI-233, OI-240, OI-247, OI-250).

🔴 **E l'org è collegato a Mexal di produzione.** Elena Spini, con i campi Mexal
dell'Account modificabili a schermo: _«siamo collegati con l'ambiente di M[ex]al
di produzione, quindi attenzione a tutto ciò che è M[ex]al»_. Quell'avvertimento è
l'unico controllo in essere, è stato dato una volta, a voce, e la persona avvisata
era contemporaneamente su un'altra call. Registrato come
[rischio](../notes/risks/Risk%20-%20client%20key%20users%20test%20with%20admin%20rights%20against%20Mexal%20production.md).
Sabatino Rinaldi ha poi chiesto e ottenuto la promessa dello stesso profilo
amministratore
([OI-262](../notes/items/OI-262%20Sabatino%20Rinaldi%20needs%20a%20Salesforce%20user.md)).

### 🟢 Tre modifiche sulla qualifica dei lead concordate in riunione

- **[OI-257](../notes/items/OI-257%20Standard%20sector%20picklist%20values%20must%20be%20removed.md)**
  — i valori di settore standard di Salesforce vanno rimossi. Unanime; Sabatino
  Rinaldi: _«van tolti senza dubbio. Van tolti tutti»_.
- **[OI-258](../notes/items/OI-258%20Leads%20from%20a%20communication%20agency%20must%20be%20blacklisted%20automatically.md)**
  — i lead con tipologia attività `Agenzia di comunicazione` passano
  automaticamente a non qualificato con motivazione uscita blacklist. Il valore
  resta nei form pubblici di proposito: _«noi quella lì la teniamo come trappola …
  chi lo mette viene bannato»_. 🔑 **La motivazione uscita potrebbe già esistere**
  come `"SW House, Ag. Marketing, Web Agency"` nel registro; nessuno le ha
  confrontate.
- **[OI-259](../notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)**
  — un campo testuale `Motivazione` diventa obbligatorio quando un lead è perso
  come `non interessato`. Nome del campo deciso; **il perimetro no** — Sabatino
  Rinaldi solo su quel valore, Elisa Migliano su tutti.

🔴 **Una di queste porta un conflitto con il testo da firmare.** Marco Montesi ha
chiesto un menù a tendina dei competitor dietro `Sceglie concorrenza`, che è
esattamente ciò che `DM-07` già prevede — `Sceglie concorrenza (lista competitor
da selezionare)` — ed **Elena Spini ha consigliato il testo libero.** ROMI ha
argomentato contro il proprio registro firmabile davanti al cliente e nessuno se
n'è accorto.

### 🔴 Sette difetti, nessuno sviluppatore in riunione

🔑 **Aurel Mrruku era invitato e non ha partecipato**, e questo ha condizionato
tutta la sessione: ogni rilievo è arrivato alla build attraverso gli screenshot di
Elena Spini, e l'unica diagnostica che contava era illeggibile per lei. Quando il
PDF del preventivo è andato in errore l'ha detto chiaramente: _«purtroppo arrivano
tutte le mail ad Aurel, quindi io non non posso neanche vedere cosa è successo»_.

| Rilievo                                                                                 | Riga                                                                                                                                      |
| --------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `Genera PDF` ha restituito _«si è verificato un errore di server interno»_, in diretta  | [OI-260](../notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)                      |
| Le righe preventivo non mostrano sconto, unità di misura, listino, netto né totale riga | [OI-207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)     |
| Codici articolo di test nell'anagrafica; articoli solo-bundle selezionabili             | [OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)                                          |
| I valori `Categoria`/`Sottocategoria` non corrispondono a quelli del cliente            | [OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) |
| Etichette di sistema ancora in inglese                                                  | [OI-263](../notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md)                                            |
| La mail di promemoria scadenza preventivo ha un copy provvisorio                        | [OI-264](../notes/items/OI-264%20The%20quote%20expiry%20reminder%20email%20copy%20is%20a%20placeholder.md)                                |
| La griglia prodotti non si aggiorna dopo l'inserimento di una riga                      | [OI-266](../notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md)                      |

🔴 **E su uno di questi il cliente ha perso la pazienza.** Fabrizio Paganelli,
sulla linea aperta dopo i saluti: _«a me mi fanno incazzare perché vi dico le
cose, no? Però anche quella roba degli sconti, quelle robe lì l'avevamo già
affrontata, l'avevamo già vista, doveva essere a posto»_. **Prima frustrazione del
cliente registrata per aver dovuto risollevare un punto di sviluppo**, e riguarda
la riga che lo stesso cliente ha accettato nel perimetro congelato di Fase 1, per
iscritto, tre giorni prima.

### 🟢 `DevMain` si è mosso, e ha mosso le cose giuste

Quattro PR mergiate tra le 12:34 e le 12:52 CEST:

| PR     | Branch                   | Cosa ha portato                                                                                                                                             |
| ------ | ------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `#101` | `DevAnita14`             | Flexipage Azienda, record page Lead/Opportunità, LWC `quoteCreateTranche`                                                                                   |
| `#102` | `DevMainOpportunityWork` | 🟢 **`Totale_Listino__c` e `Sconto_Totale__c` di OI-207**, `QuoteLineItemTriggerHandler` (+79), `QuotePdf`, il layout Preventivo, la pagina di accettazione |
| `#103` | `DevAnita15`             | 🟡 **`Default_Agent_Username__c` di OI-214** e il fallback lato ordine                                                                                      |
| `#104` | `Devmain_LeadFix`        | 🟢 **Le regole di duplicazione e l'Apex di conversione di OI-163** — gating da settembre, nel branch di integrazione per la prima volta                     |

🟢 **La contraddizione segnalata da questa procedura il 16/10 è ritirata.** OI-100
e OI-163 chiudevano quella notte in stati opposti su un branch non mergiato.
Rexhina Hysi l'ha risolta lei stessa prima del merge: entrambe le note portano ora
una sezione `2026-10-19` che dichiara un nuovo retrieve dei metadati e nomina il
paragrafo che supera, e `origin/DevMain` conferma **`Allow` + `Report` in insert e
update su tutte e tre le regole Lead/Contatto** — solo report, nelle note, nel
sorgente e nel retrieve. **Nessuna decisione umana è necessaria; lo stato è uno.**

🔴 **Ma quattro decisioni sulla conversione sono state prese da una sola persona in
quattro giorni**, ciascuna che supera la precedente, e **nessuna è nel registro né
in uno dei due documenti in prosa.** Il comportamento merge-or-create accettato
dal cliente il 24 settembre è stato invertito, ripristinato e invertito di nuovo
senza informarlo.

### 🟡 La riunione di migrazione è fissata e il tracciato che le serve non esiste

🟢 **Mercoledì 21 ottobre, concordato da entrambe le parti** — Fabrizio Paganelli
l'ha sollevata in riunione, Elena Spini l'ha dimensionata in un'ora, e lui ha
confermato per mail: _«si, lo slot per mercoledì lo fisserei in ogni caso»_.

🔴 **Il tracciato dei campi di
[OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)
è in ritardo di quattro giorni ed è stato ripromesso al cliente per iscritto per
il 20 ottobre.** Elena Spini ha scritto a Fabrizio Paganelli _«domani Aurel ti
manderà il file Excel»_, poi ha ricitato l'impegno originale ad Aurel Mrruku in
DM; la sua risposta: _«ciao, si me lo sono dimenticato»_. 🟢 L'ha portato al gruppo
dev la stessa sera — **la prima volta che questo deliverable è assegnato a più di
una persona**.

⚠ **Ha anche ridotto il perimetro, utilmente**: solo ordini fatturati, come storico
vendite — _«le opportunità, tutte quelle pugnette lì non le possiamo caricare, ma
almeno le vendite»_ — più stretto di quanto il record assumesse.

🔴 **E il predicato su cui girerebbe è ancora errato.**
[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
è identico byte per byte per la **nona** notte — `DevMain` si è mosso, questo file
non era in nulla di tutto ciò. Derivare `incassato` su circa diecimila ordini
storici attraverso un predicato che legge una rata Ri.Ba. non pagata come pagata
metterebbe stati di pagamento errati sullo storico vendite del cliente, su volumi,
due giorni prima della loro revisione di venerdì.

### 🔴 La settimana dei key user procede senza ROMI

Sabatino Rinaldi ha rifiutato una sessione per il resto della settimana: _«non ce
lo diamo il meeting questa settimana perché vogliamo testarla. Venerdì ci riuniamo
tutti e la testiamo da noi e dacci il tempo di usarla»_. Quindi **dal 20 al 23
ottobre si procede internamente al cliente senza alcuna persona ROMI presente**,
la loro revisione è **venerdì 23/10**, e ciò che emerge allora ha il fine settimana
prima che la formazione apra il 26/10
([OI-246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)).

🔑 **Il train-the-trainer ha cambiato mano senza essere assegnato.** Il record
assumeva Marco Montesi; in riunione **Fabrizio Paganelli se ne fa carico da sé** —
_«io voglio che vedano il giro»_, mostrando il flusso di vendita al suo team la
mattina del 20/10. ⚠ E non ha testato la metà difficile: _«dopo la vendita dei
pacchetti, quelli tranche eccetera … ancora non ho neanche testato»_. ⚠ Elisa
Migliano lavora ancora dalla login di lui; il suo accesso non è verificato.

### 🔴 Cosa quattro persone del cliente non hanno detto in 01:45

- ⚠ **La data di go-live.** Né il 2 novembre né il 21 ottobre sono stati menzionati
  da nessuno, compreso chi l'ha contestata
  ([OI-243](../notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md)).
  🔑 **Il registro non è stato spostato per la quarta notte** — ma la data firmata è
  il 21 ottobre, quindi **dal 22 ottobre dichiarerà un go-live che palesemente non
  è avvenuto.**
- ⚠ **Nulla su Zoho dopo il 31 ottobre**, in una sessione che ha passato quindici
  minuti sull'estrazione degli ordini storici da Mexal.
- ⚠ **`SAL-20`** — non menzionato, in una sessione sul flusso commerciale, al sesto
  giorno senza risposta
  ([OI-227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)).
- ⚠ **Il codice agente di OI-214** — Marco Montesi, che lo deve da dodici giorni,
  era in riunione e nessuno gliel'ha chiesto.

### Il registro

**Non modificato. La versione resta 1.6, `go_live:` resta `2026-10-21`, `SAL-20`
resta `to_confirm`.** Sono stati aggiunti solo puntatori di tracciabilità:
`tracked_by` su `DM-07`, `SAL-09` e `BUN-06`, che collegano le tre nuove righe che
li citano.

Due rilievi di stanotte toccano il testo da firmare e **sono entrambi conflitti,
non decisioni** — `SAL-12` contro la richiesta di sconto al tutor, e la lista
competitor di `DM-07` contro il consiglio di testo libero di Elena Spini.
Registrare uno dei due come risolto scriverebbe una sola parte di una discussione
in un documento contrattuale. Sono invece segnalati.

## 66. Aggiornamento 20/10/2026 — il cliente ha mandato il proprio calendario di go-live, e fattura su Zoho dopo la scadenza del contratto

**Fonte:** il `requirements-check` notturno del 20/10/2026, watermark
2026-10-19T22:00Z — un giorno. Una sessione interna ROMI di **00:29:47** —
[Follow-up Interno](../notes/meetings/2026-10-20%20Follow-up%20Interno.md),
trascrizione grezza completa — più Gmail, Slack, Drive, Fathom e il repository.
🟢 **`DevMain` si è spostato a `25629af`, ma solo nel livello di conoscenza**, e
🔑 **l'ha scritto una persona**: Aurel Mrruku ha committato lui stesso OI-244, un
nuovo OI-267 e una voce di `JOURNAL.md` alle 18:29 CEST. **I sette commit di
Anita Aga sono tutti non mergiati; 0 PR mergiate.** Ogni affermazione sul build
qui sotto è aritmetica di repository su quella head e sui branch nominati;
nessuna org è stata aperta.

### 🔴 Il cliente ha proposto il 16 novembre, con la fatturazione su Zoho fino al 13

**[OI-268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md)
è la terza data di questo progetto e la prima proposta dal cliente.** Sabatino
Rinaldi a Elena Spini alle 11:31 CEST, inoltrata ad Aurel Mrruku con una sola
parola — _«FYI»_:

- migrazione nel **weekend 13-14-15 novembre** — _«siete disponibili anche nel
  week end?»_;
- rilascio della produzione il **16 novembre**, con chiusura delle attività di
  progetto ROMI;
- formazione interna e gestione degli eventi Pienissimo Live e LAB _«fino al 13
  novembre»_, e in quel periodo _«**la fatturazione resta su Zoho e Mexal**»_.

🔴 **Zoho scade il 31 ottobre.** La sovrapposizione passa da −2 giorni a **−16**,
tredici dei quali con la fatturazione esplicitamente assegnata a Zoho —
[il rischio](../notes/risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md).
🔑 **È la prima volta che Zoho compare in un piano di go-live da una delle due
parti**, e ce l'ha scritto il cliente. **La scadenza non è nominata né nella loro
mail né in alcun punto dei 29 minuti di call interna ROMI dedicata a quella
mail.** La forma del rischio è cambiata, non solo la dimensione: il cliente ha ora
**pianificato attività dentro il buco**, il che significa o che hanno un contratto
che ROMI non conosce, o che il loro calendario fattura su un sistema scaduto per
due settimane. **Nessuna fonte distingue le due letture**, quattro run dopo che la
domanda è stata posta la prima volta.

⚠ Due incoerenze interne al testo del cliente: la motivazione sostiene di arrivare
al **1° dicembre** con persone formate mentre propone l'avvio operativo il **16
novembre**, e **il Pienissimo Live è dal 24 al 26 novembre** — dopo la data che
propongono, dentro il periodo che la motivazione dice di proteggere.

### 🔴 La risposta ROMI è stata concordata internamente e non inviata

- **Controproposta: rilascio il 9 novembre.** Elena Spini: _«io gli vorrei dire di
  fare la settimana prima … che facciamo il 9 rilascio, il 16 se vogliono possono
  avere la produzione pronta, ma noi il rilascio lo facciamo prima»_. Aurel
  Mrruku: _«siamo costretti a farlo prima … perché si deve fare anche la
  migrazione dei dati»_, più connected app e integrazione WooCommerce.
- 🟢 **Il rilascio non è il vincolo**: _«il rilascio in produzione si può fare
  molto prima. Basta che loro ci diano la conferma che le cose stanno bene, io lo
  faccio anche domani»_.
- 🔴 **Tutti e tre hanno rifiutato il weekend in nove minuti** — _«io non ci sono
  nei weekend»_ · _«per 2 dati del cavolo mo il weekend?»_ · _«io non voglio
  esserci»_ — su consiglio di un collega che la trascrizione rende come
  **Giampaolo**: accettare il rinvio come richiesta loro, rifiutare il weekend.
- 🔴 **La project manager ha rifiutato il giorno di go-live proposto**: _«io non ci
  sono il 16»_, non disponibile dal 16 al 18 novembre.

⚠ Aveva detto _«entro sera manderò una risposta»_ e poi alle 19:33:53 ha chiesto
prima un riscontro al team — _«vorrei mandare una risposta asap domani mattina»_ —
quindi **la proposta del cliente è senza risposta.** 🔑 La sua reazione al metodo è
a verbale: _«non mi è mai capitato MAI che fosse il cliente a mandarmi il
calendario delle azioni e delle cose da fare per il golive»_.

### 🟢 Sei punti di sviluppo chiusi in ventinove minuti

La mezz'ora più produttiva del periodo recente, senza nessuno del cliente:

- 🟢 **Il [#207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  ha finalmente un disegno** — lo sconto di riga si costruisce _«come abbiamo
  fatto per la parte bundle e performance plus. Stessa logica»_, con il prezzo
  unitario che porta il prezzo scontato. 🔴 **Ma `SAL-12` recita ancora _«nessuno
  sconto discrezionale»_, `status: agreed`, e nessuno l'ha citato — terza sessione
  consecutiva.** Unità di misura e prezzo netto restano non affrontati, e oggi per
  lo sconto non è stato costruito nulla.
- 🟢 **Il [#263](../notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md)
  deciso e costruito in 62 minuti** — `Mark Current Stage` diventa un `Cambia
stato` custom su entrambi i percorsi, lead e opportunità (`750978a`).
- 🟢 **Il [#266](../notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md)
  non era una regressione** — il refresh automatico ha sempre coperto solo la
  generazione del PDF, e l'aspettativa era della PM: _«l'ho pensato io»_. Risolto
  in `bac9f6f` con un nuovo Lightning message channel **e una suite jest da 143
  righe**.
- 🟢 **Il [#242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)
  confermato per iscritto**, e 🔑 **il cliente si è preso la riconciliazione
  post-evento.**
- 🟡 **Il perimetro del [#259](../notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)
  è fissato a quattro valori**, e Aurel Mrruku l'ha qualificato come change
  request — _«digli che è una CR»_.
- 🔴 **Il [#250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md)
  è passato da 11 campi intervallo a 15.**

### 🔴 Due pezzi di scope sono cresciuti e nessuno è stato qualificato come change request

Il **#250** è salito a **15 campi** con template ora _«completamente
personalizzabili»_, e la sua domanda irrisolta sui permessi è risolta da **una
modifica manuale in produzione poi sovrascritta** — lo stesso pattern che due
rischi già descrivono. Il nuovo
**[#269](../notes/items/OI-269%20Event%20communications%20must%20be%20differentiated%20by%20ticket%20type.md)**
chiede comunicazioni per tipo di biglietto, _«sappiamo che è previsto più avanti,
ma per noi è un requisito»_ — 🔴 **e l'Asset non porta il tipo di biglietto**:
l'articolo ha una picklist `tipo biglietto` restricted che la generazione del
biglietto non copia, _«che nessuno l'ha detto»_. 🔑 **Nessuno dei due in ROMI è
riuscito a stabilire cosa contenga il requisito**: _«cioè che requisito è?»_
Entrambi arrivati cinque giorni dopo il congelamento della Fase 1, e **nessuno dei
due è stato stimato o portato al cliente come CR.** Il #259 **è** stato
qualificato così internamente e il cliente non è stato informato.

### 🟡 Il perimetro del #259 è quattro valori e la build ne copre uno

La decisione è dettaglio obbligatorio su **quattro** valori, bloccante il
salvataggio. ⚠ **Quali quattro non viene mai detto** —
`Lead.Dettaglio_Motivazione_Uscita__c` ne porta dieci, quindi quattro è un
sottoinsieme scelto da qualcuno, e la lettura più probabile sono i quattro
discussi il 19/10. **Segnato come incerto.** 🔴 `baa8597`, committato quattro ore e
mezza _prima_ della decisione, vincola il campo a `Perso` + `Non interessato` da
solo, con l'obbligatorietà nella LWC e non nel metadato — quindi vincola il
percorso custom e non una scrittura via API. 🔑 **E se `Sceglie concorrenza` è uno
dei quattro, qui si costruisce testo libero sopra la tendina firmabile del
`DM-07`.**

### 🟢 Il tracciato di migrazione è stato inviato, e ancora non si può caricare nulla

**Il tracciato campi del [#244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)
è partito alle 16:28:41Z** — `Tracciato migrazione ordini Mexal -
Salesforce.xlsx`, 164,6 KB — nel giorno ripromesso, quattro giorni dopo l'impegno
originale. 🔴 **Ma il
[#267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
è bloccante e invariato** — un ordine inserito viene accodato a Mexal da qualunque
org e le sue righe generano biglietti — e 🔴 **il
[#212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
è invariato per la decima notte.** 🔑 **E il cliente ha ora messo per iscritto il
piano dello stato derivato**: _«Lo storico ORDINI viene caricato tramite il
tracciato concordato con Aurel. Poi in base al numero ordine saranno aggiornati
anche i dati di Fatturazione e Scadenzario»_. **Entrambe le parti sono ora a
verbale nel derivare lo scadenzario attraverso un predicato che i record dicono
sbagliato — con la prova generale domani alle 10:00**, che Elena Spini avverte
essere più ampia della migrazione: _«ci vuole parlare di diversi open point che ha
e problemi»_.

### 🟢 Le mail d'errore delle 10:20Z sono traffico di test, non un guasto

Due mail automatiche sono arrivate dal partial sandbox — `Errore controllo
Anticipay`, `404`, `TEST - Azienda non trovata`, ed `Errore creazione cliente
Mexal`, `400` — sullo stesso Account. 🟢 **La call interna accerta che sono i test
di Aurel Mrruku**: _«stiamo facendo dei test … perché sto ricevendo 404. Testa
azienda non trovata»_ — e 🟢 **il percorso di notifica è confermato funzionante**,
cosa che la PM non sapeva: _«non sapevo se effettivamente funzionava»_. 🔑 **Va
registrato perché chi facesse uno sweep di Gmail fermandosi agli oggetti
registrerebbe un guasto Anticipay e Mexal vivo il giorno prima di una prova
generale di migrazione.** ⚠ Lui rifiuta il lavoro sul layout delle mail d'errore
senza mockup.

### 🔴 Altre quattro richieste del cliente, una delle quali bloccante

- **[#270](../notes/items/OI-270%20The%20client%20wants%20a%20test%20company%20created%20in%20production.md)**
  — un'azienda di test **in produzione** con le loro email, perché Automation è
  testabile solo lì (🟢 ed è vero, ed è così che la catena del 16/10 è stata
  provata). L'aggiunta non dichiarata di ROMI è che serve **ordini finti
  incassati** a monte. ⚠ **Nessuno ha chiesto se un ordine di test creato in
  produzione arriverebbe al Mexal vivo** — esattamente ciò che il #267 documenta
  per qualunque ordine inserito.
- **[#271](../notes/items/OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md)**
  — 🔴 **WhatsApp non si collega**: il numero è su una _«utenza metà bloccata»_,
  quindi non può essere registrato né collegato. 🔑 **Segnalato la stessa mattina
  in cui la mail del cliente si è presa in carico la configurazione dei messaggi
  WhatsApp**, e ⚠ **nessuna riga di requisito copre WhatsApp.**
- **[#272](../notes/items/OI-272%20A%20standard%20contract%20expiry%20alert%20rule%20is%20requested.md)**
  — avvisi di scadenza contratto 15-30 giorni prima, al tutor e al commerciale.
  🟢 **Arriva con un via libera pulito del cliente su Performance Plus**:
  attivazione, contratto e rinnovo _«sono andati bene»_.
- **[#273](../notes/items/OI-273%20How%20the%20event%20date%20fields%20must%20be%20filled%20for%20multi-day%20events%20is%20unanswered.md)**
  — i campi data per eventi di più giorni. 🟡 ROMI ha la risposta (`data evento` è
  la data di inizio, ed esiste in quella forma perché il cliente ha chiesto
  l'etichetta) **e non l'ha inviata.**

### 🟡 Il cliente ha richiamato ROMI per venerdì

**[#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)**:
trenta ore dopo aver mandato via ROMI, il §8 chiede supporto alla prima sessione
di formazione del **23 ottobre**, lo stesso giorno della loro revisione interna —
e 🟢 **si sono impegnati a inviare a ROMI un riepilogo scritto degli esiti, la
prima volta che il cliente promette di riportare i risultati dei test.** ⚠ Senza
risposta, e senza ora indicata. 🔴 **La finestra di formazione si è spostata con la
data**: _«fino al 13 novembre: formazione interna»_, tre settimane e mezza contro i
dieci giorni di quella riga — 🟢 **il cliente che agisce esattamente sul vincolo che
essa registra.**

### 🔑 Esiste una bozza di Fase 2, non condivisa, ancora datata 21 ottobre

Elena Spini ha mostrato una _«super mega bozza»_ scritta da un **Claudio** — temi
già condivisi, punti emersi, go-live, **quattro rilasci con stime a giornate** — e
la sua valutazione: _«praticamente gli costerà come lo stesso progetto che non
vorranno mai»_. 🔴 **Porta ancora il 21 ottobre come go-live**, due spostamenti
fuori data, e **non è in Drive e non è condivisa.** ⚠ I due punti di Aurel Mrruku
rimasti senza risposta: **45 giorni sono pochissimi** per un team di quattro o
cinque persone marketing incluso, e **una fase di manutenzione di quanto già
sviluppato è fuori perimetro.**

🔴 **Ha anche messo a verbale il fallimento sul marketing**, in prima persona:
_«L'abbiamo gestito malissimo la parte di marketing … abbiamo fatto lo stesso
errore sull'API. È iniziato con Andrea … abbiamo buttato via del tempo
prezioso»_. ⚠ Una revisione interna dei flussi con Elena Spini, Anita Aga e
Rexhina Hysi è stata **proposta e non calendarizzata.**

### Il registro

**Non emendato nella sostanza. La versione resta 1.6, `go_live:` resta
`2026-10-21`.** Gli unici interventi sono puntatori di tracciabilità: `tracked_by`
su `CTX-02` e `DM-19`.

🔴 **Il go-live non è stato spostato, e il ragionamento è cambiato.** La regola
dell'OI-124 — il testo firmabile non segue una proposta in attesa di risposta —
**regge stasera con chi propone invertito**: il 16 novembre è la proposta del
cliente, ROMI non l'ha accettata, e internamente rifiuta due dei suoi tre elementi
portanti. **Ci sono tre date sul tavolo e nessuna è concordata**, e l'unica dentro
il contratto Zoho è il 21 ottobre del registro, che è domani.

🔑 **Il trigger del 22 ottobre ha ora prova scritta lato cliente** — la loro mail
pianifica formazione interna _«fino al 13 novembre»_, che è prova documentale che
non vanno in produzione il 21. **Dal 22 ottobre il registro dichiara un go-live che
dimostrabilmente non è avvenuto.** Questo run non l'ha spostato perché la decisione
è di una persona e la data sostitutiva è contesa; sono nove punti più l'assunzione
del doppio binario, in entrambe le lingue, in una sola sessione. 🔴 **E il Go/No-Go
del 27 ottobre è decaduto senza che nessuna delle due parti lo citasse.**

⚠ Un rilievo tocca il testo firmabile ed è un conflitto, non una decisione:
**`SAL-12` contro il disegno dello sconto concordato il 20/10.** La lista
competitor del `DM-07` è invariata e più acuta. Entrambi riportati per una
decisione umana.

---

## 67. Aggiornamento 21/10/2026 — il go-live è stato concordato al 16 novembre, la migrazione è stata disegnata end to end, e nella stessa stanza è emerso il blocco che nessuno aveva sollevato

**Fonti:** due sessioni cliente, entrambe analizzate dalle trascrizioni integrali —
[Check Dati Migrazione e OP](../notes/meetings/2026-10-21%20Check%20Dati%20Migrazione%20e%20OP.md)
(10:01 CEST, **02:46:16**, la sessione più lunga a verbale su questo progetto) e
[Tema Migrazione](../notes/meetings/2026-10-21%20Tema%20Migrazione.md)
(14:31 CEST, **01:57:34**). **4 ore e 43 minuti di call col cliente in un giorno.**
Trascrizioni conservate in
[meetings/2026-10-21-check-dati-migrazione-e-op-transcript.it.md](../meetings/2026-10-21-check-dati-migrazione-e-op-transcript.it.md)
e
[meetings/2026-10-21-tema-migrazione-transcript.it.md](../meetings/2026-10-21-tema-migrazione-transcript.it.md).
In più Gmail (il thread Kreosoft `Mandato RID`, la prima bozza di migrazione del
cliente, il thread `Opportunity`), Slack e il repository a `origin/DevMain`
`228be1d`. Nessuna org è stata aperta.

### 🟢🔑 La data

**Il go-live concordato è il 16 novembre 2026.** Entrambe le parti lo hanno
confermato nella sessione del mattino e i due elementi che ROMI rifiutava
internamente sono stati risolti a favore di ROMI.

| Quando                    | Cosa                                                                                  |
| ------------------------- | ------------------------------------------------------------------------------------- |
| ~**9 novembre**           | Rilascio tecnico in produzione, più i passaggi di configurazione manuale              |
| 9-12 novembre             | 🟢 Il cliente continua a fatturare su Zoho; il primo import storico gira in parallelo |
| gio **12 novembre**       | Ultimo giorno di fatturazione su Zoho                                                 |
| ven **13 novembre** 09:00 | Il cliente consegna la seconda estrazione; gira il secondo import                     |
| lun **16 novembre** 09:00 | 🔴 Fatturazione attiva su Salesforce, tutti e quattro i referenti operativi           |

🟢 **La migrazione nel weekend è caduta** — _«cerchiamo di non lasciare mai le
immigrazioni e i deploy in weekend»_ — e nessuno l'ha difesa.
🟢 **Il fermo operativo che il cliente rifiutava è caduto**, ed è ciò che ha
sbloccato la data: _«Dividiamo le tematiche … e così siamo tranquilli e non ci
fermiamo manco un giorno, manco un secondo»_. Fabrizio Paganelli: _«Se è così va
bene. Per me va bene»_.
⚠ **Non c'è un giorno di riserva.** Aurel Mrruku aveva chiesto venerdì 13 **e**
lunedì 16 come giorni di fermo e non li ha ottenuti; il 16 è insieme go-live e
giorno di fatturazione vivo.
⚠ **La risposta scritta di ROMI esiste e non è nella casella scansionata** —
inviata da `e.spini@romicompany.com` — quindi l'accettazione a verbale qui è
verbale.

### 🔴 Il blocco

**[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md):
circa mille biglietti pagati e non usati non hanno un percorso verso Salesforce.**
Un import massivo non crea né l'Asset, né il suo stato, né il link di marketing,
perché tutti e tre nascono dall'automatismo di accettazione preventivo; e il
legame con l'edizione deriva dalla data di creazione dell'ordine, che in un
caricamento massivo è la data del caricamento.

🔑 **Non è mai stato in perimetro e lo hanno detto entrambe le parti** — Aurel
Mrruku: _«portare i biglietti da Zo[ho] in Sales Force? Mai»_; Elena Spini: _«c'è
tanto di documento, di email, di qualsiasi cosa in cui si è parlato di migrazione
solo di queste cose»_; il cliente non ha contestato.
🔴 **Sabatino Rinaldi è stato chiamato in call e ne ha attribuito la
responsabilità a ROMI** — l'escalation cliente più netta a verbale: _«non è
possibile arriva a sto punto dove non ci siam posti prima sto problema … mi
aspetto da parte vostra dovete portarci una soluzione»_. ⚠ **Nessuna decisione su
di chi sia l'omissione, e nessuno l'ha chiamata change request.**
🔑 Ha anche proposto `Pienissimo 360`, una piattaforma del cliente che **non
compare in nessun record di progetto**, come via d'ingresso via API.

### 🟢 Il disegno di migrazione, che stamattina non esisteva

La sessione del pomeriggio ha prodotto il primo disegno end to end di questo
progetto:

- **Chiave di import** — `sigla` + `serie` + `numero documento` + **`data
ordine`**
  ([OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md)).
  Mexal riparte con la numerazione ogni anno, quindi la tripla si ripete;
  Kreosoft ha confermato che la data ordine è presente lato fattura dell'API, in
  call, in 9 minuti.
- **Invio a Mexal bloccato durante l'import**, con la chiave Mexal salvata per
  l'aggancio successivo delle fatture — 🟢 **è il bypass che
  [OI-267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
  attendeva.**
- **Edizioni agganciate sulla data fattura**, non sulla data ordine, solo per
  l'import.
- **Edizioni fittizie «Pippo»/«Import»** portano lo storico, e i loro biglietti
  vengono cancellati in massa
  ([OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md)).
  ⚠ Due nomi candidati, nessuna convenzione fissata — e il nome è la chiave su
  cui si fa la cancellazione.
- **Automatismo contratti Performance Plus bypassato**
  ([OI-280](../notes/items/OI-280%20Performance%20Plus%20contract%20generation%20must%20be%20bypassed%20for%20migrated%20orders.md)).
- **Campi di testata e riga ridotti al minimo**, solo prezzo netto, nessuno
  stato di pagamento — lo fornisce lo scadenzario
  ([OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)).

🟢 **Pienissimo Live 2026 esce del tutto da Salesforce** — l'edizione non verrà
creata e l'evento del 23-26 novembre gira su Zoho. ⚠ Se i suoi biglietti siano
già stati inviati è stato risposto **in due modi opposti dentro la stessa call**.

🔴 **Nulla di tutto questo è sviluppato.** Aurel Mrruku stima 2-4 giorni solo in
UAT, contro un primo import verso il 9 novembre.

### 🔴 Su cosa si appoggia il disegno

**[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
è invariato da undici notti, e ora la migrazione ci passa attraverso.** Lo stato
di pagamento è stato deliberatamente tolto dall'estrazione del cliente perché
lo fornisce lo scadenzario — _«lo stato io ce l'ho nello scadenziario»_ — quindi
Salesforce dedurrà lo stato incassi di **~15.000-30.000 righe articolo storiche**
attraverso il predicato che questo record segnala come errato. ⚠ **La convenzione
`P` è stata ribadita invariata, al cliente, senza che nessuno la
contraddicesse.** E lo stato dell'Asset — se a un cliente viene consegnato un
biglietto — deriva dalla stessa catena.

### 🟢 Cosa è stato definito e sviluppato

- **[OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)**
  — i quattro valori `natura` sono a verbale nelle parole del cliente: su una
  vendita standard solo `BO` e `NO`, `BB` e `NB` solo bundle. 🔑 Aurel Mrruku lo
  aveva al contrario in call ed è stato corretto, il che **conferma in modo
  indipendente che il filtro `Solo_Bundle__c` già deployato è la regola giusta.**
  Mergiato su `DevMain` nella **PR #107**.
- **[OI-207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)**
  — insieme completo di colonne enunciato alla lettera, bundle inclusi, e
  **modificabilità definita**: dentro un bundle nulla è modificabile, su una
  vendita standard quantità/sconto/netto lo sono, **il listino è bloccato**.
  `4a5a4a0` ha rilasciato lo sconto con **370 righe di jest LWC**.
- **[OI-260](../notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)
  è risolto** — erano permessi mancanti a livello campo, non il redeploy di
  `QuotePdfController` sospettato dal record del 19/10, né i prodotti sporchi
  sospettati dal
  [OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md).
  ⚠ Nessuno l'ha detto al cliente, ed è per questo che l'ha risollevato.
- 🟢 **Le mail Anticipay 404 sono comportamento atteso in UAT, non un difetto** —
  la chiamata è reindirizzata sul database del cliente per non consumare crediti,
  quindi qualunque partita IVA non già presente restituisce 404. Sono arrivate
  quattro mail così in due giorni e **chi leggesse solo gli oggetti registrerebbe
  un guasto vivo dell'integrazione.**

### Nuovo perimetro

[OI-277](../notes/items/OI-277%20A%20read-only%20Mandato%20RID%20field%20is%20required%20on%20the%20account.md)
(`Mandato RID` in sola lettura, nomi dei campi Mexal forniti da Kreosoft) ·
[OI-278](../notes/items/OI-278%20The%20account%20layout%20omits%20the%20legal%20representative%20data.md)
(la sezione legale rappresentante — i campi esistono, non sono a schermo, e il
cliente l'ha sospesa in attesa del proprio avvocato) ·
[OI-279](../notes/items/OI-279%20The%20tutor%20account%20creation%20screen%20must%20be%20simplified.md)
(nove modifiche di layout) ·
[OI-281](../notes/items/OI-281%20Tutors%20must%20use%20Aggiorna%20Anticipay%20when%20creating%20an%20account.md)
(un tutor può inviare un contratto con una ragione sociale inventata — 🔴 **tre
controlli tecnici valutati, tutti e tre scartati, controllo affidato alla sola
formazione**) ·
[OI-282](../notes/items/OI-282%20The%20client%20is%20owed%20a%20technical%20integration%20document.md)
(un documento tecnico, promesso senza data né perimetro).

⚠ **La riga #267 mancava del tutto in entrambi i tracker** — la nota è stata
scritta da un commit umano fuori dal run notturno il 20/10 e non è mai stata
aggiunta una riga, mentre le righe #268-#273 la citano. Inserita in questo run.

### Il registro

🟢 **`go_live` spostato dal 2026-10-21 al 2026-11-16**, in
`requirements/pienissimo-requirements.yaml` (testata e `CTX-02`) e in **entrambi**
i documenti in prosa — definizione di priorità, riga `CTX-02`, tabella delle
milestone e regola di change control. La tabella milestone riporta ora il
calendario concordato completo, mantenendo visibile la riga superata del 21
ottobre.

**Perché si è mosso stanotte dopo che otto run precedenti lo avevano tenuto
fermo:** la regola OI-124 è che il testo firmabile non segue una _proposta in
attesa di risposta_. Quella condizione ora è soddisfatta — il cliente ha proposto
il 16 novembre per iscritto il 20 ottobre e ROMI lo ha accettato in una sessione
cliente registrata il 21 ottobre, con il piano di consegna costruito intorno.
🔑 **Il testo italiano va riletto da una persona**, perché `REQUISITI.it.md` è il
documento presentato per la firma, e la risposta scritta di ROMI non è in
evidenza in questa casella.

🔴 **`SAL-12` è invariato e non citato per la quarta sessione** — _«no
discretionary discounts»_, `status: agreed`, contro uno sconto riga modificabile
dal tutor già rilasciato, e **nessuna delle due parti lo ha nominato in nessuna
delle due call del 21/10.** La lista concorrenti del `DM-07` è invariata. Entrambi
richiedono ancora la decisione di una persona.
🔴 **Il Go/No-Go del 27 ottobre è decaduto e nessuna delle due sessioni del 21/10
ha nominato un Go/No-Go.**

---

## 68. Aggiornamento 22/10/2026 — la migrazione è passata dal disegno ai dati, e la chiave di import si è rivelata non unica da sola

`requirements-check` notturno, watermark **2026-10-21T22:00Z**. **Una nuova call
col cliente**: [Check Excel Migrazione](../notes/meetings/2026-10-22%20Check%20Excel%20Migrazione.md),
15:00 CEST, **00:40:19**, Fabrizio Paganelli da solo per Pienissimo con Elena
Spini e Aurel Mrruku. Analizzata dalla trascrizione grezza completa, conservata
in `meetings/2026-10-22-check-excel-migrazione-transcript.it.md`. Ha percorso
riga per riga il foglio di migrazione compilato — la prima volta che il progetto
ha **dati** di migrazione e non solo un disegno.

### 🟢 Le regole di esclusione, concordate

La domanda di perimetro aperta dal 15/10 ha risposta: **l'estrazione parte dal
1° gennaio 2024** — ~30.000 righe d'ordine dal 2024, ~9.000 dal 2025.

| Regola                                                                     | Stato         |
| -------------------------------------------------------------------------- | ------------- |
| Le righe con i campi chiave d'ordine vuoti sono **escluse**                | ✅ concordato |
| Tutte le fatture e gli scadenzari entrano **comunque**, con o senza ordine | ✅ concordato |
| Data tranche = **data fattura**                                            | ✅ concordato |
| Condizione di pagamento **forzata a `12`** su tutto lo storico             | ✅ concordato |
| Codice agente mancante → **codice esistente `610`**, mai inventato         | ✅ concordato |
| **Note di credito escluse** e rinviate, conservate in un file a parte      | ✅ concordato |
| **~1.000 righe `SW`** di vendita piattaforma eliminate                     | ✅ concordato |
| Prima le testate, **poi** le righe                                         | ✅ concordato |

⚠ **I costi non sono stati quantificati.** Nel 2024 le note di credito sono
_«parecchie»_ per ammissione del cliente, quindi lo storico migrato sovrastima
il venduto netto di quell'anno; `12` e `610` sono valori inventati su ogni riga
che ne era priva, e la reportistica provvigionale sullo storico attribuirà quelle
vendite alla segreteria. Vedi
[OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).

### 🔴 La chiave di import non è unica da sola

Fabrizio Paganelli ha mostrato a schermo che `sigla` + `serie` + `numero` +
`data ordine` **si ripete su clienti diversi**, perché le fatture emesse senza
ordine preliminare lasciano vuoti tutti e quattro i campi. Due rimedi sono stati
respinti — aggiungere il codice cliente (la struttura a livello di riga non lo
regge) e inventare i numeri mancanti (la chiave deve coincidere con quanto Mexal
invierà poi) — e si risolve **escludendo le righe**.

🔑 **Quindi l'unicità della chiave è ora una proprietà del foglio del cliente,
non del disegno.** Nulla in Salesforce la impone o la rileva, e una futura
estrazione prodotta senza quel filtro — da un'altra persona, o per il secondo
import del 13 novembre — riapre il problema in silenzio. Vedi
[OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md).

### 🔴 Due righe nuove

- **[OI-283](../notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md)
  — gli sconti non si possono modificare su un ordine esistente.**
  `Gestisci Prodotti` implementa aggiunta e cancellazione; la modifica non è mai
  stata costruita. Confermato in riunione. ⚠ Il cliente **ha rifiutato di dire
  quale sia il comportamento corretto**, quindi il requisito resta non espresso,
  e il percorso del preventivo non è stato provato.
- **[OI-284](../notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md)
  — la mappatura listino / sconto / netto sugli ordini Mexal non è definita**, e
  blocca il go-live. Salesforce ha i campi; i campi Mexal non sono stati
  indicati. 🔴 Le due parti **non concordano, apertamente**: Aurel Mrruku vuole
  netto + listino con lo sconto derivato, per gli arrotondamenti dell'ERP;
  Fabrizio Paganelli vuole le percentuali. 🟢 È stata chiesta una call per
  **lunedì 26 ottobre**, accettata, ⚠ **senza orario fissato**.

### 🟢 Il file delle picklist è arrivato, e ROMI non riesce a usarlo

Dopo tredici sweep, Elisa Migliano ha inviato
`Mappatura_Categorie_Sottocategorie_Origine Lead_Tipologiattività.xlsx` alle
07:42:18Z — rinviato, non corretto. 🔴 La lettura di Elena Spini, in DM la stessa
mattina: _«quel file fa cagare quindi capire che vogliono»_, con la domanda al
cliente assegnata ad Aurel Mrruku e ⚠ senza seguito. 🔑 **Il problema è
cambiato**: non quale lista sia corrente, ma che il file di origine del cliente
non lo dica. Vedi
[OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md).

### 🟡 Un meccanismo edizione concorrente, e una precondizione

Aurel Mrruku ha proposto un flag `old` sull'edizione reale al posto delle
edizioni fittizie concordate il 21/10. Il cliente non ha raccolto e **nessuno dei
due è stato ritirato**. È stata dichiarata due volte e accettata una nuova
precondizione: **tutti i prodotti devono essere attivi prima del caricamento**,
con ⚠ nessuno che dica chi la riporta indietro — quarta condizione solo-migrazione
senza un titolare per la rimozione. Vedi
[OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md).

### 🔴 Cosa non si è mosso

- **[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  è invariato per la dodicesima notte** — e la call ha ripercorso per intero la
  catena degli incassi che vi passa attraverso, col cliente che la ricostruisce
  ad alta voce e la condivide. ~30.000 righe storiche acquisiranno così il loro
  stato.
- **[OI-267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
  non è costruito** — `AUTOMATIC_MEXAL_CREATION_ENABLED` è ancora `true`.
- ⚠ **[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md),
  scalato a ROMI dal project lead del cliente il giorno prima, non è stato
  nominato una sola volta.**
- ⚠ **Zoho non è stato nominato**, sesta tornata consecutiva.

🔴 **`SAL-12` non è citato per la quinta sessione** — _«nessuno sconto
discrezionale»_, `status: agreed`, ora contro due righe (OI-283, OI-284)
costruite sull'assunto opposto e una call col cliente fissata per definire come
gli sconti arrivano all'ERP. **Questa tornata non ha modificato alcun
requisito.** La lista concorrenti del `DM-07` è invariata. Entrambi richiedono
una decisione umana.

## 69. Aggiornamento 23/10/2026 — il calendario di go-live è concordato per iscritto da entrambe le parti, i dati della migrazione sono arrivati e non sono stati aperti, e ROMI ha posto per la prima volta la questione del perimetro al cliente

**Fonte:** `requirements-check` notturno, watermark `2026-10-22T22:00Z`. Una
nuova call col cliente, **00:06:29** —
[Import Ordini Migrazione](../notes/meetings/2026-10-23%20Import%20Ordini%20Migrazione.md),
16:00 CEST, Fabrizio Paganelli e Aurel Mrruku, lavorata sulla trascrizione
integrale conservata in
[meetings/2026-10-23-import-ordini-migrazione-transcript.it.md](2026-10-23-import-ordini-migrazione-transcript.it.md).
⚠ Elena Spini l'ha fissata e non ha partecipato. Inoltre quattro messaggi sul
thread del go-live, il thread `Import Ordini`, il thread `Richiesta Call`, una
mail di errore Salesforce, la DM marketing e sei commit.

### 🟢🔑 Il calendario è ora scritto, reciproco e accettato

Quattro messaggi su Gmail `1a158b6e3e4cee81` colmano il vuoto probatorio
segnalato dal §67.

- 🟢 **La risposta di ROMI è finalmente nella casella esaminata** — Elena Spini
  ha inoltrato alle 10:06:07Z la propria mail del 21/10 09:53, ⚠ con la
  spiegazione: _«avendo fatto rispondi a tutti purtroppo non eravate in copia
  (comunque NON hanno risposto e ora sto sollecitando e vi metto in cc)»_. Il
  cliente l'aveva lasciata lì per due giorni.
- 🟢 **ROMI ha accettato il 16 novembre per iscritto**, 10:09:04Z: _«riteniamo
  che la data del 16/11 rimanga per noi un target del tutto raggiungibile»_.
- 🟢🔑 **Il cliente ha riscritto il piano e lo ha accettato**, 10:41:34Z, firmato
  _«Sabatino/Fabrizio»_ — quindi anche dal project lead che il 21 ottobre aveva
  fatto l'escalation: _«Dal 9 al 11 novembre i commerciali e l'amministrazione
  continuano a lavorare su Zoho · Il 12 – 13 novembre interrompiamo la
  fatturazione e procediamo con la migrazione degli ordini non fatturati da
  Mexal a Salesforce … · Il 16 novembre lavoriamo tutti su Salesforce … Se il
  giro è questo procediamo come da voi indicato»_.
- 🔑 **ROMI ha aggiunto due impegni**, 13:14:42Z: _«il 9/11 noi procederemo con
  il deploy in Produzione»_ e _«entro il 13/11 mattina ore 9 noi dobbiamo
  ricevere il file con gli ordini da caricare in Produzione»_.

⚠ **Un giorno è slittato** rispetto alla tabella del §67 — Zoho fino all'11,
fatturazione ferma dal 12. Vale la versione scritta più recente. **Il registro è
invariato**: `go_live: 2026-11-16`, versione 1.6. Vedi
[OI-268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md).

### 🔴🔑 ROMI ha chiesto un regime di change request, e il cliente ha ignorato la richiesta

La stessa mail delle 10:09:04Z contiene due elementi nuovi per questo progetto —
[OI-285](../notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md).

1. **La migrazione dei biglietti è messa agli atti come fuori perimetro, pur
   essendo accettata**: _«stiamo facendo il possibile per includere anche i
   requisiti per la migrazione dei biglietti arrivati in settimana, sebbene non
   fossero previsti nella pianificazione iniziale né nel BBP approvato»_. 🔑 È la
   prima risposta scritta di ROMI all'escalation di Sabatino Rinaldi e cita un
   documento invece di un ricordo — ma ⚠ **non risponde a nulla di ciò che lui
   aveva chiesto**: nessun meccanismo, nessuna data, nessun titolare, nulla di
   costruito.
2. **Il regime stesso**: _«vorremmo concordare che in futuro eventuali requisiti
   fuori ambito non definiti a monte dovranno essere gestiti formalmente tramite
   Change Request (CR)»_. 🔑 **È la prima volta che il meccanismo delle CR viene
   posto al cliente** — il _«digli che è una CR»_ dell'OI-259 non è mai uscito
   dalla stanza.

🔴 **Il cliente ha risposto al paragrafo sul calendario della stessa mail e non
ha detto nulla su nessuno dei due.** L'adesione selettiva è il rilievo. ⚠ E in
questo record non esiste alcun processo di CR: né modulo, né approvatore, né
base di prezzo, né tempi.

### 🟢🔑 La migrazione ha i dati, e qui nessuno li ha guardati

`Import Ordini (versione del 23.10.26).xlsx`, **1.103.461 byte**, 09:27:39Z —
_«si tratta di dati provvisori in quanto poi l'importazione dovremo ripeterla
quando passeremo in produzione»_. ⚠ **Non aperto**: ordini, importi e codici
articolo di clienti reali. 🔑 **Quindi nulla qui attesta se le otto regole di
esclusione concordate il 22/10 siano state applicate**, compresa quella da cui
dipende ora l'unicità della chiave
([OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md)).
**Deve verificarlo una persona.** Vedi
[OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).

### 🔴🔑 I flussi di sincronizzazione prodotti sono disattivati

Quattro mail in quaranta minuti non sono bastate a capire su cosa il cliente
fosse realmente bloccato: da qui la call — _«facci fare una call che con questo
non se ne esce»_. Il suo blocco: i vecchi codici articolo non hanno
`categoria statistica`, e _«la categoria statistica individua l'evento»_, quindi
la mappatura edizioni non si può costruire senza.

**Catena concordata:** il cliente estrae e corregge l'anagrafica su Mexal
(prevede lunedì) → Mirko Merendi fa l'update massivo su Mexal → il cliente
scrive ad Aurel Mrruku → Aurel Mrruku reimporta in Salesforce.

🔴 **E la sincronizzazione è spenta.** Aurel Mrruku: _«li ho disabilit[ati] ci
sto lavorando per quello»_. L'assunto scritto dal cliente era l'opposto —
_«poi, in notte, viene aggiornato Salesforce?»_ — ed **è falso**: quindi **una
mail del cliente è l'unica cosa che collega l'update di Kreosoft alla
reimportazione di ROMI.** Se salta, la mappatura si costruisce su categorie
vecchie, che è il punto unico di rottura dell'
[OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md).
È la **quinta** condizione valida solo per la migrazione, e 🟢 la prima con un
titolare per sua stessa dichiarazione. ⚠ Nessuna data di riattivazione.

🟢 L'attivazione dell'intero catalogo è confermata e la mappatura edizioni è
formalmente sbloccata: _«puoi procedere con la configurazione di edizione e
mappatura-edizione»_.

### 🟢 La mappatura degli sconti è più stretta di quanto diceva il §68, e la call ha un'ora

[OI-284](../notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md):

- 🟢 **Il netto arriva già a Mexal** — _«il netto lo passiamo già»_. Il campo
  mancante è il **listino**.
- 🔑 Sta sulla **riga** dell'ordine, non sulla testata — _«sulla riga
  dell'ordine più che sull'ordine»_.
- 🟢 **L'unica dipendenza di ROMI è Kreosoft** — _«aspetto a sto punto solo
  Mirco [Mirko] di indicarmi qual è il campo»_.
- 🟢 **La call è fissata**: `[ROMI-PIENISSIMO] - Tema Ordini Mexal`, **lunedì 26
  ottobre 11:00–12:00 (GMT+1, cioè 11:00 CET — l'ora legale finisce il 25/10)**,
  e 🔑 **`mirko@kreosoft.com` è invitato: la prima riunione agli atti che
  includa Kreosoft.**
- 🟢 Il cliente ha mandato **`Esempio SCONTI.pdf`** per l'incontro: una fattura
  che mostra le due forme di sconto su due righe. ⚠ **Non aperto — è la fattura
  di un cliente reale.** 🔴 Una persona deve leggerlo prima di lunedì: è il
  documento di riferimento della riunione.

⚠ Il disaccordo percentuale/importo non è stato riaperto. ⚠ **Tre fonti
rimandano ora a ciò che Mirko Merendi ha detto il 22/10 e nessuna lo contiene.**

### 🟡 La modifica dello sconto: domanda con risposta, build non integrata

L'[OI-283](../notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md)
chiedeva se il preventivo condividesse il problema. **Lo condivide** — il cliente
ha provato una nuova Opportunità e il 20% digitato non ha ricalcolato: _«Se io
qui ci metto il 20%, vedi, non si non si aggiornava sta cosa»_. 🟢 È stato
mostrato e accettato un percorso di modifica tramite la matita in
`Gestisci Prodotti`. 🔴 Non chiude la riga: è stato mostrato sul **preventivo**,
non su un ordine esistente dopo un PDF generato; è lavoro in corso per sua
stessa ammissione; e **la build non è integrata** — il `3c66b27` di Anita Aga,
25 minuti dopo la call, su `DevAnita22`, senza PR e senza jest.

### 🔑 Il tasto Rinuncia è stato ribaltato senza che si chiamasse ribaltamento

[OI-242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md):
Elena Spini al marketing, 15:06:49 CEST — _«RINUNCIA bottone che rimanda alla
community (come il bottone di ACCETTA) - se rinuncia deve uscire dal journey
fine»_. 🔴 **Il testo pubblicato su `pienissimo.com/rifiuta-evento` è scomparso
dalla richiesta**, e il termine usato è _«confermati»_. ⚠ Le quattro conseguenze
indicate da Aurel Mrruku il 14/10 restano non affrontate, non ritirate. 🔑
Fabrizio Mastracci, senza risposta: _«ok quindi un bottone rosso e un bottone
verde che fanno esattamente la stessa cosa. TOP»_. 🔴 **Il marketing è bloccato
sui campi Campaign dovuti da Aurel Mrruku, senza data** — così come nell'
[OI-250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md),
dove _«gli 11-15 reminder per edizione»_ sono confermati ma ⚠ restano un
intervallo, non un numero.

### 🔴 Nuovo difetto: la conversione dei lead muore su una Task che non può creare

[OI-286](../notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md).
Un aggiornamento di Lead è andato in errore nella partial sandbox alle
14:43:05Z: `LeadConversionTriggerHandler.afterUpdate:33` è l'`insert
followUpTasks;` non protetto della Task di follow-up `Non Risponde`, quindi un
utente senza accesso a Task **si vede annullare l'intera modifica del Lead**.
🟢 Il `42602a8` di Rexhina Hysi aggiunge esattamente quei permessi su Task 1h21
dopo — ⚠ **correlazione, non causa accertata**, e **non integrato, senza PR**.
🔴 È toccato solo `Agente`; nessun altro profilo è stato verificato, e il codice
resta fragile a prescindere dai permessi.

### 🔴 Cosa non si è mosso

- **L'[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  è invariato per la tredicesima notte** — e 🔑 **il predicato sospetto si è
  propagato.** Il `9512ee0` di Anita Aga porta un Ordine in `Incassato` quando
  non ha tranche e tutte le righe sono `Mexal_Payment_Status__c = PAID`: la
  conclusione della catena che questa riga giudica errata determina ora uno
  stato **a livello di ordine** — e le ~15.000–30.000 righe articolo storiche
  caricate dal 9 novembre lo erediteranno. Nel commit non c'è alcun riferimento
  alla riga; nessun test Apex.
- **L'[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md)
  non è stato citato nella call del giorno** — la seconda consecutiva, proprio
  il giorno in cui ROMI ha risposto per iscritto.
- **L'[OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md)
  è fermo da due giorni** — nessuno ha risposto a Elisa Migliano e la domanda al
  cliente non è stata posta. 🔑 La call ha dedicato sei minuti ai valori di
  `categoria` **nell'anagrafica Mexal, non nelle picklist di Opportunità**, e
  nessuno ha collegato le due cose.
- ⚠ **Zoho non è stato nominato**, settima tornata consecutiva — ora contro un
  piano che entrambe le parti hanno messo per iscritto.
- 🔴 **`DevMain` non si è mosso**: è ancora `ebc2c5b`, il commit notturno di
  ieri. Sei commit oggi, tutti su rami personali, **nessuna pull request**.

🔴 **`SAL-12` non è citato per la sesta sessione** — _«nessuno sconto
discrezionale»_, `status: agreed`, mentre è fissata una call col fornitore
dell'ERP per definire come viaggiano gli sconti. **Questa tornata non ha
modificato alcun requisito.** La lista concorrenti del `DM-07` è invariata.
Entrambi richiedono una decisione umana.

## 70. Aggiornamento 26/10/2026 — tutto DevMain è andato in produzione, e il rilascio ha lasciato dietro di sé tre guasti attivi

**Fonte:** `requirements-check` notturno, watermark 23/10/2026T22:00Z, tre
giorni (il 24 e 25/10 erano il fine settimana e nessuna tornata è stata
eseguita). Una call cliente analizzata dalla trascrizione integrale, più il
repository su `origin/DevMain` `428f42b`.

### Il rilascio

🟢🔑 **`DevMain` è in produzione.** 751 componenti, 168/168 test, **copertura
77,9%** (validazione `0AfSW000001K5Ft0AK`, quick deploy `0AfSW000001K5Kj0AK`),
con promozione `DevMain` → `UAT` → `Prod` tramite le PR #113 e #114. Il rischio
di copertura Apex che bloccava il rilascio da agosto è **risolto**; il job
`Quote Negotiation Aging - Daily` è stato interrotto per il deploy e
rischedulato in modo identico. Escluse come previsto: le credenziali DocuSign,
i metadati community/network/site, il profilo guest e il profilo `Agente`.
`DevMain` è passato da `ebc2c5b` a `428f42b` — **14 commit, 4 PR integrate**
(#108, #109, #111, #112).

### Cosa il rilascio ha portato con sé

🔴🔑 **Lo sconto di riga verso Mexal è inviato come totale di riga, mentre
Kreosoft ha detto che è per unità** (§[#287](open-items.it.md)). Mirko Merendi,
due volte nella call delle 11:00: _"lo sconto a valore va sulla quantità, quindi
se ci sono due quantità e c'è lo sconto di €400 **devi mettere -200, devi
dividere per le quantità**"_. Fabrizio Paganelli l'ha ripetuto indicandone la
conseguenza: _"**Altrimenti dopo sbagliamo veramente a fatturare** se non è
così."_ `MexalOrderSendService` invia `-(Prezzo_Listino__c - UnitPrice) ×
Quantity` con un commento che afferma che è Mexal a dividere — **affermazione che
nulla in questo verbale sostiene**. Entrambi gli operandi sono per unità secondo
le definizioni del repository stesso, quindi il codice invia il totale di riga in
un campo applicato per unità: sull'esempio di Kreosoft (listino 2.000, netto
1.500, quantità 2) lo sconto applicato è 2.000 invece di 1.000. **A quantità 1 i
due coincidono, ed è per questo che un test superficiale passa** — e il cliente
afferma che la quantità 2 è frequente, contro la stima di Kreosoft _"al 95%
quantità uno"_. **Nessun ordine scontato è mai stato inviato a Mexal end to
end.**

🔴 **La modifica di un Referente va in errore in produzione se l'Azienda non ha
Agente** (§#288). Alle **16:28:17Z**, 90 minuti dopo il rilascio,
`ContactTriggerHandler.cls:203` — un `update` nudo sull'Account — ha fatto
scattare la regola attiva `Agente_required_for_Azienda_and_Locale`
**annullando la modifica di un utente**. Entrambe le metà della causa sono nel
codice sorgente. 🔑 È esattamente la forma del difetto previsto dalla §#286
quattro giorni prima, e **non si risolve con i permessi**: l'ostacolo sono i
dati, non gli accessi.

🔴 **Il flusso di invio biglietti in produzione richiama un campo che non
esiste** (§#289). Il flusso autolaunched **attivo** _Automazione: Invio Biglietto
assegnato_ è andato in errore alle **17:01:19Z e 17:25:19Z** su _"Schema field
not found. Entity: Asset, Field: `QR_Id__c`"_. Quel campo non è in **nessun**
file di metadati né in **nessuna** directory dei campi Asset, e **il flusso
stesso non è a sorgente**: esiste solo nell'org. La consegna del biglietto è il
risultato per cui esiste tutta la catena Biglietto, e i biglietti dell'Academy
del cliente partono da Salesforce in gennaio.

### Cosa è stato definito

🟢🔑 **La scomposizione dei prezzi verso Mexal è definita** (§#284). Kreosoft ha
partecipato a un incontro per la prima volta nella storia di questo progetto:
`prezzo` porta il prezzo di listino, `sconto` lo sconto, **meno davanti per un
valore, numero semplice per una percentuale**, **separatore virgola e massimo
due decimali** (per mail, 14:27Z). Il disaccordo del 22/10 fra percentuale e
valore **si è risolto da sé**: Aurel Mrruku ha scelto la forma a valore e
Fabrizio Paganelli non l'ha riaperto. Gli arrotondamenti in Mexal **non sono
configurabili** ed entrambe le parti hanno **rinunciato a voce all'esposizione
del centesimo**: _"se c'è un centesimo non me ne frega niente. L'importante è che
non si fermino gli ordini."_ ⚠ Il nome del campo Mexal è stato incollato nella
chat dell'incontro, che la trascrizione non registra — quarta fonte che lo
richiama senza contenerlo.

🟢🔑 **La regola reale dietro le edizioni fittizie di import è finalmente a
verbale** (§#276). Il meccanismo è slittato a una terza variante — un'_"edizione
bidone"_ con date passate, avendo Fabrizio Paganelli dimenticato del tutto il
flag `old` — ma Aurel Mrruku ha enunciato il vincolo che le fa funzionare tutte:
_"l'importante è che **la data non sia nel futuro**, perché altrimenti marketing
prenderà il link."_ ⚠ Non è stato scelto nulla e nessuna delle tre varianti è
stata ritirata. 🟢 La precondizione è superata: tutti i prodotti sono attivi,
confermato in call e per mail.

🟢 **La correzione dei permessi della §#286 è stata integrata** con la PR #109 —
e 🔑 è passata da un **permission set**, non dal profilo `Agente` escluso dal
deploy in produzione.

### Nuovo perimetro, e un limite

🔴🔑 **La migrazione di Lead e Referenti è un ambito che nessuno aveva messo per
iscritto** (§#290). Fino a questa call il verbale copriva solo ordini, fatture e
biglietti. Il project manager del cliente **ha rifiutato di farsi carico
dell'estrazione** — _"io su questi aspetti qua non so nulla. Bisogna che parliate
con Sabatino"_ — e Sabatino Rinaldi, la persona a cui è stata rimandata, era
assente. Elena Spini gli ha scritto alle 13:33Z; ⚠ senza risposta, senza data,
contro la scadenza del file del **13 novembre ore 09:00**. 🔴 Zoho **non può
popolare il set di campi concordato**, e 🔑 **i consensi viaggiano sul Lead**,
cosa che nulla affronta.

🟢🔑 **ROMI ha fissato il proprio limite di perimetro.** Gianpaolo Motta, che
approva lo staffing di questo progetto, su `#tproj-pienissimo`: _"su questo
progetto non abbiamo più margine per assorbire cose in più, **spostagliele alla
fase 2**"_. 🔴 **Venti minuti dopo la §#290 è andata al cliente come semplice
richiesta**, non come Change Request — quindi il meccanismo della §#285 esiste
ora in due luoghi e **non è ancora stato applicato a nulla.** Il cliente tace
sul paragrafo CR da tre giorni, e la pianificazione della Fase 2 è essa stessa
_"slittato alla settimana prossima"_.

### Invariato

🔴 **La §#212 è invariata per la quattordicesima notte — e ora è in produzione**,
dentro il rilascio da 751 componenti, insieme allo stato `Incassato` a livello di
ordine introdotto da `9512ee0`, che le ~15.000–30.000 righe storiche
erediteranno al caricamento. 🔴 **Nessuno ha chiesto se Pienissimo abbia un
contratto Zoho oltre il 31 ottobre** — ottava tornata, contro una pianificazione
che entrambe le parti hanno confermato per iscritto.

**Questa tornata non ha modificato alcun requisito.** 🔴 **`SAL-12` non è citato
per la settima sessione** — _"nessuno sconto discrezionale"_, `status: agreed`,
mentre un meccanismo di sconto definito è ormai realizzato in produzione. La
lista concorrenti del `DM-07` è invariata. Entrambi richiedono una decisione
umana. 🔑 E due assenze restano esse stesse rilievi: nessuna riga del registro
copre la **scomposizione dei prezzi verso Mexal**, e nessuna copre la
**migrazione di Lead o Referenti**.

---

## 71. Aggiornamento 27/10/2026 — il cliente ha risposto sulle domande dei biglietti, ROMI ha quotato la Fase 2, e il caricamento in produzione ha una data: domani

Ricognizione notturna, watermark **2026-10-26T22:00Z**. **Due riunioni
Pienissimo, entrambe analizzate dalle trascrizioni integrali**, oltre alla
giornata di posta più densa da settimane e tre canali Slack che erano silenti.

### Il cliente ha finalmente risposto — su tre delle domande aperte sui biglietti

🔑 **La risposta di Sabatino Rinaldi esiste e questa casella non la contiene.** È
nota unicamente attraverso la citazione letterale di Elena Spini nella DM di
gruppo marketing ROMI alle **09:18:10 CET**, e **la sua data è ignota**. Una
ricerca Gmail a 14 giorni sul suo indirizzo restituisce solo mail _a_ lui. Il
thread è quello su cui Elena Spini aveva annotato il 23/10 che Aurel Mrruku e
Fabrizio Mastracci non erano in copia.

- 🟢🔑 **Il §#250 ha risposta: un set di 11–15 comunicazioni con i ritardi
  impostati a livello di edizione**, accettato per gli eventi a pagamento, ora
  nominati — Camerieri Venditori, Academy, Pienissimo Live, Mastery, Happy Team.
  A ROMI è chiesto di procedere con la configurazione e il lavoro sui template.
  🆕 **Ed entra un requisito: template _"completamente personalizzabili"_**, che
  non compare in alcuna riga, voce di registro o recap. ⚠ Il cliente ha scritto
  _"ritardi orari"_ per la seconda volta, contro campi concordati in giorni.
- 🟢🔑 **Il §#242 è confermato**: _"il tasto traccia la rinuncia senza cancellare
  il biglietto dal CRM; la riconciliazione la facciamo noi dopo l'evento."_
  L'asset non viene cancellato, quindi la scrittura è un cambio di stato — ⚠ dove
  risieda resta non accertato.
- 🔴🔑 **Il §#269 è stato ribadito come requisito, non specificato** — _"sappiamo
  che è previsto più avanti, ma **per noi è un requisito**"_ — e ROMI ha deciso
  la stessa mattina di bloccarlo: Elena Spini _"sarà per forza fase 2 … **ma come
  deve essere gestita?**"_, Fabrizio Mastracci _"la 2 bloccala, la 1 e la 3 ok."_
  **Punti 1 e 3 accettati, punto 2 rifiutato per la Fase 1, e al cliente non è
  stato detto.**
- 🟢🔑 **Il cliente ha spostato da sé del perimetro alla Fase 2**: Food Marketing
  Festival e Tour, _"anche perché dobbiamo ancora definire il modello di
  biglietteria."_

### La Fase 2 ha per la prima volta una stima in giornate uomo

[La stima di Fase 2](../notes/The%20Fase%202%20estimate.md), rivista voce per voce
nel follow-up interno delle 17:03. 🟢🔑 **La paternità è finalmente a verbale** —
Elena Spini: _"io e **Claudio** abbiamo partorito questo documento."_ Valori,
approssimativi e non ancora ricontati: **20** giorni per il primo pacchetto,
**13–15** per note di credito / incassi errati / scadenzario, **10** per gli
spostamenti tra edizioni (🔴 Aurel Mrruku ne voleva 15–20 e ha messo a verbale il
dissenso — _"Non sono per niente d'accordo, però va bene"_), **10** per gli
eventi multiedizione, **3–5** per gli Ordini Pienissimo Pro, **3–5** (forse 5–7)
per GLS e Teachable, **5–10** per l'analisi.

🔴🔑 **Il rilievo non è l'aritmetica. È che la stima assorbe righe aperte di Fase
1** — §#269, §#272, il territorio Ri.Ba./scadenzario del §#212 e le note di
credito escluse dallo storico 2024 il 22/10. **È la decisione di Gianpaolo Motta
del 26/10 che viene eseguita internamente**, e ⚠ **nulla dice che al cliente sia
stato comunicato quali voci si sono spostate.** Il documento va a _"Andrea"_, poi
a Daniela Morgese; ⚠ quale Andrea non è accertato.

🔑 La condizione posta da Elena Spini per la Fase 2 è un blueprint firmato prima
di ogni sviluppo — _"questa volta l'analisi mi devono dire subito che cacchio
vogliono … e glielo faccio subito confermare"_ — risposta diretta all'esperienza
di questo progetto. Si attende che il cliente tagli tutto.

### Il caricamento in produzione si chiude domani

Aurel Mrruku, al cliente alle 12:00 CET e internamente alle 17:03: _"da ieri che
mi sto occupando di quello … **entro domani sera finisco il rilascio in
produzione**"_, poi _"domani, dopodomani produzione, **import degli ordini**."_
**15 campi sono in produzione**, esiste un permission set `Agente` che è stato
ristretto, e sette utenze commerciali sono state create e abilitate la stessa
sera. 🔴 **Gli endpoint di produzione WooCommerce servono e non erano ancora
stati richiesti.** ⚠ **Se l'import degli ordini sia la migrazione vera o una
prova non è dichiarato**, e il calendario concordato pone la seconda estrazione
al 13/11 ore 09:00 con go-live il 16.

### Righe nuove

- 🔴 **§#291 — modificare la data di un'edizione non aggiorna le relative
  mappature prodotto.** L'intervallo di date viene copiato in ogni mappatura alla
  creazione e l'ordine si lega all'intervallo **della mappatura**: una data
  evento confermata comporta la modifica a mano di ~20 record. Ammesso in
  riunione come _"è un casino"_ e affidato al cliente. 🔑 **Il workaround
  concordato garantisce quel lavoro**: un evento senza data riceve una data
  deliberatamente molto in là perché non scatti l'automatismo di invio biglietti
  (§#276), quindi ogni edizione così creata richiederà poi questa correzione. Le
  due regole sono state concordate nella stessa conversazione e l'effetto
  combinato non è stato sollevato.
- 🔴 **§#293 — l'anagrafica agenti per il caricamento in produzione potrebbe
  essere incompleta.** Uno stesso codice agente porta due nomi diversi nello
  storico del cliente: per questo è stato chiesto un elenco pulito — _"**anche
  quelli che non ci sono più**"_, due volte. Quello arrivato 22 minuti dopo sono
  sette righe di personale commerciale attuale. 🔑 **I codici sono `610.000NN`,
  quindi il default di import registrato il 22/10 come "codice 610" nomina un
  prefisso**, e a quale codice si risolva non è detto.
- 🟢 **§#292 — le related list Note sono promesse al cliente e non realizzate.**
  ROMI ha rifiutato un campo note libero su ordini e preventivi (Elena Spini:
  _"aiutatemi a fare muro"_, perché gli accordi di pagamento finiscono scritti in
  prosa) e ha concesso al suo posto la related list standard Note su Lead,
  Account e Opportunità, per iscritto alle 17:27:02Z con la precisazione che non
  attiva alcun automatismo. ⚠ La riunione ne aveva concordati due; la mail al
  cliente ne nomina tre, e il testo successivo prevale.
- 🟢 **Il calendario Zoho dei tutor non sarà migrato** — _"non è prevista
  un'importazione o sincronizzazione automatica"_; gli impegni esistenti vanno
  reinseriti a mano come Eventi. 🟢 **Prima richiesta nuova del cliente respinta
  senza riserve** dopo la decisione sul perimetro del 26/10. ⚠ Respinta, non
  incanalata come Change Request, e il reinserimento manuale non ha responsabile.

### Altro, risolto o appreso

🟢 **Il file di import ordini non manca di campi** — era un artefatto
dell'ordinamento; le prime righe sono a valore zero. 🔑 **`importo netto` è prezzo
× quantità e ROMI dividerà** — _"Basta che divido per la quantità"_ — che è 🔴 **la
stessa domanda sull'unitario che il §#287 sbaglia sul lato in uscita, posta e
risolta correttamente lo stesso giorno dallo stesso sviluppatore.** ⚠ Nessuna
delle due riunioni ha menzionato il §#287. 🔑 **Esistono in volume righe a prezzo
zero (omaggi)** e nulla copre il comportamento dell'invio a Mexal su di esse.

🟢 **Il §#290 ha una scadenza — lunedì 2 novembre** — e il collegamento
all'Account è identificato nel **`codice cliente esterno`**, provato su
un'azienda di test, ⚠ in attesa di conferma del cliente. ⚠ La mail di sollecito
non risultava inviata. 🔑 Sabatino Rinaldi ha risposto sul thread dei biglietti e
non su questo: **il silenzio è selettivo.**

🟢 **Il filtro sulle campagne padre è stato segnalato alle 10:28 CET e corretto
alle 12:00** — `5faac77` di Anita Aga, merge PR #115. 🔑 **`Gruppo Merceologico =
S` significa "movimentato dal 1° gennaio 2024", non "vendibile"** — Aurel Mrruku:
_"Non lo sapevo."_ 🔑 **Un amministratore del cliente è stato guidato nel Setup
per aggiungere valori di picklist** per l'anno accademico; nessuna nota o
procedura copre quel percorso. ⚠ **Record di mappatura di test sono stati
cancellati in diretta mentre colleghi ROMI ci stavano testando sopra.**

🔴 **Aurel Mrruku ha confermato al cliente l'allineamento notturno con Mexal** —
_"corretto, corretto"_ — il che **contraddice il verbale del 23/10**, secondo cui
i flussi di sincronizzazione prodotti erano disattivati e mai dichiarati
riattivati. Un'assicurazione verbale non è una prova; l'org non è stata aperta.

🔴🔑 **Il team di consegna si riduce**: _"Regina [Rexhina Hysi] andrà su un altro
progetto … se c'è una fase due a breve saremo solo in due, non in tre"_ — detto
la sera stessa in cui lei lavorava sui permessi in produzione — e i pomeriggi di
Fabrizio Mastracci sono impegnati altrove. **La stima di Fase 2 non dichiara
alcuna ipotesi di organico.**

### Invariato

🔴 **Il §#212 è invariato per la quindicesima notte**, in produzione. 🔴 **Il
§#287 è invariato nel codice per la seconda notte in produzione**; `DevMain` è
passato da `428f42b` a `c3002a3` e i due commit sono un filtro su Campagna e il
relativo merge. 🔴 **Il §#265 è fermo da sei giorni.** 🔴 **Il meccanismo delle
Change Request del §#285 non è ancora stato applicato a nulla**, e il cliente
tace su di esso da quattro giorni. 🔴 **Nessuno ha chiesto se Pienissimo abbia un
contratto Zoho oltre il 31 ottobre** — nona tornata, a quattro giorni dalla
scadenza.

**Questa tornata non ha modificato alcun requisito.** 🔴 **`SAL-12` non è citato
per l'ottava sessione** — _"nessuno sconto discrezionale"_, `status: agreed`,
mentre il meccanismo di sconto è in produzione. La lista concorrenti del `DM-07`
è invariata. 🔑 E tre assenze restano esse stesse rilievi: nessuna riga del
registro copre la **scomposizione dei prezzi verso Mexal**, nessuna copre la
**migrazione di Lead o Referenti**, e 🆕 nessuna copre **l'annotazione** o **la
modificabilità dei template**.

---

## 72. Aggiornamento 28/10/2026 — il caricamento storico è andato a termine in UAT, non in produzione; il cliente ha consegnato il file dei Referenti; e l'unica call con il cliente è andata persa per una trascrizione inservibile

Ricognizione notturna, watermark **2026-10-27T22:00Z**. Un giorno. **Una riunione
con il cliente, che non è stato possibile analizzare**, una giornata di posta
densa, due canali Slack attivi e tre commit su `DevMain`.

### Il caricamento è andato a termine, ed era una prova

🟢🔑 **L'intero ciclo ordine-fattura è stato caricato senza errori in UAT**,
comunicato al cliente mentre procedeva (§#244):

|                                      |                                                                                 |
| ------------------------------------ | ------------------------------------------------------------------------------- |
| Ordini · tranche · righe             | **7.721 · 7.761 · 17.299**                                                      |
| Biglietti · inviti                   | **19.871 · 9.715**                                                              |
| Fatture                              | **10.806** — 2024: 6.161 · 2025: 2.292 · 2026: 2.353, tutte con il loro Account |
| Scadenze · righe fattura             | **15.492 · 32.294**                                                             |
| Righe ordine collegate a una fattura | **17.299 / 17.299**                                                             |
| Ordini con fattura                   | **7.721 / 7.721**                                                               |
| Ordini `Incassato` / `Ordinato`      | 6.407 / 1.314                                                                   |
| Biglietti `Disponibile` / `Ordinato` | 16.970 / 2.901                                                                  |

Fabrizio Paganelli: _"Bene! Ottimo lavoro."_

🔑 **Questo risponde alla domanda che la ricognizione del 27/10 non poteva
chiudere: era una prova.** Parole di Aurel Mrruku — _"concludo tutto il ciclo
**in UAT**"_ — contro la sua presentazione della giornata al cliente alle 11:27Z
come _"il deploy in produzione e il caricamento degli ordini"_. 🔴 **I rami `Prod`
e `UAT` non si muovono dal 26 ottobre**, e il traguardo produzione è slittato nel
pomeriggio stesso da _"entro domani sera"_ (27/10) a **_"spero entro venerdì"_**,
cioè il 30 ottobre.

### Tre punti che la posta chiarisce, e uno che resta aperto

🔑 **Il taglio del 2024 è sulla fattura, non sull'ordine.** _"sono partito dalle
fatture emesse a partire dal 01.01.2024. Queste possono fare riferimento a ordini
antecedenti il 01.01.2024 (questo il motivo per cui nella data ordine trovi anche
gli anni 2022 e 2023)."_ **Corregge la regola di perimetro che questo registro
porta dal 20/10**: gli ordini ante 2024 non sono residui da escludere, sono la
forma naturale di un'estrazione guidata dalle fatture.

🟢🔑 **Il default per l'agente mancante ha un valore — `610.00001`** (§#293) — e
🔑 **sarà il cliente ad applicare la trasformazione nel file di produzione**:
quindi il fallback lato ROMI non deve scattare una seconda volta, e nulla dice
quale dei due faccia fede il 13 novembre. 🔴 Aggira il problema di un codice con
due agenti invece di risolverlo: **16 codici in uso contro 7 righe consegnate.**

🔴 **La contestazione su `ID riga Mexal` non è risolta per iscritto.** Sollevata
alle 11:52Z, contestata alle 12:11Z (_"In che senso non è valorizzato
correttamente? Non vedo righe nulle"_), portata in call — e la trascrizione della
call non ha registrato nulla. Il caricamento è partito subito dopo.

### I dati del cliente sono arrivati, e la parte Lead ha generato un requisito

🟢🔑 **Il §#290 si è mosso due volte in un giorno.** Elena Spini ha finalmente
inviato il sollecito (09:18:11Z) e il cliente ha risposto **in novanta secondi**
— Elisa Migliano, _"ci stiamo lavorando io e Sabatino, **entro domani**
provvederemo a passarvi la lista"_. **È un impegno scritto del cliente per il 29
ottobre**, tre giorni prima del lunedì che ROMI si era data internamente senza
mai comunicarlo. 🟢 **`Referenti Salesforce_V2.xlsx` è arrivato alle 15:30Z**,
14,2 MB, nella cartella del cliente, descritto da Elena Spini come _"file
referenti che hanno dato Fabrizio e Sabatino"_ — prima evidenza in questo
registro di Sabatino Rinaldi attivo sulla richiesta. ⚠ **Non aperto** (dati di
contatto reali) e ⚠ **non ancora verificato**: il join sul `codice cliente
esterno` resta non confermato.

🆕🔴 **Nuovo §#295 — i Lead migrati devono essere distinguibili da quelli
successivi al 16/11.** Sabatino Rinaldi lo ha chiesto **in privato**, riportato
da Elena Spini: _"per lui è ok se stanno a NEW but devono essere diversi dai new
che entreranno dopo il 16/11."_ ROMI ha deciso internamente per una **checkbox
`Lead from Zoho`** con filtri nelle list view e la bonifica rimessa al cliente.
🔴 **Nulla è realizzato** — e il campo deve esistere prima del caricamento dei
Lead — 🔴 **e al cliente non è stato detto cosa è stato deciso.**

### La call che non si può leggere

🔴🔑 **Una call con il cliente di 57 minuti è di fatto non registrata.** _Import
Ordini_, 14:07 CET, la più lunga della settimana, e 🔑 **Sabatino Rinaldi risulta
tra chi parla** — la prima call in questo registro a cui partecipi. ⚠ **Gemini ha
trascritto in inglese una riunione in italiano e non ha prodotto nulla di
utilizzabile**, e il riassunto automatico afferma contenuti che la trascrizione
non sostiene. **Nulla di esso è stato riportato in alcun punto aperto.** 🟢 La
**chat della riunione è invece integra** e mostra il workbook del data model
aperto a metà call: quindi la mappatura Lead/Referenti è stata percorsa — fatto
che riguarda la chat, non le parole. **Qualcuno deve guardare la registrazione da
380 MB.**

### Due interruttori spostati, uno solo tracciato

🆕 **Nuovo §#294 — il cliente ha chiesto di poter lanciare da solo le
elaborazioni di fatture e incassi**, per vedere subito l'esito dei test. **La
risposta ha parlato d'altro** (il blocco Mexal per il caricamento) e il thread si
è chiuso con _"Ok, grazie, attendiamo vostre."_ Nessuna riga del registro copre
un lancio lato cliente.

🆕🔴 **Nuovo §#296 — una creazione cliente su Mexal è fallita con HTTP 400 in UAT
alle 15:12Z** mentre il cliente faceva test, e **l'invio degli account è stato
disattivato** dodici minuti dopo invece di essere diagnosticato. Le API ordini
sono state riaperte alle 16:19:55Z; **dell'invio account non si parla.** 🔑 La
sandbox chiama la società Mexal **reale**.

🆕🔴 **Nuovo §#297 — i link delle edizioni OLD restano attivi**, con
_cancellazione_ e _cambio di stato_ entrambi sul tavolo e la decisione rinviata a
"domani". 🔑 Nel dialogo "link" non viene mai definito; qui non è stato indovinato.

### Conoscenza nuova, arrivata dal codice e non da una persona

🔑 **Mexal archivia i documenti per anno contabile.** Una chiamata WEBAPI legge
solo l'anno indicato nell'header `Coordinate-Gestionale`: quindi **ogni lettura
Mexal fatta da questo progetto prima del 28 ottobre era silenziosamente limitata
all'anno corrente**. Il recupero storico ha dovuto cambiare anno per blocchi,
perché le fatture coprono 2024–2026. ⚠ **Mai confermato con Kreosoft**, e il
vincolo si ripresenta all'estrazione del 13 novembre.

### Invariati

🔴 **Il §#287 è invariato per la terza notte in produzione** — e **il test che lo
chiuderebbe è stato bloccato**: il cliente aveva chiesto proprio quel ciclo E2E e
le integrazioni Mexal sono state chiuse per la giornata. ⚠ Nulla documenta
l'invio di un ordine scontato con quantità maggiore di uno dopo la riapertura.
🔴 **Il §#212 è invariato per la sedicesima notte**, in produzione. 🔴 **Il §#265
è fermo da sette giorni.** 🔴 **Il meccanismo di Change Request del §#285 non è
ancora stato applicato a nulla**, quinto giorno. 🔴 **Nessuno ha chiesto se
Pienissimo abbia un contratto Zoho oltre il 31 ottobre** — decima ricognizione, a
tre giorni dalla scadenza.

⚠ **§#292: il cliente potrebbe non volerla** — _"l'ho trovata, poi vedremo se
lasciarla o no"_ — ma l'impegno scritto resta e nulla è configurato. 🟢 La
decisione sul calendario Zoho è accettata e presa in carico: _"faranno il
trasferimento a mano"_, ⚠ senza responsabile né stima.

🔑 **La migrazione è costata più di dieci giornate uomo e nessuna voce la
copre.** Aurel Mrruku, internamente: _"solo di migrazione abbiamo speso una 10 di
gg"_, con _"tutti"_ coinvolti; Elena Spini: _"10gg e chi ci ha lavorato? perché
poi Gianpaolo chiede a me…."_ Resta fuori dalla stima di Fase 2 e da ogni voce di
Fase 1.

**Nessun requisito è stato modificato da questa ricognizione.** 🔴 **`SAL-12` non
è citato da nove sessioni.** La lista concorrenti di `DM-07` è invariata. 🔑 Le
assenze note restano — nessuna riga del registro copre la **scomposizione prezzo
verso Mexal**, la **migrazione di Lead o Contatti**, la **gestione delle note** o
la **personalizzazione dei template** — e 🆕 **nessuna copre il lancio lato
cliente delle elaborazioni di fatture e incassi.**

## 73. Aggiornamento 29/10/2026 — il rilascio è arrivato in produzione, la produzione ora dialoga con Mexal per davvero, il cliente ha consegnato il file dei Lead nel giorno promesso, e si sono aperti tre nuovi guasti

Ricognizione notturna, watermark **2026-10-28T22:00Z**. Un giorno. **Nessuna call
con il cliente**, una giornata densa di mail, tre superfici Slack attive e cinque
commit che hanno mosso tutti i branch che contano.

### Il rilascio è andato in porto

🟢🔑 **`UAT` e `Prod` si sono mossi entrambi, per la prima volta dal 26 ottobre.**

| Commit    | Ora (CET) | Contenuto                                                                                           |
| --------- | --------- | --------------------------------------------------------------------------------------------------- |
| `882f53c` | 12:30     | _"fix match fattura con id righa"_ — l'abbinamento fattura/scadenza passa dalla data all'id di riga |
| `cd8dc4c` | 14:30     | _"deploy on prod"_                                                                                  |
| `8f039ce` | 16:50     | **PR #118**, `DevMain` → `UAT`                                                                      |
| `7905945` | 16:51     | **PR #119**, `UAT` → `Prod`                                                                         |
| `7f648a8` | 18:03     | _"abbilitato le integrazioni mexal"_ — sola documentazione; l'attivazione è avvenuta nell'org       |

🔑 **Il bug data-contro-id è quello che Aurel Mrruku ha descritto mentre lo
trovava**, Slack 12:27–12:29 CET: _"avevo un bel bug su pienissimo … il problame
di prima non era legato al contatto ma alla data fattura … si faceva il check
sulla data di scadenza non con l id --- ed ero sicuro di averlo cambiato --- **ma
a quanto pare no**."_

🟢🔑 **E la produzione raggiunge Mexal.** Il `MexalToken` è stato inserito sul
principal di Prod e una ricerca articoli in sola lettura ha restituito HTTP 200
con dati (§#267). 🔑 **La conseguenza non è amministrativa**: da ora un cliente o
un ordine creati in produzione vengono inviati a Mexal per davvero, quindi **un
ordine di test in produzione è un documento Mexal reale** — e nessuno ha indicato
chi debba bonificarli.

### Il cliente ha rispettato l'impegno, e con voce propria

🟢🔑 **`lead-da-importare.csv` è arrivato alle 09:27:06Z**, da **Sabatino Rinaldi
in persona** (§#290). L'_"entro domani"_ scritto da Elisa Migliano il 28 ottobre
indicava giovedì 29 ottobre, e il file è arrivato quella mattina. **Entrambe le
metà dei dati di migrazione sono ora consegnate**: Referenti V2 il 28/10, Lead il
29/10.

🔑 **È il primo messaggio con parole sue a raggiungere questa casella.** Ogni
riferimento precedente era un riporto di terzi: il resoconto di una DM da parte di
Elena Spini, Fabrizio Paganelli che rimandava a lui, un nome su un invito.

🟢🔑 **E risolve un problema aperto dal record del 28/10.** Enuncia
spontaneamente la decisione `Lead from Zoho = TRUE`, la attribuisce a una
telefonata con Elena Spini e ne dà da sé la ragione operativa — _"i commerciali
sanno che non sono da lavorare (per il momento)"_ — quindi il _"il cliente non è
stato informato"_ del §#295 non vale più. 🔴 **Il campo continua a non esistere, e
il file che deve marcare è ora in mano nostra.** Va realizzato prima del
caricamento.

⚠ **Due giri di correzione e nessuna verifica.** Aurel Mrruku ha chiesto di
eliminare i caratteri speciali e di avere il file in Excel; la risposta alle
13:08:02Z è stata _"Credo che adesso sia corretto"_. **"Credo" non è un
controllo**, e nessuno dei due file è stato aperto: contengono record Lead reali.

### Tre nuovi guasti, e uno risponde a una domanda vecchia

🔴 **§#298 — un ordine bundle da WooCommerce con cliente nuovo non arriva in
Salesforce.** Il cliente lo ha segnalato senza indicare il sintomo (_"c'è qualcosa
che non mi torna"_) chiedendo una call; la diagnosi è arrivata da Elena Spini dopo
averla presa, con il log di integrazione `a05MA00000GsbhJYAR` nella sandbox
**UAT**. 🔴 **Il log non è stato letto.** 🟢 La sessione WooCommerce del 30 ottobre
è stata estesa per trattare anche questo.

🔴🔑 **Il §#289 è fallito una terza volta, dopo il rilascio — ed è proprio questo
il dato.** Stesso flusso, stesso errore, stessa org di produzione, 07:29 ora org.
🔑 **Dunque `Asset.QR_Id__c` non esiste in produzione**: una domanda che questi
record portavano come irraggiungibile dal 26 ottobre, ora risolta. 🔑 **E non è
indotto dal rilascio**: un secondo rilascio è arrivato lo stesso giorno e il
flusso fallisce in modo identico, perché il flusso esiste solo nell'org e nessun
deploy lo tocca. ⚠ **Tre notifiche in tre giorni non hanno prodotto alcuna azione
registrata.**

🔴 **§#301 — una checklist ROMI nuova per questi record lascia tre passi di
produzione non spuntati.** `Manual Steps Pienissimo`, ultima modifica 15:06:07Z:
il subscriber `ParticipantDocumentRequestTrigger` non ha un utente di produzione,
l'agente di default WooCommerce non è impostato in Prod, e **i job notturni Mexal
risultano non spuntati per entrambi gli ambienti** — confermato da una verifica in
produzione dello stesso giorno che non ha trovato alcun job Mexal pianificato. ⚠
**Una cella vuota non prova che un passo sia stato saltato**, e l'org non è stata
aperta.

### Il cliente sta testando, e chiede

🟢 **Un test end-to-end in produzione è fissato per martedì 3 novembre,
09:30–11:30 CET**, con Elisa Migliano, Fabrizio Paganelli e Sabatino Rinaldi
invitati (§#268): il primo test dell'org di produzione con il cliente presente. 🟢
**Ha autorizzato un numero illimitato di ordini di test e ha rinunciato
all'obiezione sul costo DocuSign**, ⚠ con un tetto scherzoso di _"fino a 10€"_ che
non è un budget.

🟡 **§#299 — la creazione del Bundle propone ancora gli anni solari in `Anno
Accademico`**, `Bundle Type` ha solo due valori, e il cliente ha chiesto una
schermata 16:9. ⚠ **Non ha indicato con cosa sostituire né l'uno né l'altro
picklist.**

🟡 **§#300 — la formazione dei tutor non ha un piano, e il cliente ha chiesto se
tutti i tutor debbano fare i test con il suo account.** 🔴 **Una proposta di
credenziali condivise, proveniente dal cliente, senza risposta in alcun senso.**

🔑 **E una decisione che ha raggiunto il cliente lo stesso giorno in cui è stata
presa**: le modifiche UI non si prendono più una alla volta. Il cliente le
raccoglie in un unico file — quello di Marco Montesi — per un solo rilascio ad
hoc. ⚠ **Il rilascio non ha una data, e non è una decisione sul regime di Change
Request**; la risposta del cliente su quel regime è ora attesa da sei giorni.

**Nessun requisito è stato modificato da questa esecuzione.** 🔴 **`SAL-12` è
privo di citazione per la decima sessione.** La lista concorrenti di `DM-07` è
invariata. 🔑 Le assenze consolidate permangono, e le due nuove richieste del
cliente di oggi — contenuto dei picklist del Bundle e formazione dei tutor —
**ricadono nella stessa lacuna**: nessuna riga del registro copre l'una o l'altra.

## 75. Aggiornamento 02/11/2026 — il flusso dei contratti da palco è diventato il rilascio R0 di una Fase 2 che ora ha un'offerta, un calendario e nessuna voce di manutenzione

**`requirements-check` notturno, watermark 2026-10-30T22:00Z — tre giorni, senza esecuzioni il 31 ottobre e il 1° novembre.** Un incontro Pienissimo, drillato dalla trascrizione integrale; due nuovi messaggi di posta; tre conversazioni Slack, due delle quali erano in silenzio; due commit.

### L'incontro a cui era stato rinviato tutto ha prodotto qualcosa

🟢🔑 **[`[ROMI-PIENISSIMO]` - Tema Contratti WooCommerce](../notes/meetings/2026-11-02%20Tema%20Contratti%20WooCommerce.md)**, 09:32 CET, **00:49:50**, con Aurel Mrruku, Elena Spini, Elisa Migliano e Fabrizio Paganelli. 🔴 **Sabatino Rinaldi assente.** È la call a cui il punto [#304](open-items.it.md) era stato rinviato il 30 ottobre, e risponde a quasi tutto ciò che quella riga lasciava aperto.

**Il flusso, disegnato nella call.** Ordine WooCommerce → Salesforce → Mexal; **quando Mexal restituisce l'id dell'ordine**, Salesforce genera il PDF del contratto e un automatismo lo invia via DocuSign; il firmato torna e viene tracciato. Gli stati ordine non si toccano, perché si muovono sullo scadenzario. Il lavoro è **un secondo template PDF puntato sull'Ordine invece che sul Preventivo** — oggi tutta la generazione legge il Preventivo — più 🆕 **un pulsante di rinvio visibile solo dopo un invio fallito**. Aurel Mrruku lo ha stimato in _"2 3 4 giorni"_ più test e un rilascio separato in produzione, _"stiamo parlando di una settimana"_.

🟢 **La questione del momento del pagamento è chiusa.** L'ha risolta Elisa Migliano: WooCommerce inoltra solo ordini in stato `completato`, quindi _"Se ti passa [a Mexal] vuol dire che il cliente ha già pagato"_.

🟢🔑 **Il problema delle tranche Performance Plus è stato aggirato, non risolto.** Il componente bundle non esplode il `numero di tranche` e non verrà modificato. Fabrizio Paganelli ha proposto invece dodici codici solo-bundle Plus — **uno per tranche, nessuno con numero di tranche** — e Aurel Mrruku ha accettato: _"funziona. Non devo fare nessun intervento a livello di bundle."_ Ha poi verificato a schermo, sul codice `PLUS_B01` già esistente del cliente, che un prodotto con bundle true è già escluso dall'offerta Plus standard. **Per questa parte non serve quindi nessun intervento Salesforce**, e 🟢 **i dodici codici sono stati creati la mattina stessa** ([#48](open-items.it.md)) — Fabrizio Paganelli alle 09:31:40Z: _"ho creato i 12 codici prodotto per PPLUS da utilizzare solo nei bundle. Se vuoi puoi già importare. **Non dovremmo creare nuovi codici prodotto.**"_

🔑 **Una regola di dominio detta per la prima volta: non si fanno bundle misti.** _"in un bundle c'è solo la P+ … oppure ci sono solo i corsi, non facciamo bundle misti."_

### Ora è lavoro a pagamento, e la prima applicazione della decisione sul margine

🔴 **Elena Spini l'ha dichiarato Fase 2 durante la call, con il cliente presente** — _"questo però deve passare come primo rilascio della fase due, perché io queste giornate poi le devo mettere da qualche parte. Noi abbiamo già finito tutte le giornate possibili immaginabili."_ Fabrizio Paganelli ha acconsentito. Vedi [la decisione](../notes/decisions/Decision%20-%20stage%20sale%20contracts%20are%20release%20R0%20of%20Fase%202.md).

🟢 **È la prima volta che la decisione di Gianpaolo Motta del 26 ottobre viene applicata a qualcosa, e la prima volta che è stata detta al cliente.** Per una settimana non era stata applicata a nulla.

⚠ **Il perimetro accettato dal cliente può essere più ristretto di quello quotato.** La sua frase completa era _"Sono d'accordo che lo devi aggiungere **solo per la parte della Plus corsi**"_; entrambi i documenti di Fase 2 quotano R0 per i corsi standard **e** per la Performance Plus. Nessuno ha sollevato la differenza.

🔴 **Nulla è confermato per iscritto.** Un documento di soluzione o un'integrazione al blueprint è attesa dal cliente **mercoledì 4 novembre** — la ragione, parole di Aurel Mrruku: _"non vogliamo cadere gli stessi errori di prima"_.

🔴 **E i due meccanismi su cui si regge la decisione del 30 ottobre non sono mai stati menzionati.** La firma preventiva era stata sostituita da un flag di stato e da una reportistica di sollecito; cinquanta minuti di disegno non ci sono tornati sopra. **Nessun nome di campo, nessun responsabile del report, nessuna cadenza.**

### La Fase 2 ha un'offerta, un calendario e una contraddizione

🟢🔑 **`Pienissimo Offerta Fase 2` esiste** — creata da **Andrea Galotto** alle 09:21Z del 2 novembre, modificata alle 14:45Z, accanto al `Pienissimo_Project_Plan_Fase2` di Elena Spini aggiornato alle 09:40Z. Letti integralmente: [l'offerta di Fase 2](../notes/The%20Fase%202%20offer.md).

**Sei rilasci fino al 26 marzo 2027**: Analisi (dic), **R0 Contratti da palco (nov, prima di Pienissimo Live 24-26/11)**, R1 Info Point e biglietti (15/01), R2 Note di credito e Ri.Ba. (12/02), R3 Eventi multi-edizione (26/02), R4 Pienissimo Pro → Zoho (12/03), R5 Integrazioni e notifiche (26/03). Ogni rilascio include un mese gratuito di supporto post go-live.

🆕🔑 **Le date della Fase 1 sono per la prima volta in un documento destinato al cliente**: _"go-live tecnico **09/11**, migrazione dati **12-13/11**, avvio operativo su Salesforce **16/11**"_. 🆕🔑 **E una scadenza che qui non c'era: _"Approvazione Fase 2 entro il 13/11"_** — la stessa mattina della consegna dati. 🆕 **Date eventi**: Pienissimo Live **24-26/11**, Academy **19-21/01**, Camerieri e Venditori **06/04**.

🔴 **I due documenti divergono sul conteggio delle giornate di un fattore due** — l'offerta dice `150 giornate`, il project plan totalizza `58 - 78`. Entrambi aggiornati il 2 novembre, entrambi destinati al cliente, e nulla li riconcilia.

🔑 **Punti su cui ROMI aveva deciso internamente sono ora scritti in un documento per il cliente.** Il [#269](open-items.it.md), bloccato internamente il 27 ottobre e mai comunicato, è la _"Comunicazioni mirate"_ di R1 al 15 gennaio 2027. Il [#272](open-items.it.md) riceve la sua prima specifica — _"notifica al tutor e al commerciale di riferimento 15-30 giorni prima della scadenza"_ — in R5 al 26 marzo. Lo spostamento tra edizioni del [#291](open-items.it.md) è in R1. 🔴 **E il tema Ri.Ba. è R2 al 12 febbraio 2027, mentre il [#212](open-items.it.md) è ancora un difetto non corretto in produzione** — ventunesima notte.

🔴🔑 **Nessuno dei due documenti quota la manutenzione, e lo stesso giorno al cliente è stato detto che uno lo fa.** Elena Spini nella call: _"C'è anche la parte di maintenance nella proposta"_. Aurel Mrruku l'ha dimensionata al cliente in _"quei **8 ora al mese**"_ — contro le **tre o quattro giornate al mese** che aveva scritto il 30 ottobre. ⚠ Nessuno ha riconciliato le due cifre, e il cliente ha sentito la più bassa. [#308](open-items.it.md).

### Il difetto sullo sconto è corretto, rilasciato e committato

🟢🔑 **Il [#287](open-items.it.md) è chiuso sui fatti.** Aurel Mrruku ha letto il log di integrazione UAT `a05MA00000GwEO4YAN`: l'ordine `00016059` a quantità 4 è stato **rifiutato da Mexal** con _"6001 - Il valore dello sconto supera il prezzo unitario"_, perché lo `sconto` portava lo sconto unitario moltiplicato per la quantità. **Mexal stesso ha risolto la domanda che questo record ha portato come bloccante per sei notti.** `resolveLineDiscount` non moltiplica più; rilasciato in **UAT** e in **produzione** (`MexalIntegrationTest` 59/59) e **committato su `DevMain` come `d4c2082`** alle 17:48:57 CET. 🟢 **Nessun ordine di produzione è stato coinvolto** — nessuna riga con quantità superiore a 1 e prezzo di listino era passata dall'integrazione.

🔴 **L'ordine `00016059` non è stato rinviato.** È ancora `Failed` senza numero Mexal; un documento Mexal andato a buon fine è l'unica prova end-to-end. ⚠ **E con la correzione viaggia un fallimento latente**: `MexalIntegrationTest.schedulerRegistersTheNightlyJob` fallisce dove esiste un job chiamato _"Mexal Sync - Nightly"_ — vero oggi in UAT, e vero in produzione nel momento in cui i job notturni del [#301](open-items.it.md) verranno schedulati.

### Due cambiamenti sulla migrazione, e il buco Referenti per la quarta volta

🆕 **Il caricamento in produzione guadagna un pre-caricamento.** Un caricamento completo costa _"3-4 ore"_, quindi Aurel Mrruku ha chiesto di anticipare anagrafica prodotti, account e contatti e ridurre il 12-13 novembre a solo delta — _"così io ho un buffer di qualche giorno"_. Fabrizio Paganelli depositerà un file di interfaccia aggiornato, _"versione produzione"_; ⚠ **la finestra è "mercoledì, giovedì o lunedì" e nessuna data è stata concordata.** [#310](open-items.it.md). 🟢 L'anagrafica prodotti è **stabile**; 🔴 gli account no. 🟢 La fiducia sul caricamento ordini è alta — il rischio dichiarato è la **durata, non la correttezza**.

🔴 **Il tracciato dei Referenti ha mancato la data del 2 novembre**, e Aurel Mrruku credeva che fosse arrivato finché Elena Spini non l'ha corretto in call: _"I lead li ha mandati, i referenti mancano."_ **Quarto record consecutivo.** 🔑 **E il file dei Lead consegnato il 29 ottobre non è ancora caricato in produzione** — _"però gli devo caricare in produzione adesso"_. 🆕 Nuova data: **mercoledì 4 novembre 09:00-09:30**, promessa da **Fabrizio Paganelli per un Sabatino Rinaldi assente**. 🆕🔑 **Si attende ora un secondo estratto, più recente**, in aggiunta. [#290](open-items.it.md).

### Un criterio che nessuno aveva messo per iscritto

🆕🔑 **Salesforce decide se un articolo Mexal è attivo dal `gruppo merceologico`, non dal flag `annullato` di Mexal** — in UAT e in produzione, come soluzione per il primo caricamento. Passare al flag è **un rilascio in produzione, non un'impostazione**: _"in ambiente [U]AT si fa in un minuto, in produzione quel minuto diventa 2 ore"_. 🔴 **La data la deve dare Fabrizio Paganelli**, che si è preso l'azione e ha buttato lì il **1 febbraio 2027** smentendolo come _"una data a caso"_. [#309](open-items.it.md). 🟢 Il suo timore che annullare i prodotti in Mexal bloccasse la fatturazione degli ordini Mexal aperti è risolto: in Mexal non tocca nulla.

### Licenze, risposto

🟢🔑 **Dodici licenze Salesforce in totale**, con l'allocazione fatta a schermo: **7 commerciale/tutor · 1 amministrazione · 1 marketing · 1 PL/digital = 11**, e delle due residue **una è di ROMI** come utenza di lavoro. 🔴 **La domanda supera già l'offerta** — servirebbero a Rebecca e a Giordano — **e la risposta è stata condividere le utenze**, lo schema che il [#300](open-items.it.md) ha rifiutato nella sostanza cinque giorni fa. ⚠ **Elisa Migliano ha obiettato senza ricevere risposta.**

### La build si è mossa su un ramo che nessuno ha unito

🟢 **`DevAnita30` ha guadagnato `b0e69c5`** (Anita Aga, 14:21 CET): la creazione cliente Mexal è ora racchiusa in una gestione d'errore che **registra il fallimento e lo restituisce invece di rilanciarlo** — la diagnostica che mancava il 28 ottobre ([#296](open-items.it.md)) — più un filtro di lookup su `Azienda_Precedente__c` che limita il riferimento al record type `Azienda`.

🔴 **E il permission set `Agente` è cambiato in entrambe le direzioni**: **acquisisce** l'accesso Apex a `MexalCustomerCreateService` e `AnticipayAccountService`, i due principal di credenziale esterna e la lettura su `UserExternalCredential` — quindi il click di un commerciale può ora arrivare a Mexal e ad Anticipay, cosa che **nessun incontro, mail o messaggio ha chiesto**. **Perde** la modificabilità su `Account.Agente__c`, `Opportunity.Categoria__c`, `Sottocategoria__c` e i cinque campi UTM. ⚠ Bloccare `Categoria__c` va nella direzione opposta al [#265](open-items.it.md), fermo da undici giorni. [Dettaglio](../notes/objects/The%20Agente%20permission%20set%20gained%20Mexal%20and%20Anticipay%20access.md).

🔴 **Tutto questo è su un ramo senza PR**, con `Lead_from_Zoho__c` ([#295](open-items.it.md)) ancora bloccato lì, **il giorno prima della sessione permessi con il cliente**.

### Il flusso marketing, e ciò che resta in silenzio

🟢 **La DM di gruppo marketing ha rotto il silenzio.** Fabrizio Mastracci ha _"quasi terminato"_ l'aggiornamento del suo flusso e promette **un recap scritto delle logiche che gestisce** — il primo che qualcuno abbia offerto. 🔴 **È bloccato sui dati di test**: _"Mi servono dei record puliti, anche 4-5 vanno bene"_, e la sola offerta sul tavolo sono gli **ordini di prova del 3 novembre, in produzione contro un Mexal vivo**. [#311](open-items.it.md). ⚠ Quale flusso sia non è stato detto, ed è segnato come incerto invece di indovinato.

🔴 **`#tproj-pienissimo` è di nuovo in silenzio.** 🔴 **Il gruppo dev non ha ancora risposto a nessun report notturno** — il post del 30 ottobre resta senza risposta e da allora nessuna persona ha scritto nel canale. ⚠ **Fathom non ha restituito nulla per la trentesima esecuzione.** La canvas è **invariata dal 20.08.2026, 74 giorni**.

🔴 **Zoho CRM è scaduto il 31 ottobre e nessuna fonte di questa finestra lo menziona** — tredicesima esecuzione con la domanda non posta, due giorni dopo il fatto. 🔴 **Il meccanismo di change request del [#285](open-items.it.md) non è ancora applicato a nulla**, sebbene R0 sia la prima decisione di perimetro che avrebbe potuto usarlo. ⚠ **`SAL-12` non citato per la dodicesima sessione.**

---

## 74. Aggiornamento 30/10/2026 — il guasto dietro al report di ieri non esisteva, il go-live è confermato con tutto l'import ridotto a un unico passaggio, e al progetto è stato detto che il margine è finito

`requirements-check` notturno, watermark **2026-10-29T22:00Z**, un giorno. **Due
riunioni analizzate, un punto bloccante ritirato, sette aperti.**

### Il ritiro

🟢🔑 **Il [#298](open-items.it.md) non è mai stato un guasto.** Aurel Mrruku ha
aperto a schermo l'integration log `a05MA00000GsbhJYAR` nella call interna delle
10:01: _"**Ha già fatto tutto, ha già creato l'ordine**"_ … _"ordine Wcommerce
ordinato. **Fatto il 29.**"_ Elena Spini, che l'aveva segnalato, ha accettato subito
la correzione — _"Response non era 200, non era l'errore … **Che scema.**"_

🔑 **Tre premesse del record del 29/10 erano sbagliate.** L'ordine è arrivato in
Salesforce il 29 ottobre con il suo numero e stato `Ordinato`. Il cliente **non era
nuovo**: account e contatto sono stati **creati il 20 ottobre** da
`amministrazione`, contro il racconto di Fabrizio Paganelli di aver inserito dati
tutti nuovi — _"non è vero perché [Salesforce] non ti lascia mentire"_. E gli ordini
di prova erano **quattro**, non uno.

🔴 **Il problema vero è la reperibilità.** Il cliente non riusciva a trovare i propri
ordini; Elena Spini aveva passato dieci minuti al telefono per fargli ordinare la
lista. Il rimedio indicato — **una list view WooCommerce sugli Ordini** — ⚠ **non è
realizzato e non ha un responsabile.**

🔑 **Un response body popolato è stato letto come un errore, portato al cliente come
guasto e tenuto in questi record come bloccante per un giorno. Il costo è stato un
campo non letto**, e il 29/10 l'org non è stata aperta per controllarlo.
L'accostamento al #296 che vi si appoggiava cade; `a05MA00000GqqcPYAR` è ancora da
leggere.

### Il piano, pubblicato

🟢🔑 **`#tproj-pienissimo` ha rotto un lungo silenzio con un report di stato completo
alle 15:30 CET**, ed è la fonte più densa della sweep.

|                        |                                                                                                                             |
| ---------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| Go-live per gli utenti | **16 novembre**, confermato, come proposto dal cliente                                                                      |
| Import dati finale     | 🆕 **13 novembre, un unico passaggio** — _"non più in due momenti, perché le prove in UAT sono andate bene"_                |
| Giornate a finire      | **15**, da 26 — le 10 della migrazione assorbite                                                                            |
| Red flag               | 🔴 **_"Margine finito"_** — Gianpaolo Motta, 26/10: il progetto non può assorbire altro, quindi tutto il nuovo va in Fase 2 |
| Notizie positive       | _"Nulla questa settimana."_                                                                                                 |

🆕🔑 **L'import unico è la riga che conta.** Un piano in due fasi esisteva per ridurre
il rischio del caricamento; il rischio è stato ritirato sulla base di **una sola**
prova in sandbox riuscita, tre giorni prima del go-live, con ⚠ **nessun piano di
rollback registrato** — 7.721 ordini con la loro catena, 10.806 fatture con 15.492
scadenze e 32.294 righe, il file dei Lead e un tracciato Referenti che non è
arrivato.

### Lo sconto, riportato come chiuso

🔴🔑 **Il [#287](open-items.it.md) è ora peggio che non corretto.** Dallo stesso
recap: _"Il 26/10 con Fabrizio P. e Mirko **abbiamo chiuso la logica degli sconti
verso Mexal: passano a valore sulla riga, divisi per la quantità**."_

🔑 **Quel pronunciamento è esattamente ciò che questo record dice essere il
requisito** — e **l'inverso di ciò che fa il codice**. `resolveLineDiscount`
moltiplica ancora per `Quantity`, quinta notte, dopo due rilasci in produzione.
🔴 **Riportato come _chiuso_ a tutto il gruppo di progetto, la reportistica di stato
ora nasconde il difetto.** ⚠ _"Chiuso"_ può riferirsi alla specifica e non
all'implementazione, e questa lettura è disponibile; non è disponibile una lettura in
cui l'aritmetica rilasciata sia corretta.

### I dati del cliente, corretti

🔴🔑 **Il tracciato Referenti NON è consegnato, e il record del 29/10 era errato.**
Tre fonti in un giorno: la mail di Elena Spini alle 08:16Z (_"rimaniamo in attesa del
tracciato dei referenti/contatti"_), la call interna (_"**Io ho chiesto i contatti,
lui ha mandato i lead**"_), e il recap (_"il tracciato dei Referenti non è ancora
arrivato. Lead ok"_).

🔑 Quindi `Referenti Salesforce_V2.xlsx` **non** è il deliverable, e il file dei Lead
ha soddisfatto un impegno che ROMI non aveva preso. **Ora promesso per il 2
novembre.**

### Realizzato, su un branch che nessuno ha unito

🟢🔑 **`Lead_from_Zoho__c` esiste** — Anita Aga, `0717486`, 15:10 CET, su
`DevAnita30`: una checkbox con etichetta _"Lead from Zoho"_, sulla pagina del Lead e
abilitata sui permission set `Agente` e `Full_Permission`. Si chiudono tre punti
aperti del [#295](open-items.it.md). 🔴 **È su quel branch e in nessun altro posto**,
e ⚠ **nulla lo valorizza** — un campo che ha default false e non viene mai scritto è
indistinguibile dall'assenza del campo.

🟡 **Il [#299](open-items.it.md) ha ricevuto etichette, non valori.** Le etichette dei
valori di `Anno_Solare__c` sono diventate `Anno Accademico 2026/2027/2028`; i valori
API restano `Anno Solare NNNN` e restano singoli anni solari. ⚠ **Nessuno l'ha
mostrato al cliente.**

### Sette nuovi punti, cinque da una sola call col cliente

La sessione `Connessione WooCommerce` del 30 ottobre ha inserito ordini reali
seguendoli fino a Mexal.

- 🔴 **[#302](open-items.it.md)** — WooCommerce lega gli ordini all'azienda sbagliata
  **per email**; un cliente può avere più locali con partite IVA differenti sullo
  stesso indirizzo. Concordato di usare la **partita IVA**; ⚠ nessuna modifica di
  codice nel repository.
- 🟢 **[#303](open-items.it.md)** — il plugin teneva l'ID opportunità nei cookie e
  nelle sessioni per **30 giorni** anche dopo acquisti completati. Sabatino Rinaldi
  ha rilasciato la correzione durante la call; ⚠ trenta giorni di ordini
  potenzialmente mal attribuiti non sono stati verificati.
- 🔴 **[#304](open-items.it.md)** — **nessun contratto viene generato per le vendite
  da palco**, e acquisti d'impulso da ~**20.000 euro** non possono essere bloccati in
  attesa di una firma: quindi **non è richiesta la firma digitale preventiva**, e al
  suo posto un flag di stato e una reportistica di sollecito. 🔴 **Nessuno dei due
  esiste.** Riunione dedicata il 2 novembre alle 09:30.
- 🔴 **[#305](open-items.it.md)** — **Anticipay non risponde in UAT** per dati di test
  né per **San Marino**, la giurisdizione di casa del cliente, quindi lì non è
  possibile un ciclo di test completo con cliente nuovo. Il workaround elimina
  proprio il percorso su cui il cliente segnala i guasti.
- 🔑 **[#306](open-items.it.md)** — il numero d'ordine WooCommerce deve comparire sul
  documento Mexal per il riscontro in fatturazione. **Kreosoft ha indicato il campo in
  quattro minuti: `nota` lato API.** Stimato dal cliente in mezz'ora; non sviluppato.
- 🔴 **[#307](open-items.it.md)** — i valori di partita IVA mascherati `XXXXXXXXXXX`
  del file dei Lead faranno scattare le regole di duplicazione, che verranno
  disattivate **solo per l'import**. 🔴 **Nessun passo di riattivazione esiste da
  nessuna parte.** ⚠ Anche i flag di consenso arrivano uniformemente a `true`, per
  istruzione del cliente stesso.
- 🔴 **[#308](open-items.it.md)** — **la manutenzione è stata omessa dalla stima di
  Fase 2 già inviata.** Aurel Mrruku prevede 3-4 giorni al mese e avverte che una
  giornata a retainer non si prezza come ore sparse. 🔑 **L'Andrea è Andrea Galotto.**

### Persone e risposte

🟢🔑 **Il [#300](open-items.it.md) ha risposta su entrambi i punti e l'account
condiviso è rifiutato nella sostanza** — _"Anche gli altri tutor avranno un'utenza
dedicata e profilata"_. Revisione dei permessi il 3/11 alle 14:30, Marco Montesi
perde l'admin il 4/11, formazione il 5/11 o la settimana dopo. 🔴 Licenze non
confermate, 🔴 nessuno sa quanti siano i tutor, 🔴 e una domanda è tornata al cliente.

🔴🔑 **Rexhina Hysi è fuori dal progetto a tempo pieno** — _"Regina ormai è su un
altro progetto full time"_ — lasciando **Anita Aga come unica sviluppatrice**, a
diciassette giorni dal go-live. 🔑 Una riassegnazione, non l'uscita che le esecuzioni
precedenti avevano letto. I suoi due branch restano non uniti e senza proprietario.

### Invariati

🔴 **[#212](open-items.it.md)** alla diciottesima notte, in produzione · 🔴
**[#265](open-items.it.md)** all'ottavo giorno · 🔴 **[#289](open-items.it.md)** —
oggi non è arrivata una quarta notifica di errore · 🔴 **Zoho scade domani** e nessuno
ha chiesto se esista un contratto oltre quella data, dodicesima esecuzione, con il
go-live diciassette giorni dopo · 🔴 **[#285](open-items.it.md)**, il meccanismo delle
Change Request applicato a nulla, sesto giorno · 🔴 **`DevMain` non si è mosso**;
tutto il lavoro di oggi è su `DevAnita30` senza PR · 🔴 **il gruppo dev non risponde a
un report notturno da quaranta notti**.

**Nessun requisito è stato modificato da questa esecuzione.** 🔴 **`SAL-12` è privo di
citazione per l'undicesima sessione.** La lista concorrenti di `DM-07` è invariata.
🔑 Le assenze consolidate permangono, e **se ne aggiungono cinque**: nessuna riga del
registro copre l'identità del cliente WooCommerce, la generazione dei contratti per
gli ordini WooCommerce, le note di testata Mexal, la gestione delle regole di
duplicazione in migrazione o la manutenzione di Fase 2.

## 76. Aggiornamento 03/11/2026 — l'intera catena ha girato end to end in produzione, e tutto ciò che le sta intorno si è rotto

**`requirements-check` notturno, watermark 02/11/2026T22:00Z — un solo giorno, il più denso del progetto.** Due riunioni, entrambe lavorate dalle trascrizioni complete: un test end-to-end in produzione con il cliente di **02:49:39**, la sessione più lunga che il progetto abbia, e una sessione interna ROMI di redazione da 00:36:20. Nove thread di posta, tre conversazioni Slack, e la specifica R0 è andata al cliente un giorno prima. **Diciassette nuovi item, dal #312 al #328.**

### 🟢 La catena funziona in produzione

🟢🔑 **[`[ROMI-PIENISSIMO]` - Test e2e PROD](../notes/meetings/2026-11-03%20Test%20e2e%20PROD.md)**, 09:31 CET, **02:49:39**, Aurel Mrruku, Elena Spini e Fabrizio Paganelli — che si è **collegato 25 minuti in ritardo, essendosene dimenticato**. 🔴 Sabatino Rinaldi di nuovo assente, Elisa Migliano impossibilitata.

**Fabrizio Paganelli ha guidato lui stesso dalla propria utenza**, e l'intero percorso si è completato: account → opportunità → preventivo con due tranche → PDF → invio per accettazione → **DocuSign, il connettore reale, firmato** → preventivo `Firmato` in modo asincrono → **ordine Salesforce 113** → `Mexal Integration Status = inviato` → **ordine Mexal `OC155` con gli sconti applicati correttamente** → fattura emessa, condizione di pagamento codice 20 → **nuovo cliente creato su Mexal, residenza fiscale RSM** → fattura risincronizzata su Salesforce come non pagata, con la sua scadenza.

🟢🔑 **È la prima dimostrazione dell'intero percorso Salesforce → Mexal → fattura in produzione**, e Aurel Mrruku non aveva mai testato un ordine con sconto — _"incrociamo le dita che va tutto su Mexal perché non avevo mai fatto un test con lo sconto"_. I conti tornano.

### 🔴 E quasi tutto ciò che sta intorno alla catena non ha funzionato

🔴🔑 **Anticipay va in time out in produzione** — la chiamata sulla partita IVA attende 120 secondi e non riceve nulla ([#312](open-items.it.md)). **Anticipay aveva confermato per iscritto che la produzione era pronta**: _"ha detto confermo, tutto ok, portate direttamente in produzione"_. I puntamenti sono loro, non di ROMI — _"Sono loro che danno i puntamenti"_. Fabrizio Paganelli ha chiamato Andrea in diretta; nessuna scadenza, nessun aggiornamento entro fine giornata. La sessione è proseguita senza. 🔑 **Risponde a una domanda rimasta aperta per settimane, nel modo peggiore.** 🔑 **E cos'è Anticipay è stato detto chiaramente per la prima volta**: non un controllo ma una lettura — un risultato solo per una partita IVA italiana che riesce a trovare, altrimenti _"fallisce sempre"_, **solo sul primo ordine di un account**, e un errore non blocca mai l'ordine.

🔴 **La produzione non si è potuta ripulire.** Aurel Mrruku ha cancellato circa venti record ma **gli ordini non si eliminano** — _"non hai i permessi perché abbiamo fatto in modo che non puoi cancellare gli ordini"_ — e gli account sono trattenuti dagli ordini ([#315](open-items.it.md)). Fabrizio Paganelli ha richiesto di nuovo per mail alle 14:04Z, perché non inizia la configurazione reale finché i record di test non sono rimossi.

🔴 **Le mappature di UAT non si possono spostare, ed è costato al cliente una giornata di lavoro.** L'invio del preventivo è fallito su _"mappatura mancante"_ — 🟢 il blocco ha funzionato. Ma le mappature non sono migrabili: eventi ed edizioni in produzione hanno ID diversi e **non esiste un ID esterno su cui agganciarsi** — _"Se avessi un ID esterno l'avrei fatto in 10 minuti"_ ([#320](open-items.it.md)). Fabrizio Paganelli: _"Però è un lavoro cinese. Io l'avevo detto che era una cosa che non dovevamo rifare"_, e due volte, mezzo scherzando, che avrebbe fatturato a ROMI le ore.

🔴 **Dodici minuti dopo la fine della call, la produzione ha scritto al cliente che i suoi biglietti erano pronti** — per un ordine con asset ancora in `ordinato` e biglietti che non esistono ([#313](open-items.it.md)). Elena Spini l'ha diagnosticato nella stessa ora: **l'event link era arrivato a `pronto`**. Cliccando i pulsanti si atterra sulla community con il messaggio _"Non ci sono biglietti disponibili per questo account."_ Ha promesso al cliente una risposta; non è stata data.

### 🔑 L'anagrafica prodotti, contata dall'org

In produzione sono caricati **1093 prodotti**, circa **500** con il valore che li attiva. 🔑 **Il criterio di attivazione del [#309](open-items.it.md) è ora confermato da un'ispezione reale** — Aurel Mrruku: _"sul campo, non su `annullato`, ma sull'altro"_; Fabrizio Paganelli ha fornito il nome, **`gruppo merceologico`**.

🔴🔑 **E il rischio di quell'item si è già materializzato.** Fabrizio Paganelli aveva impostato l'intera famiglia di codici `blow` sul valore sbagliato, attivandola per errore: _"Ho sbagliato io. Li ho messi a S, invece dovevo metterli a N"_ ([#327](open-items.it.md)). Correggere Mexal non basta — Aurel Mrruku deve cancellare e reinserire, perché **l'aggiornamento notturno e le integrazioni API sono deliberatamente disattivati in produzione**: _"non voglio spaccare qualcosa adesso perché dobbiamo fare dei giri completi, poi alla fine devo abilitare gli API."_ Elena Spini ha spinto per abilitarli ed è stata scavalcata. 🔑 **Quindi i flussi di sincronizzazione prodotti sono spenti per decisione, non per dimenticanza** — un'altra domanda aperta che trova risposta.

### 🆕 Quattro modifiche di layout e campi, e una vera divergenza di requisiti

🆕 **`importo netto`** — un totale di riga, quantità × prezzo netto, perché un tutor al telefono non lo vede e lo calcola _"con la macchinetta"_; `nuovo prezzo` diventa `prezzo netto` ([#316](open-items.it.md)). 🆕 **La descrizione condizioni di pagamento viene oscurata e diventa `note preventivo`, più grande** ([#317](open-items.it.md)) — Fabrizio Paganelli ha mostrato i tutor che ci scrivono piani di rateizzazione su misura, e il commento di Aurel Mrruku è stato _"E buona fortuna poi con le fatture"_. 🆕 **`data competenza` → `da data ordine` / `a data ordine`**, chiesto _"74 volte"_, concordato una volta e revocato ([#318](open-items.it.md)). 🔴 **`data invio biglietto` manca dalla pagina campagna in produzione e Aurel Mrruku non ha i permessi sul campo nemmeno lui** — _"Devo fare per forza un rilascio"_ ([#319](open-items.it.md)).

🔴🔑 **La divergenza sostanziale erano gli stati degli asset.** Fabrizio Paganelli: _"noi abbiamo tre step. Arriva l'ordine, è ordinato. Poi dopo l'ordine io lo fatturo, diventa fatturato"_ — contro una realizzazione in cui l'asset resta `ordinato` finché la fattura non è **incassata**, senza alcun `fatturato`. 🔑 **La sua preoccupazione era la reportistica, non la contabilità**: chi estrae un elenco degli asset disponibili non distingue un asset fatturato e non incassato da uno intonso. 🔑 **L'ostacolo tecnico è reale** — un asset non è una riga di fattura, più asset pendono dalla stessa riga d'ordine, quindi un legame uno a uno non esiste.

🟢 **Si è chiuso per mail nel pomeriggio, a favore di ROMI.** Aurel Mrruku è dovuto andare a un'altra call, Fabrizio Paganelli ha chiamato Rebecca, e alle 12:37 CET ha scritto: _"mi sono confrontato con Rebecca per gli stati dell'asset. **Va bene così come impostato ad oggi.**"_ **L'etichetta resta e sull'asset non si costruisce nulla** ([la decisione](../notes/decisions/Decision%20-%20asset%20states%20stay%20as%20built%20and%20the%20ordinato%20label%20is%20not%20renamed.md)). 🆕 **Ciò che sopravvive è uno stato `fatturato` a livello di ordine, guidato da Mexal e indipendente dal pagamento** ([#314](open-items.it.md)) — ⚠ **concordato sapendolo imperfetto**: si basa su tutte le righe d'ordine, quindi un ordine parzialmente fatturato non mostra nulla, e Fabrizio Paganelli l'ha detto — _"E dopo diamo un'informazione distorta lo stesso"_ — ed è stato adottato comunque.

### 🟢 Utenze, licenze e due domande chiuse

🟢 **Sette utenze agente sono state create in produzione** e quattro avevano verificato a fine call; i link scadono dopo 72 ore ([#300](open-items.it.md)). 🔴 **Si noti dove: in produzione, non in un ambiente di test**, contro l'impegno del 30/10, e nessuno ha riconciliato le due cose.

🟢🔑 **Marco Montesi è fuori da System Administrator un giorno prima** — Elena Spini gli ha scritto alle 17:20Z che la sua utenza porta ora il profilo **Agente** e che _"i campi sincronizzati con Mexal non sono più editabili manualmente da layout per preservare la coerenza dell'integrazione"_. 🔑 **È la prima evidenza che le modifiche `Agente` a livello di campo siano in un'org reale**, e la prima motivazione documentata. ⚠ **Non dice nulla sulla metà Apex** — il nuovo accesso a `MexalCustomerCreateService` e `AnticipayAccountService` che nessuna riunione ha mai chiesto.

🟢🔑 **Lo schema degli account condivisi è stato riproposto e si è spento in poche ore.** Poiché Marco Montesi non ha codice agente, la risposta in call era di fargli usare l'utenza `segreteria`, leggibile solo da Martina ed Elisa Migliano; il commento dello stesso Fabrizio Paganelli è stato _"Che casino, che casinisti che siamo"_. **Elena Spini ha obiettato e ha avuto ragione.** 🔴 Uno dei sette agenti cessa l'attività il **31 dicembre** e la licenza va riassegnata ([#324](open-items.it.md)).

🆕 **La formazione ha delle date**: **lunedì 9 e mercoledì 11 novembre, 11:30-13:00**, sessioni da un'ora e mezza, in attesa della conferma di Marco Montesi con i tutor. ⚠🔑 **Lunedì 9 novembre è il go-live tecnico e mercoledì 11 la vigilia della migrazione dati. Nessuno ha notato la sovrapposizione.**

🟢 **Due incognite di lunga data chiuse.** Il **My Domain Salesforce resta invariato** — Fabrizio Paganelli ha rifiutato la personalizzazione perché i tutor che hanno già configurato la chiave dovrebbero rigenerarla ([la decisione](../notes/decisions/Decision%20-%20the%20Salesforce%20My%20Domain%20stays%20unchanged.md)). ⚠ **Ma un dominio diverso è ancora dovuto dal cliente e nessuno sapeva dire a cosa serva** ([#323](open-items.it.md)).

### 🔑 R0 è specificato per iscritto, un giorno prima — e il documento è più stretto del lavoro

🟢🔑 **[L'analisi funzionale sul contratto post-vendita da palco](../notes/The%20stage%20sale%20contract%20functional%20analysis.md)** è andata a Fabrizio Paganelli, amministrazione e Sabatino Rinaldi alle **18:00:14Z**, contro la scadenza di mercoledì 4 novembre che il [#304](open-items.it.md) portava. **Sette requisiti funzionali, quattro open point, rilascio 18 o 19 novembre, conferma entro il 5 novembre**, e 🆕 **una nuova riunione giovedì 5 novembre 12:00-12:30** per chiudere gli open point.

🟢 **Cartaceo e informatico sono finalmente distinti**: `contratto informatico` è **il record Contratto su Salesforce**, e vale **solo per la Performance Plus** — **RF7**. 🟢🔑 **E il dubbio sul perimetro del 2 novembre è superato.** Nel **[follow-up interno](../notes/meetings/2026-11-03%20Follow-up%20Interno.md)** Aurel Mrruku ha aperto convinto che solo la Plus generi un contratto, Elena Spini l'ha contestato, e **lui ha verificato personalmente la trascrizione del 2 novembre**: _"il contratto lo vuole per tutte le vendite da palco, quindi sia per i corsi sia per la plus."_ **Quindi quotare corsi e Plus in R0 corrisponde a quanto concordato.**

🟢 **Il flag di stato ha finalmente un titolare e una data** — **OP-2**, owner **Fabrizio Paganelli**, entro il **5 novembre** — e il punto è stato girato al cliente di proposito: _"cacchio ce ne dobbiamo fare noi, ce lo dobbiamo dire loro."_

🔴🔑 **Ma la reportistica di sollecito è stata cancellata, non dimenticata.** Era nella bozza come Open Point 5 — _"Cliente che non firma … solleciti senza blocchi"_ — e **Aurel Mrruku l'ha fatta togliere**: _"toglili pure di tutto che poi là non finiamo mai."_ **Quindi la metà \"report\" della decisione del 30 ottobre è ora fuori perimetro, e al cliente non è mai stato detto che ci fosse.**

🔴 **Altri tre pezzi di perimetro sono stati discussi e lasciati fuori dal documento.** Il **controllo prodotto in RF1** — _"non tutti i prodotti che arrivano da WooCommerce devono generare un contratto"_, la cui assenza Elena Spini ha notato prima di inviare. **Due template PDF e non uno** ([#326](open-items.it.md)), confermato da Aurel Mrruku e poi cancellato perché non era mai stato posto al cliente. E la **riscrittura del trigger di ritorno DocuSign** ([#322](open-items.it.md)) con la **classificazione del bundle Plus** che richiede ([#328](open-items.it.md)).

🔴🔑 **R0 è stimato 6-7 giorni per tutto questo, e Aurel Mrruku non ci crede.** _"Ho la paura che abbiamo messo davvero poche giornate … Sai quanto mettevo per un template? **da 10 a 15 giorni**"_, _"2-3 giorni"_ con l'AI. Elena Spini: _"**E non posso chiedere più i giorni, mi sa che già m'ammazzano.**"_ 🔴 **E non ha nessuno con cui dividerlo** — _"c'ho un sacco di progetti che sono partiti adesso … e il lavoro lo devo fare io. Amen."_ ⚠ I colleghi che nomina sono trascritti come "Regina", "Ana" e "Sara" e l'attribuzione è **incerta**.

🔑 **Il problema DocuSign è il più acuto.** Oggi un trigger risolve il documento firmato su un'Opportunità e un Preventivo e porta il preventivo in `Firmata`; **un ordine non ha un Preventivo**. _"Ogni volta che ci arriva un documento da DocuSign dobbiamo capire se quel documento fa parte a un ordine oppure fa parte di una quota. E qua sarà un bagno di sangue perché non l'ho mai fatto."_ 🟢 **Un colpo di fortuna**: _"meno male che non abbiamo usato il preventivo standard"_ — l'oggetto preventivo custom è ciò che rende possibile il percorso su ordine.

⚠ **E l'affermazione sui tempi di pagamento del 2 novembre è stata ritirata.** Aurel Mrruku ha tolto dalla bozza la frase di Elisa Migliano: _"Non è detto … **Noi non ce l'abbiamo l'informazione** … lo sappiamo a mezzanotte."_ Resta la regola sugli stati ordine — la carta completa subito, **il bonifico resta in `Sospeso` fino alla conferma dell'amministrazione** — ma ROMI non dispone del dato di pagamento.

### ⚠ La Fase 2, e la governance che la deciderà

⚠ **La discrepanza 150 contro 58-78 è nota a ROMI e irrisolta.** Aurel Mrruku: _"Sai cosa faranno qua? Metteranno una media o il 58?"_ Elena Spini: _"lo scopriremo."_ **Non è una disattenzione sfuggita a tutti.**

🆕🔑 **Il percorso è stato fissato nella call e2e.** **Andrea Galotto** — ROMI, parte sales — ha detto a Elena Spini di fare un passaggio con chi segue il progetto prima di una call diretta con **Daniela**. Concordato: **prima Elena Spini e Fabrizio Paganelli rivedono la lista delle attività**, che Elena Spini dice già definita, poi **Andrea Galotto e Daniela prendono il preventivo e i numeri**. ⚠ Daniela sembra essere lato Pienissimo, dato che Fabrizio Paganelli si è impegnato a informarla — **dedotto, non accertato**.

🔴 **La voce di manutenzione è invariata.** Il 3 novembre non ne ha aggiunta una, non l'ha menzionata e non ha rivisto la cifra. **Dieci giorni alla scadenza di approvazione del 13 novembre**, e il cliente ha sentito _"quei 8 ore al mese"_ contro tre o quattro giorni al mese.

### 🔴 Cosa ha detto il cliente sullo stato delle cose

> _"rifacciamole queste test perché, come hai visto, anche oggi **mancava la metà delle robe**"_

> _"Dobbiamo secondo me **rivedere la Performance Plus, i pacchetti**, cioè sono cose importanti queste."_

🔴 **La Performance Plus e i bundle non sono stati testati affatto**, e resta dovuta un'ulteriore sessione con **Rebecca** sulle etichette degli asset e sulle logiche di fatturazione. 🆕 **La continuazione è mercoledì 4 novembre 14:30-16:00**, limitata a 90 minuti su insistenza di Aurel Mrruku; Elena Spini non è disponibile, quindi **proseguono Aurel Mrruku e Fabrizio Paganelli da soli**. 🔑 **Fabrizio Paganelli deve anche i tracciati dati domani mattina** — _"Vi devo dare tutti i tracciati dati"_ — cosa che conferma lo slot Referenti del 4 novembre 09:00-09:30.

🔴 **Ancora dovuto alla produzione da Aurel Mrruku, parole sue**: _"Mi mancano la community, le note, alcuni layout."_ 🟢 **La community l'ha portata su in giornata**; l'oggetto Note e i layout non sono rilasciati. 🔴 **La sincronizzazione completa degli ordini verso Mexal non è mai stata eseguita** — solo gli ultimi cinque giorni, e l'insieme completo richiede circa cinque ore ([#321](open-items.it.md)). 🔴 **E la nota di testata ordine del [#306](open-items.it.md) non è ancora implementata**, a quattro giorni da quando Kreosoft ha nominato il campo, pur essendone ora specificato lo scopo: la fattura deve portare il riferimento al preventivo e il numero d'ordine Mexal.

**Nessun requisito è stato modificato da questo run.** 🔴 **`SAL-12` è non citato per la tredicesima sessione.** La lista concorrenti di `DM-07` è invariata. 🔑 Le assenze storiche tengono, e **se ne aggiungono diciassette** — nessuna riga di registro copre la disponibilità di Anticipay in produzione, il gating sull'invio biglietti, gli stati della riga d'ordine, i dati di test in produzione, il layout della riga preventivo, le note preventivo, le etichette dei campi, la data di invio biglietto sulla campagna, la migrazione delle mappature tra org, la sincronizzazione ordini, l'instradamento dei documenti DocuSign, il dominio di produzione, il passaggio di licenza, le scadenze di riga d'ordine, i template di contratto, gli errori di classificazione in anagrafica, o la classificazione dei bundle Plus.

## 77. Aggiornamento 04/11/2026 — la catena è andata più avanti che mai e ha dimostrato di non avere la retromarcia

Fonti: [la sessione Continuazione Test e2e PROD del 4 novembre](../notes/meetings/2026-11-04%20Continuazione%20Test%20e2e%20PROD.md) (14:28 CET, 01:49:12, drillata dalla trascrizione completa), nove thread di posta, tre conversazioni Slack e un'ispezione in produzione dei job pianificati Mexal. Watermark 2026-11-03T22:00Z.

### 🟢🔑 La catena di produzione, divisibile

Il 3 novembre la catena è stata provata intera. Il 4 novembre è stata provata **divisibile**, che è il risultato da cui dipende davvero il modello Performance Plus.

Fabrizio Paganelli l'ha guidata di nuovo dalla propria utenza di produzione, con Elisa Migliano accanto: opportunità → preventivo (`bonifico fine mese data fattura`) → Academy 2 e Mastery al 10% → **due tranche**, una con scadenza 31/12/2026 → PDF del preventivo → invio → **firma con il connettore DocuSign reale** → ordine Salesforce `Ordinato` → **ordine Mexal `OC157`** → **una sola tranche fatturata, 4.830 €**, sconto corretto e riferimenti di fatturazione elettronica presenti → fattura rientrata in Salesforce → **incasso registrato manualmente in Mexal** → `Scadenza Fattura` `pagato` → **solo l'asset di quella tranche è arrivato a `Disponibile`**, gli altri sono rimasti in `ordinato`.

> _"Gli asset sono disponibili perché ho fatturato prima la maschera."_ — Fabrizio Paganelli
>
> _"Ah, è fatturato solo una tranche. Perfetto, perfetto. **Sta funzionando.**"_ — Aurel Mrruku

Un secondo ordine più grande (cinque Mastery, ~34.000 €) è stato poi fatturato e incassato per intero, con lo stesso esito: _"vai sugli asset per vedere se sono diventati disponibili"_ → _"Disponibili."_ → _"Una meraviglia."_

### 🟢🔑 Il [#306](open-items.it.md) è chiuso — il numero del preventivo è sul documento Mexal

La correzione ad array è andata in produzione prima della call: _"Ho avuto tanti problemi su quella nota perché la struttura che ci ha dato lui non andava bene, ma finalmente ho trovato serviva un array … prima di pranzo sono andato in produzione."_ Poi è stata letta a schermo su Mexal — _"E hai anche nota. **Vedi nota 07?**"_ → _"Ah, perfetto, perfetto"_ — e sulla fattura stampata da quell'ordine, _"Qui c'è la nota riferimento al preventivo numero del …"_, che è lo scopo di riconciliazione in fatturazione chiesto dal cliente il 30 ottobre. ⚠ La lunghezza massima di `nota` resta non registrata.

### 🔴🔑 E poi la retromarcia, che non esiste

Fabrizio Paganelli ha posto la domanda che farebbe qualunque amministrativo — _"se io mi accorgo che questo incasso l'ho registrato male, cosa facciamo noi? Eliminiamo l'incasso. Questa rata qui che l'avevo chiusa, la riapro"_ — e poi l'ha fatto a schermo. La scadenza si è riaperta. **L'asset è rimasto `Disponibile`.**

> _"se sei andato in incassato noi abbiamo fatto in modo che tu non puoi tornare mai più dietro indietro … è tutto il meccanismo che era con un path, quindi con una via sola in avanti. **Adesso dobbiamo fare in modo che anche se sei incassato tu devi poter tornare indietro se aggiorni lo scadenzario.**"_ — Aurel Mrruku

🔑 **È il ciclo bancario mensile del cliente, non un caso limite.** La Ri.Ba. parte il 20 e chiude la rata _"salvo buon fine"_; il primo del mese la banca restituisce quelle mai incassate e la rata viene riaperta — _"Facciamo in modo automatico quello che hai visto fare manualmente a me adesso."_ Quindi il comportamento mostrato una volta a mano arriverà **in blocco, automaticamente, ogni mese**.

🔴 **E il biglietto potrebbe essere già partito**: _"Tu pensi di aver aggiustato la fattura, ma è già partito il biglietto."_ Il rimedio dell'invio serale è stato respinto per il caso normale — _"i biglietti non possono essere mandati via ogni sera"_ — e nulla l'ha sostituito. 🟢 L'esposizione è limitata agli storni dentro la finestra di invio biglietti, che è vicina all'evento. Instradato in **Fase 2** per accordo, con una riunione dovuta a Elena Spini, Fabrizio Mastracci e Rebecca e **nessuna data** — [#331](open-items.it.md).

### 🔴 La mail dei biglietti è partita di nuovo, e la diagnosi si è spostata

A metà test, asset ancora in `ordinato`: _"Qui mi sono arrivati i biglietti. **Sono già arrivati.**"_ Quindi il [#313](open-items.it.md) è **riproducibile**, due giorni di fila, in produzione.

🔑 Aurel Mrruku ha spostato la diagnosi dallo stato dell'event link **al filtro del flusso di marketing** — _"Molto probabilmente sta facendo il filtro in modo sbagliato marketing e che non è disponibile"_ — su una versione _"fatto un mese e mezzo fa, penso che non l'ha aggiornato"_. ⚠ E un elemento che rafforza la tesi: la data di invio biglietto nella mappatura era stata messa deliberatamente al **31/12/27**, quindi l'invio è avvenuto fuori da qualsiasi finestra plausibile.

🔴 **ROMI non ha ancora detto nulla al cliente, trenta ore dopo averlo promesso.** Elena Spini ha chiesto ad Aurel Mrruku di scrivere al cliente; lui ha rifiutato — _"oggi no, domani faccio dei controlli"_ — e alle 18:26 ha scalato internamente a Fabrizio Mastracci, con i dettagli dovuti il 5 novembre. 🟢 I record di test puliti su cui il [#311](open-items.it.md) era bloccato **ora esistono**, creati deliberatamente proprio in questa sessione, con un test di marketing fissato per il 5 novembre.

### 🆕 Quattro richieste di sviluppo, tutte accettate in call

1. 🔑 **Le tranche diventano obbligatorie** — [#329](open-items.it.md). Un'inversione: _"avevamo detto che puoi fare anche preventivi senza tranche."_ La ragione del cliente sono i tutor, _"degli smanettoni \[che\] si dimenticano di metterci le tranche"_, e il punto di controllo è **`Genera PDF` che rifiuta se a una riga manca la data di scadenza**. Aurel Mrruku l'ha segnalato come severo e ha rimesso la scelta — _"è un po' forte … Ok, siete voi il cliente"_ — poi se n'è impegnato, e ci stava lavorando la sera stessa.
2. **La schermata di selezione prodotti** — [#330](open-items.it.md): layout orizzontale o diviso, un'icona di eliminazione presente su una sola schermata, colonne più larghe per eliminare lo scroll interno, **uno sconto totale di riga a valore**, e un pulsante rapido per creare un Locale dall'account padre. Nessuna realizzata.
3. 🟢 **L'attribuzione del [#205](open-items.it.md) è confermata.** L'importo della tranche sull'ordine l'ha chiesto il cliente stesso; Aurel Mrruku ne ha confermato la forma — _"devo fare un collegamento degli item con le tranche, devo fare una formula"_ — e l'ha deprioritizzato _"se me lo ricordi poi"_, ⚠ senza che nessuno sia stato nominato per ricordarglielo.
4. 🆕 **L'`allegato B` del PDF del preventivo non ha il campo firma** — [#336](open-items.it.md). Aurel Mrruku ha detto che non era prevista, poi che tutti i test avevano sempre avuto due firme; la contraddizione è rimasta aperta. Una revisione riga per riga è dovuta da Fabrizio Paganelli ed Elisa Migliano senza **nessuna data**, e `prezzo neto` è scritto male sul documento che arriva al cliente.

### 🔑 La migrazione si è mossa, e la risposta sui Referenti ribalta cinque giorni di record

Tre file sono arrivati per mail entro cinquanta minuti dalla call, rispetto all'elenco finale di Aurel Mrruku (_"account, ordini, contatti"_): `Account Salesforce (rev Agente).xlsx` 15:39Z, `Locali Salesforce.xlsx` 15:50Z (_"Anche questa è provvisoria"_) e `Import Ordini (versione del 2026.11.04).xlsx` 16:30Z con i fogli **TESTATA e RIGA**. ⚠ **Tutti e tre contengono dati reali di clienti; se ne registra l'esistenza e nessuno è stato aperto.**

🔑 **La risposta sui Referenti**: _"Per i Referenti considerate il file che vi abbiamo inviato l'ultima volta. La settimana prossima con Sabatino vi invieremo l'aggiornamento."_ Quindi `Referenti_V2` **è** il deliverable, contro cinque record consecutivi che davano quella metà come mancante — e 🔴 Aurel Mrruku ha risposto che non porta il codice Mexal, _"Non li posso collegare in produzione senza quel valore"_, al che il cliente ha replicato **_"Potete verificare?"_**, ancora senza risposta. 🔑 Il file ha una data per la prima volta: **27 o 28 ottobre**, vecchio di circa una settimana — [#290](open-items.it.md).

🔑 **E la regola dell'import account è finalmente a verbale** — [#332](open-items.it.md). Lo script legge solo il `codice agente`, ignora la colonna con il nome del proprietario, risolve i duplicati sull'utente Salesforce più recente e **ricade su `01`**; l'estrazione da Zoho del cliente porta codici condivisi e sbagliati, quindi **un'assegnazione errata è silenziosa, non un errore**. Si è preso la correzione; ⚠ il file corretto non è stato aperto, quindi nulla lo verifica.

🆕 **I locali senza codice Mexal non verranno caricati** — [#333](open-items.it.md), deciso per mail in trentuno minuti: _"per non rischiare di avere record zombi in produzione"_ → **_"Caricate allora solo quelli che hanno codice mexal"_**. ⚠ Nessuno sa quante righe restino fuori né che fine facciano.

🔑 **La finestra è fissata**: _"è il 12 e il 13 che noi stacchiamo tutti i bottoni e loro fanno le importazioni."_ ⚠ L'uomo del cliente è assente lunedì 9, _"full"_ il 10 e l'11, porta la migrazione di Pienissimo 360 nella stessa finestra, e l'ha detto chiaramente: _"**Non posso fare tutto da solo.**"_ 🆕 **I numeratori delle fatture vanno cambiati prima del go-live** — nessun titolare, nessuna data, in nessun altro record.

### 🔴🔑 In produzione non c'è nulla di pianificato che si tenga aggiornato da solo

Aurel Mrruku ha detto al cliente che la sincronizzazione Mexal _"li ho lasciati solo alle 3:00 di mattina"_ e ha chiesto ogni quanto dovesse girare. Sono state valutate diverse ipotesi — ogni sei ore, 07:00 per i tutor, 20:00 per chiudere la giornata, ogni due ore — il carico è stato dimensionato e scartato come rischio (_"500 ordini al giorno non succederà mai"_), e **nessuna frequenza è stata scelta**: _"adesso ci penseremo."_

🔴 **Un'ispezione in produzione la stessa mattina non ha trovato alcun `CronTrigger` `Mexal%` in Prod.** La sincronizzazione di fatture e scadenzario è andata a termine solo perché accodata a mano. 🔑 **Quindi tutti i risultati del 3 e 4 novembre vengono da una sincronizzazione lanciata a mano**, a dodici giorni dall'avvio utenti del 16 novembre, e nulla tiene aggiornati da sé fatture, scadenze, disponibilità degli asset e gli stati `Fatturato`/`Incassato` dell'ordine — [#334](open-items.it.md).

### 🔴 Anticipay, secondo giorno

_"Oggi, domani abbiamo un evento, quindi Andrea non c'è e ieri doveva preparare la cosa e non ce l'ha fatta."_ Nulla fatto, nulla pianificato, **ancora nessuna data** — [#312](open-items.it.md). 🟡 E il workaround è ormai l'assetto operativo: tutta la catena di produzione del 4 novembre ci ha girato sopra, quindi **il percorso di produzione si sta validando su una configurazione che non è quella prevista**.

### 🟢 La formazione, e una domanda senza risposta

Marco Montesi ha confermato **lunedì 9 e mercoledì 11 novembre, 11:30-13:00**, ed Elena Spini ha inviato gli inviti. 🆕 Nello stesso messaggio ha chiesto **_"Le utenze dei tutor le creo dopo il training o procedo già adesso?"_** — 🔴 senza risposta, ed è la parte sugli accessi dei tutor del [#300](open-items.it.md) che arriva al cliente per iscritto per la prima volta. ⚠ **La collisione ora è impegnata, non proposta**: il 9 è il go-live tecnico e l'11 la vigilia della migrazione, e nessuno l'ha fatto notare a nessuno.

### 🔴 Una pagina di test ha mostrato alla direzione del cliente 280.000 € di insoluti

Detto sulla linea aperta dopo l'uscita di Aurel Mrruku, tra persone di Pienissimo; ROMI non era parte della conversazione. Daniela Morgese ha fotografato una pagina di sollecito insoluti non rilasciata con ~280.000 € e ha telefonato per chiedere se fosse vero. Non lo è — _"non è assolutamente vero quel numero lì"_ — e chi l'ha costruita non ha ritrovato la cifra. Concordato: Fabrizio Paganelli spiega che è un test e Sabatino Rinaldi nasconde la sezione; ⚠ nessuna delle due azioni risulta eseguita — [#335](open-items.it.md).

### Processo e record

⚠ **Terza sessione consecutiva senza registrazione e senza documento di trascrizione separato.** La cartella Drive della riunione contiene un solo collegamento, agli appunti di Gemini, che portano la trascrizione in una seconda scheda. ⚠ Quattro affermazioni degli appunti automatici sono sbagliate e sono elencate nella nota di riunione, incluso un inesistente "FileMaker" nato da un errore di trascrizione in una frase sul campo `nota` di Mexal.

🔴 **`#tproj-pienissimo` silenzioso per il terzo sweep consecutivo.** 🟢 Il gruppo dev ha ricevuto il primo messaggio umano da giorni — l'avviso pre-deploy di Aurel Mrruku alle 10:42 CET, una conferma e nessuna risposta — ma **nessun report notturno ha mai avuto risposta**. ⚠ **Fathom non ha restituito nulla per il trentaduesimo run**, in un giorno con una call cliente registrata. Il canvas è invariato dal 20.08.2026, **76 giorni**.

**Nessun requisito è stato modificato da questo run — il registro resta v1.6.** L'obbligatorietà delle tranche del [#329](open-items.it.md) modifica un comportamento concordato ed è registrata come **candidato v1.7, deliberatamente non scritto nel registro**, che è vincolato contrattualmente e non si ristruttura a partire da una nota. 🔴 **`SAL-12` è non citato per la quattordicesima sessione.** 🔑 **Otto nuove righe si aggiungono alle assenze storiche** — nessuna riga di registro copre l'obbligatorietà delle tranche, l'ergonomia di inserimento righe preventivo, la reversibilità degli stati dopo uno storno di incasso, l'assegnazione del proprietario in import, la risoluzione del padre di un Locale, la frequenza di pianificazione delle integrazioni, le schermate di reportistica lato cliente, o il posizionamento delle firme sul documento di preventivo.

## 78. Aggiornamento 05/11/2026 — la migrazione ha risposto al cliente con i numeri, e poi lo ha escluso dall'org

Fonti: nove thread di posta (tutti i corpi letti per intero), quattro conversazioni Slack con i loro thread, il canvas Slack, tre ricerche su Drive con due letture di documenti, e il repository. Watermark 2026-11-04T22:00Z, **un giorno**. In questa giornata nessuna riunione è stata registrata o trascritta; **nessuna org è stata aperta**.

### 🟢🔑 Entrambe le liste delle eccezioni sono tornate a Pienissimo, con una motivazione per riga

Il pre-load in produzione di 8.262 Aziende, 3.918 Locali e 17.652 Referenti è riportato in [JOURNAL.md](../JOURNAL.md) nella stessa giornata. In serata entrambe le liste di esclusione sono state inviate al cliente:

| Referenti, inviati alle 18:18 CET                                            | Righe   |
| ---------------------------------------------------------------------------- | ------- |
| Inseriti, collegati all'Azienda con quel codice Mexal                        | 17.652  |
| Non inseriti — codice Mexal mancante                                         | 49.788  |
| Non inseriti — **il codice Mexal non corrisponde a nessuna Azienda in Prod** | **107** |

🆕 **I 107 sono nuovi nel verbale.** Portano un codice che non risolve nulla in produzione, un difetto diverso dall'assenza di codice, e non ha un responsabile. La lista Locali è partita alle 16:46Z come `Locali non inseriti in Salesforce.xlsx`, _"con la loro mottivazione nella prima colona"_. ⚠ Nessuno dei due allegati è stato aperto — dati reali di clienti — e nessuna delle due mail indica un conteggio nel corpo.

🔑 **La domanda del cliente del 4 novembre ha una risposta, interna.** Fabrizio Paganelli aveva insistito: _"vi avevamo già inviato un file con il codice mexal dell'account"_. Aurel Mrruku ha verificato: _"ieri ha detto che ha passato i contatti con id mexal dei account / **A me non risulta**"_, e davanti a uno screenshot, **_"no quello e id zohe"_** — l'identificativo nel file è l'id Zoho. 🔴 **Questa risposta non gli è stata inviata.** Il file è finalmente identificato: `Referenti Salesforce_V2.xlsx`, creato il 28 ottobre, **modificato il 5 novembre alle 15:28Z**; ⚠ cosa sia cambiato oggi non si sa.

🆕🔑 **Elena Spini ha portato il resto al team marketing di Pienissimo**, alle 17:29Z, a Sabatino Rinaldi e Matteo Distaso: _"per poter procedere con l'import finale effettivo, dobbiamo definire insieme come preferite gestire i contatti restanti"_ — un blocco dichiarato sull'import finale, a sette giorni dalla finestra di migrazione.

### 🔴🔑 E il cliente è stato escluso dalla produzione fino a lunedì

Mentre il caricamento girava e le chiamate API Mexal venivano disattivate, Aurel Mrruku ha fermato il lavoro del cliente in Prod — _"non deve fare test in prod oggi"_, _"produzione non e per fare test a tapetto"_, _"poi devo cancellare tutto …"_ — ed Elena Spini lo ha chiamato al telefono: **_"Fabrizio bloccato in PROD fino a lunedì"_**. 🔴 **Nulla è stato comunicato per iscritto**, e i dati che ROMI attende da lui sono dovuti il **6 novembre** — _"ci devono fornire i datti entro venerdì"_ — scadenza anch'essa in nessuna mail. La sua obiezione resta senza risposta: _"comunque prima di andare live ovviamente deve fare tutto il giro"_, _"non è testa tutto il 16"_. Vedi [#339](open-items.it.md).

⚠ Di chi fossero le _"porcherie diretamente in prod"_ **non è stabilito**: l'espressione si adatta a entrambi i Fabrizio e non viene fatta alcuna attribuzione.

### 🔴 La conversione del lead è andata in errore in produzione

Alle 08:38:04Z, nell'org live: `LeadConversionTrigger: execution of AfterUpdate caused by: System.DmlException: Operation failed due to fields being inaccessible on Sobject Opportunity`, in `LeadConversionTriggerHandler.copyConvertedFields: line 95` — l'`update` senza guardia di `Categoria__c`, `Sottocategoria__c` e dei cinque campi `UTM_*` sull'Opportunity convertita, eseguito nel contesto dell'utente. 🔑 **È la stessa classe di difetto del #286, la cui correzione è ferma su un branch non integrato dal 23 ottobre.** ⚠ Quale campo e quale utente: non stabilito. Vedi [#337](open-items.it.md).

### 🟡🔑 Il guasto sull'invio dei biglietti ha cambiato direzione

Una **regola di ingresso** del flow di produzione è stata cambiata il 4 novembre — _"prima era un campo status url … e ora `status__c`"_ — Fabrizio Mastracci ha ripetuto il test e il comportamento è esattamente quello richiesto, e ha poi proposto una terza spiegazione contro la seconda: _"Possiamo affermare al 99% che **non hanno fatto i test**"_, _"loro non si sono mai mandati biglietti"_. 🔴 **Non è conciliata con la riproduzione in riunione del 4 novembre**, e 🔴 **al cliente non è stato detto nulla — terzo giorno**. ⚠ La modifica in Prod non risulta essere a sorgente. Vedi [#313](open-items.it.md).

### 🆕🔴 Due form del sito attivi scartano il consenso marketing

Fabrizio Mastracci ha costruito i form Camerieri Venditori e Pienissimo Live e consegnano lead in Salesforce. La spunta del consenso non ha dove finire: _"in Salesforce manca il campo dove salvarla … altrimenti quella spunta non viene registrata"_. 🟢 **I campi offerti esistono** — `Consenso_Profilazione__c` e `Informativa_Privacy__c`, su Lead e Account, già riportati sull'Account in conversione — quindi il problema è la mappatura non decisa, _"quindi profilazione = marketing?"_, senza risposta. ⚠ Due risposte ROMI contraddittorie su `Interessato a` nella stessa ora, nessuna delle due a chi costruisce il form. Vedi [#340](open-items.it.md).

🔑 Nella stessa conversazione il flow `Update_Contact_Consent` è stato **disattivato deliberatamente per il caricamento massivo** con l'accordo del suo proprietario — _"sisi, non cancellarlo"_ / _"lo disattivo perche sto facendo caricamento massivo"_ — e ripristinato come versione 2 con le sue due criticità di configurazione invariate.

### 🟢🔑 Le utenze tutor esistono — prima della formazione, in UAT, e per un soffio

Marco Montesi ha scelto (_"direi di attivare adesso le utenze"_) e le sei utenze UAT sono state confermate attive alle 18:13:22Z, con link password valido 24 ore e **configurazione MFA/passkey obbligatoria al primo accesso**. 🔴 **Solo UAT: i tutor non hanno utenze di produzione**, con l'avvio operativo al 16 novembre. 🔴 La creazione ha incontrato `LICENSE_LIMIT_EXCEEDED` e altre utenze UAT sono state disattivate per fare spazio con un _"lascia la mia utenza, per il resto procedi pure"_, **senza tenerne l'elenco**; 🔑 **la produzione non è mai stata contata**. Vedi [#300](open-items.it.md), [#341](open-items.it.md).

### 🔴 Fase 2: una seconda offerta che si contraddice, e quattro punti aperti scaduti senza risposta

`Pienissimo Offerta Fase 2_V.2` è stata creata alle 11:52Z, **cinque minuti prima della call di recap delle 12:00-12:30**, e afferma tre ordinamenti dei rilasci insieme — R1 come Info Point nella fascia di sintesi, R1 come Scadenziario nelle slide di dettaglio e nella timeline, con le slide superate lasciate dentro come `RILASCIO X`. 🔑 **Il contenuto che si è spostato è il lavoro Ri.Ba., insoluti e scadenziario**, datato dicembre 2026, 15 gennaio 2027 e 12 febbraio 2027 nello stesso documento, con [#331](open-items.it.md) nominato in nessuno dei due. **L'approvazione è attesa entro il 13 novembre.** Vedi [#342](open-items.it.md).

🔴 **I quattro punti aperti di R0 avevano tutti scadenza 5 novembre e nessuno ha avuto risposta**: Elena Spini ha dovuto sollecitare — _"nel documento ci sono OP con scadenza oggi ancora da chiarire"_ — compreso OP-3, la conferma scritta che R0 è il primo rilascio di Fase 2 su cui doveva poggiare lo sviluppo dalla settimana del 9 novembre. ⚠ **La call di recap si è svolta e non ha lasciato alcun verbale** — nessun appunto, nessuna registrazione, nessuna cartella su Drive. 🟡 Un OK verbale su _"il deploy del 18"_ è promesso per la mattina del 6 novembre.

### 🆕 E il cliente non può mantenere la propria anagrafica prodotti

`Tipo Biglietto` non è modificabile da lui in Prod. Sollecitato due volte, una modifica di permessi in Prod dichiarata fatta alle 14:24 CET, e 🔴 **Elena Spini che alle 15:44 chiede ancora**, con un rifiuto per priorità. ⚠ Un'altra modifica diretta a Prod non documentata, che non risulta essere a sorgente. Vedi [#338](open-items.it.md).

### Invariati

🔴 `#tproj-pienissimo` silenzioso per il quarto sweep consecutivo · ⚠ Fathom non ha restituito nulla al trentatreesimo run consecutivo · il canvas Slack è invariato dal 20.08.2026, **77 giorni** · 🔴 [#212](open-items.it.md) invariato per la ventitreesima notte, in produzione · 🔴 [#312](open-items.it.md) Anticipay non è stato menzionato da nessuna fonte in questa finestra — terzo giorno senza data · 🔴 Zoho CRM è scaduto il 31 ottobre e nessuna fonte ne ha parlato, quindicesimo run · **il registro dei requisiti è intatto e resta v1.6**; l'obbligatorietà delle tranche resta candidata v1.7.

## 79. Aggiornamento 06/11/2026 — il cliente ha approvato le specifiche R0 di Fase 2 e ha rifiutato la frase che le rende Fase 2

Fonti: nove thread di posta (i quattro che si sono mossi letti per intero), quattro conversazioni Slack più un thread, il canvas Slack, tre ricerche Drive, tre verifiche di metadati e una lettura di documento, e il repository. Watermark 2026-11-05T22:00Z, **un giorno**. Nessuna riunione è stata registrata né trascritta in questa giornata; **nessuna org è stata aperta**.

### 🟢🔑 L'OK è arrivato, e approva le specifiche negandone la premessa

Fabrizio Paganelli, Gmail `1a1b03ba790c53c6`, **09:41:00Z**, a Elena Spini, `amministrazione@pienissimo.com` e Sabatino Rinaldi, cc Aurel Mrruku:

> _"L'unico punto sul quale non sono d'accordo è che "La richiesta è emersa nella call del 02/11/2026 e **non era prevista nel Blueprint di Fase 1**", ma questo è un altro tema_
>
> _Per il resto, **per me va bene quanto indicato nelle specifiche del documento**"_

🟢 **È la prima approvazione del cliente su un contenuto di Fase 2** — i sette requisiti funzionali dell'analisi del contratto da palco, accettati per iscritto, la mattina in cui era stata promessa.

🔴 **E l'unica frase che rifiuta è la premessa di tutta la classificazione R0.** Se la richiesta era nel Blueprint di Fase 1 è lavoro già pagato; se non lo era, è il primo rilascio di una Fase 2 che il cliente deve ancora approvare entro il 13 novembre. L'`OP-3` esiste proprio per ottenere quella conferma scritta, quindi è **risolto a metà**. `OP-1` (Aurel Mrruku, i campi sull'Ordine), `OP-2` (**suo** — lo stato firma e dove risiede il PDF firmato) e `OP-4` (data di rilascio, disponibilità ai test) sono **senza risposta**.

🔑 **ROMI ha letto la mail come una conferma e non gli ha risposto.** Elena Spini, DM 11:02:26 CET: _"Fabrizio ha confermato (a modo suo -.-)"_ → Aurel Mrruku 11:04:42 _"mi preoccupa "a modo suo""_ → lei ha rincollato la frase contestata → 11:08:00 _"che trovi la call dove lha detto..."_. ⚠ **ROMI ritiene che l'attribuzione sia documentata in una registrazione; quale call non è identificato e nessuna trascrizione è stata aperta.**

🔴 **Lo sviluppo è stato autorizzato nello stesso scambio, con una emoji.** 11:04:55 CET: _"posso iniziare coi sviluppi?"_ — risposta ✅ e nessuna parola. ⚠ Il documento è invariato dal 03/11 17:58Z e non porta alcun commento del cliente: l'approvazione sta nella mail. Vedi [#343](open-items.it.md).

### 🆕🔴 Sono arrivate sedici modifiche al flusso Sales dal cliente, e nessuna è stata triagiata

`Modifiche flussi Sales`, Drive `1y4DeVJEjd3g5vPo-LqYyczQbc0BRp9jVfVw9RJA7Yh8`, proprietà `marco.m@pienissimo.com`. **Creato il 28 ottobre alle 16:27Z**, 🔑 **condiviso con ROMI solo il 6 novembre alle 10:03Z**, e **modificato di nuovo alle 16:55Z** dello stesso giorno. Foglio `Romi`, sedici righe di `Macro` / `Attività` / `Lavorato` — e 🔴 **`Lavorato` è vuota su tutte le righe**, senza che nessuna mail, messaggio o riunione in questa finestra nomini il file.

🔑 **Le sue prime due righe sono la prima risposta scritta del cliente al [#265](open-items.it.md)**, aperto dal 19 ottobre: _"Lista voci incompleta → **lista completa già inviata** + compilazione da rendere obbligatoria"_ per `Categorie` e `Sottocategorie`. ⚠ Non dice quando né a chi sia stata inviata, e il workbook delle picklist è atteso da quindici giorni. 🆕 **La richiesta di obbligatorietà si scontra frontalmente con `b0e69c5` del 2 novembre**, che ha reso entrambe le picklist in sola lettura per `Agente`: un campo obbligatorio che il commerciale non può modificare non può essere compilato.

Il resto: la lista `Fonte` del Lead da rivedere e tradurre — la stessa che ha costretto a usare `Website` invece di `Sito` sui form pubblici ([#340](open-items.it.md)); un'anteprima del preventivo che non generi il PDF; il valore economico reso visibile in cinque punti dove si inseriscono ed elencano righe preventivo e tranche; testo, oggetto e un campo cc della mail di accettazione, più la mail di anteprima e il suo popup; e tre domande di usabilità, una delle quali chiede esattamente l'indicatore che Elena Spini il 27 ottobre gli aveva detto che le Note **non** avrebbero dato.

⚠ **Almeno tre righe sono modifiche ai requisiti, non difetti**, quindi sono candidati v1.7; ⚠ nel foglio non compare alcuna cifra di catalogo e nessuna è trascritta. ⚠ Se la lista sia rimedio di Fase 1 o scope di Fase 2 **non è dichiarato da nessuna parte** — la stessa domanda senza risposta del #343, a dieci giorni dall'avvio utenti del 16 novembre. Vedi [#344](open-items.it.md).

### 🔴 I sei tutor hanno usato l'org per la prima volta, e la prima cosa che hanno toccato non ha funzionato

Marco Montesi, Gmail `1a1b0134c558b416`, 08:56:56Z: _"sia da loro ma anche da me, che al momento della **qualifica del lead non mi fa inserire l'agente**, bloccando il proseguimento delle azioni dato che è obbligatorio"_. 🟢 Elena Spini ha indicato la causa come propria e l'ha risolta in ottanta minuti: _"**Errore mio**, avevo creato le utenze senza i codici agenti ieri sera"_.

🟢 **Non è un difetto di build** — l'agente è obbligatorio in qualifica per disegno e la lookup era vuota. 🔑 **La procedura di creazione utenze ha omesso il codice**, su utenze create la notte prima contro un tetto di licenze ([#341](open-items.it.md)) disattivando altre utenze UAT per fare spazio. 🔴 **Le utenze di produzione non esistono ancora**, lo stesso campo va impostato per l'avvio del 16 novembre, e l'elenco dei sette codici agente non è mai stato fornito ([#332](open-items.it.md)); ⚠ quali codici siano stati usati il 6 novembre non è registrato da nessuna parte. Vedi [#345](open-items.it.md).

### 🟢 Il caricamento degli ordini è stato comunicato al cliente, con i job fatture vincolati al delta del 12-13 novembre

Aurel Mrruku, Gmail `1a1b1c5d7e2462cb`, **16:51:35Z**, in allegato `Ordini non inseriti in Salesforce.xlsx` (⚠ non aperto): 8.162 ordini su 8.193, 18.006 righe, **nulla inviato a Mexal**, i 31 ordini dei 7 clienti mancanti, i 141 forzati al codice pagamento `12`, l'unica riga duplicata.

🔑 **E un impegno di sequenza che il record non aveva**: i job notturni di fatture e scadenziari saranno attivati _"solo dopo aver caricato tutti gli ordini, quindi **dopo il delta del 12-13 novembre**"_, i due flussi marketing restano spenti fino ad allora — _"non partono email nemmeno sugli ordini nuovi"_ — e gli ordini storici restano `Ordinato`. 🔴 **Sono tre giorni prima dell'avvio utenti del 16 novembre.**

⚠ **Chi ha spento i flussi è registrato in due modi**: il proprietario Fabrizio Mastracci ha acconsentito (_"sisi assolutamente, li spengo"_) e Aurel Mrruku lo ha fatto manualmente (_"da cloude no ma provo manualmente"_ → _"Done"_), mentre il journal lo attribuisce alla sessione agent. 🔴 **Le date tranche 01/01/2021 sono dati del cliente** e gli è stato detto per telefono — _"ha messo delle tranche del 1/1/2021 sui ordini dek 2026"_ — ⚠ senza alcun verbale e senza correzione promessa. Vedi [#244](open-items.it.md).

### ⚠ E il cliente ha modificato il proprio file Locali il giorno dopo aver ricevuto la lista delle eccezioni

`Locali Salesforce.xlsx` è stato **modificato alle 10:33:36Z**, un giorno dopo che la lista delle righe non caricabili gli è tornata indietro. ⚠ Cosa sia cambiato non si sa — dati di clienti, **non aperto** — e nessuna fonte annuncia una lista rivista, quindi il report delle eccezioni potrebbe già essere calcolato su un file superato. Vedi [#333](open-items.it.md).

### Invariati

🔴 `#tproj-pienissimo` silenzioso per il quinto sweep consecutivo · ⚠ Fathom non ha restituito nulla al trentaquattresimo run consecutivo · il canvas Slack è invariato dal 20.08.2026, **78 giorni** · 🔴 il report del 5 novembre del gruppo dev è **senza risposta da due giorni** · 🔴 [#337](open-items.it.md) la conversione del lead in Prod non ha un titolare e la fix del #286 su `Devmain_LeadChecks` è non integrata da quattordici giorni · 🔴 [#313](open-items.it.md) al cliente non è stato ancora detto nulla, quarto giorno · 🔴 [#312](open-items.it.md) Anticipay non menzionato da nessuna fonte, quarto giorno senza data · 🔴 Zoho CRM è scaduto il 31 ottobre e nessuna fonte ne ha parlato, sedicesimo run · 🔴 `lead-web-to-lead (2).html` ancora non aperto e non spiegato · **il registro dei requisiti è intatto e resta v1.6**; l'obbligatorietà delle tranche e ora le due picklist obbligatorie sono i candidati v1.7.

## 89. Aggiornamento 25/11/2026 — Gmail è tornata, il consenso esiste, la formazione ha delle date e una nuova migrazione è nel calendario del cliente

**`requirements-check` notturno, watermark 2026-11-24T22:00Z, un giorno — ma Gmail è stata ripristinata dopo quattro notti cieche, quindi la finestra di posta 20/11 22:00Z → 25/11 21:45Z è stata esaminata retroattivamente.**

### 🔑 Il consenso scritto esiste, ed era nascosto in un thread

Angelo Pastorelli ha risposto alla domanda di Elena Spini del 24 novembre — _"ci dai tu il consenso a fare questo deploy?"_ — il **25 novembre alle 10:47:33 CET**:

> _"**per me puoi procedere**"_

con una ✅, preceduta alle 10:47:28 da _"Scusa ho letto adesso, si eravamo rimasti così con Daniele e le ho inviato un vocale ieri"_.

🔑 **È una risposta in un thread, quindi nessuna lettura del canale poteva vederla** — il canale non ha nuovi messaggi di primo livello dal 24/11. 🟢 L'esposizione _"abbiamo toccato PROD senza consenso"_ è risolta. 🔴 **L'ok di Gianpaolo Motta non è mai stato registrato, in nessun momento** (**OI-381**).

### 🔴 Il rilascio è uscito con sei ore di ritardo rispetto al proprio impegno

| | |
| --- | --- |
| Consenso | 25/11 **10:47:33 CET** |
| Impegno assunto | _"domani entro le 12"_ |
| PR #132 unita (`56a7020`) | **18:10:26 CET** |
| Deployment `0AfSW000001NQPR0A4` completato | **18:19:59 CET** |
| Commit `006e830` "Deploy Production" (Anita Aga) | **18:26 CET** |
| Comunicato internamente | **19:40:25 CET** — _"oggi ho rilasciato in prod dashboard e report"_ |

🟢 **Il repository non ha più pull request aperte** e la prassi del merge prima della produzione è stata rispettata. 🔴 **Tutto ciò che l'item indicava come dovuto resta dovuto**: nessun test di accettazione con il cliente, nessuna decisione sulla visibilità e **il report delle tranche non è ancora schedulato, a cinque giorni dalla fine del mese** (**OI-377**, **OI-381**).

### 🟢🔑 La formazione marketing è calendarizzata, e il cliente ha risposto per iscritto

Elena Spini ha inviato le proposte il **24/11 alle 19:27 CET**, circa 4 ore dopo l'istruzione. **Sabatino Rinaldi ha risposto il 25/11 alle 11:14** — 🔑 **la prima risposta scritta e collaborativa del cliente dopo la PEC del 17 novembre** — chiedendo di spostare il 2 dicembre perché tutto lo staff marketing è in intensive. ROMI ha accettato come richiesto e ha fissato il calendario alle **19:21 CET**:

| Quando | Sessione |
| --- | --- |
| **lun 30/11 10:00-11:00** | Chiarimenti e next step — cosa manca, **e la pianificazione di una nuova migrazione** |
| **mar 1/12 10:00-11:00** | Ultimo check della soluzione finale Marketing, inclusi i tempi di reminder — **in ambiente di produzione** |
| **gio 3/12 10:30-12:00** | Formazione Marketing **Modulo 1** — segmenti e newsletter |
| **ven 4/12 10:30-12:00** | Formazione Marketing **Modulo 2** — form e landing page |

⚠ **La sessione dell'1 dicembre comporta un prerequisito lato cliente senza un responsabile indicato**: _"Dato che useremo l'ambiente di produzione, vi chiediamo di configurare prima una campagna di test con le date corrette, con la mappatura dell'edizione e i relativi prodotti associati"_, così da non alterare i dati reali. 🔴 Le date nominali del 24/11 e del 26/11 sono entrambe scadute senza erogazione, e la scaletta, il pacchetto di test del 19/11, la spiegazione della mancata partecipazione e **il registro della formazione** mancano ancora tutti (**OI-378**).

### 🆕🔴 OI-385 — una call sul perimetro e una nuova migrazione non definita

Al cliente è stato comunicato che la call del 30 novembre copre la _"pianificazione della nuova migrazione"_. 🔴 **"La nuova migrazione" compare con l'articolo determinativo e senza antecedente**: nulla dice cosa comprenda, quali dati sposti, chi l'abbia chiesta, né se sia Fase 1 o Fase 2 — e l'istruzione del 24/11 autorizza solo il contatto sulla formazione.

🔑 **L'invito in calendario nomina il vero oggetto** — **`PH: Pienissimo PERIMETRO`** — e lo scopo interno è dichiarato nel DM di gruppo marketing alle 19:27 CET: _"dobbiamo capire tutto il perimetro delle cose che mancano"_, perché _"se poi si sveglia il giorno X a dire aaaa ma c'era anche questo ora è veramente NO"_. 🔴 **Aurel Mrruku non partecipa né il 30/11 né l'1/12** — _"io non ci sono il 30 e l 1"_ — le due sessioni che secondo Elena Spini lo riguardano, senza alcun sostituto indicato.

### 🔴 Ciò che una Gmail funzionante ora dimostra assente

- 🔴 **La PEC non è in questa casella**, e non c'è nemmeno la risposta ROMI del 19 novembre. Le ricerche dal 18 al 25 novembre su `romiagency@pec.it`, `pec.it`, `raccomandata`, `legale`, `avvocato`, `art. 1454` e `messa in mora` non restituiscono nulla. **Il termine ex art. 1454 c.c. resta ignoto — quinto giorno** (**OI-375**).
- 🔴 **Scadenziario e note di credito: quinto giorno di silenzio**, ora un riscontro negativo verificato su Slack (0 risultati), Drive (nessuna attività documentale Pienissimo), Fathom (0) e una Gmail ripristinata (**OI-380**).
- 🔴 **Nessuna credenziale WEBAPI Mexal, nessuna lista eventi, nessun codice articolo solo-bundle, nessun listino** — tutti e quattro ancora dovuti per mail.

### 🟢 Due nomi, e una nuova ambiguità

🟢 **Il cognome di Daniela Morgese è finalmente attestato da una fonte primaria** — la sua voce nella rubrica di posta del cliente sul thread della formazione — dopo quattro giorni nell'elenco degli irraggiungibili; lo stesso thread attesta **Matteo Distaso**. 🔴 Quella di Rebecca riporta solo _"rebecca m"_.

⚠ **Il contatto di Angelo Pastorelli con il cliente del 24 novembre è stato un messaggio vocale, non una call** — _"le ho inviato un vocale ieri"_ — di contenuto non registrato. ⚠ E _"eravamo rimasti così con **Daniele**"_ è un nome maschile che non corrisponde a nessuno nei record, con un pronome femminile; **registrato come incerto, non risolto**.

### Invariati

🟡 La riunione interna sui report del 20/11 ha in realtà **un secondo record indipendente** — gli appunti Gemini inviati per essa, che attestano verbatim _"senza però fornire spiegazioni agli utenti"_ · 🔴 Fathom non ha restituito nulla al **quarantaquattresimo** run consecutivo · 🔴 Drive: 19 file nella finestra, **nessuno Pienissimo**, quinto giorno · 🔴 Il canvas `Link utili Pienissimo` è invariato, voce più recente **20.08.2026 — 97 giorni** · 🔴 Nessun essere umano ha mai risposto a un report notturno in `C0BQD34LLF4` · **Il registro dei requisiti resta v1.6** · **Nessuna classe di test Apex è stata scritta o proposta.**

## 88. Aggiornamento 24/11/2026 — il blocco si apre su due punti, e il rilascio attende un consenso

**`requirements-check` notturno, watermark 2026-11-23T22:00Z, un giorno.**

🔑 **`#tproj-pienissimo` ha rotto cinque giorni di silenzio, e la direzione ha
ordinato due messe in linea.** Angelo Pastorelli, **15:35:51 CET**:

> _"[Elena Spini] io direi **manda al cliente le proposte per le call di
> formazione e mettiamo live le dashboard**"_ — una reazione 👍

e alle **15:36:00**, _"**oggi la sento per i punti aperti**"_.

🟢 **Due cose si sono mosse, e soltanto due** →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md):

| Cosa si e mossa                       | Da                                                  | A                                                                                                                                                                                                                                                                                                                              |
| ------------------------------------- | --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Report e dashboard                    | **solo UAT** — _"confermo niente PROD"_, 19/11      | 🟢 **Produzione**, prevista **25/11 entro le 12** → [#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)                                                                                                                           |
| Contatto col cliente sulla formazione | 🔴 nessuno nominato da quando il PM e stato fermato | 🟢 **Elena Spini**, per nome e per iscritto → [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md), [#375](../notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md) |

🔑 **E la prima revoca dell'istruzione solo-UAT del 19 novembre**, e arriva da uno
dei due decisori e non da chi l'aveva data. ⚠ E una riga in un canale di chat:
nessuna nota di rilascio, nessun perimetro dichiarato, nessun riferimento alla
PEC o a cosa venga detto al cliente.

### 🔴 Il deploy e fissato per domani a mezzogiorno, e il consenso scritto non esiste

| Ora (CET) | Chi          | Cosa                                                                                                                                                  |
| --------- | ------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| 16:05:56  | Elena Spini  | _"[Aurel mrruku] **quando possiamo portare report/dashboard in PROD?**"_                                                                              |
| 16:14:32  | Aurel Mrruku | _"**domani entro le 12 va bene ?**"_                                                                                                                  |
| 16:15:45  | Aurel Mrruku | _"**ma non facciamo dei test con loro ? devono decidere chi deve vedere sti report ?**"_                                                              |
| 16:35:05  | Elena Spini  | _"ma penso che **per ora nessuno sta usando nulla**... ma e per portarci avanti questa cosa 'che avevamo pending'"_                                   |
| 17:18:41  | Elena Spini  | _"[Angelo Pastorelli] **ci dai tu il consenso a fare questo deploy? non vorremmo mai che qualcuno dicesse che abbiamo toccato PROD senza consenso**"_ |

🔴 **Angelo Pastorelli non ha risposto.** Verificato alle **21:45Z / 22:45 CET**:
nessuna risposta nel canale, nel thread o in alcuna conversazione raggiungibile
da questo account. **L'ok di Gianpaolo Motta non e mai stato messo agli atti.**
🔑 Il project manager chiede il consenso per iscritto _perche_ il cliente sta
contestando l'implementazione con una diffida formale.

🔴 **E al rilascio mancano ancora due cose che mancavano il 20 novembre:**

- **Il merge.** `origin/DevAnita19` e invariato ad `a25d4b3` — 27 file, +1.132 /
  -71. La **PR #132** _"Reports, Dashboards and Home Page Layout edits"_ e
  **aperta e non toccata dal 20/11 10:46**, base `46d3847`, due commit notturni
  dietro `DevMain` (`47c2d33`). **Zero commit su qualsiasi branch nella finestra.**
- **Un collaudo del cliente e un modello di visibilita.** Entrambi chiesti alle
  16:15:45, nessuno dei due risolto →
  [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).
  Cinque dashboard e nove report andranno in produzione senza requisito scritto
  del cliente, senza collaudo e senza destinatari concordati, mentre
  `Agente.permissionset` va in rilascio con loro. 🟡 La schedulazione del report
  tranche e a **sei giorni** dalla scadenza di fine mese e non e predisposta.

### 🔑 L'aggiornamento promesso per il 24 novembre e arrivato — come call non registrata

Nel group DM marketing: Aurel Mrruku alle **17:09:41**, _"non si fa la call vero
?"_ / _"il nostro follow up intendo"_; Elena Spini alle **17:11:06**, _"**ho
appena finito una call, ci colleghiamo al volo tutti?**"_; **17:11:17**, _"5
min"_.

🔴 **Nessuna registrazione, nessuna trascrizione, nessun appunto Gemini, nessun
verbale.** Fathom non ha restituito nulla per la quarantatreesima esecuzione
consecutiva e nessun documento Pienissimo e stato toccato su Drive in tutta la
giornata. ⚠ **Tre righe di chat in cui si concorda di collegarsi sono tutto il
record dell'aggiornamento atteso per quattro giorni** →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).
Il _"oggi la sento per i punti aperti"_ di Angelo Pastorelli e il **terzo
contatto direzione-direzione in cinque giorni**, contenuto non registrato.

🔴 **Quarto giorno senza una parola su scadenziario e note di credito** — le due
cose che il cliente ha effettivamente chiesto il 20 novembre. Nessuna delle due e
stimata, attribuita a Fase 1 o Fase 2, o avviata. Si sono mosse invece le
dashboard e il calendario della formazione.

### 🆕🔴 #384 — il blocco ha iniziato a costare al progetto la sua squadra

**Aurel Mrruku ha offerto Anita Aga a un altro progetto ROMI**, in un messaggio
diretto alle **15:06:00 CET**, sul presupposto esplicito che questo non ripartira:

> _"**Ho anita che in teoria se non parte pienissimo fase 2 e libera**"_

Il responsabile ricevente ha accettato in linea di principio. ⚠ L'uscita da
coprire riguarda un altro progetto e la persona non e deliberatamente nominata
agli atti. 🔴 **E l'unica persona che abbia costruito qualcosa su Pienissimo dal
19 novembre** — le cinque dashboard e i nove report sono suoi, e **la PR #132 e
sua ed e ancora aperta**, il merge da cui dipende il rilascio del 25/11. 🔴
**Nessuna fonte dice che sia stato concordato con lei, ne approvato sopra Aurel
Mrruku, nessuna data di inizio, nessuna quota del suo tempo** — e la sorte della
Fase 2 spetta ad Angelo Pastorelli e Gianpaolo Motta, che non compaiono nello
scambio. 🔑 **E la prima fonte in cui ROMI pianifica come se la Fase 2 non
dovesse avvenire** →
[#384](../notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).

### 🔴 Il 24 novembre era anche la data della formazione marketing, e non e stato consegnato nulla

Nessuna sessione, nessun calendario, nessuna mail agli atti. L'incarico dato alle
15:35 dello stesso giorno e di **proporre** le date — quindi il 24/11 e il 26/11
non valgono piu e nessuna nuova data esiste in alcuna fonte. ⚠ **La sessione del
26/11 copre i form e le landing page da cui dipende Pienissimo Live**, ed e a due
giorni con nulla di concordato →
[#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).

### Non raggiungibile in questo run

🔴 **Gmail ha rifiutato per la seconda notte consecutiva** — tre tentativi,
compresa una riconnessione tramite ricerca strumenti col nome del server, che ha
riportato su il server e ha poi rifiutato comunque la query. **La finestra posta
e ora cieca da quattro giorni** (20/11 22:00Z → 24/11 21:45Z), e con essa se le
proposte di formazione di Elena Spini siano state effettivamente inviate, la PEC
stessa e la risposta di ROMI come spedita. ⚠ **Un umano deve riautorizzare il
connettore.**

### Invariato

⚠ **Fathom nulla per la quarantatreesima esecuzione consecutiva** · la canvas
Slack invariata dal 20.08.2026, **96 giorni** · il group DM dev **0 messaggi**,
nessun umano ha mai risposto a un report notturno · **nessun file Pienissimo
toccato su Drive, quarto giorno** · 🔴 Zoho scaduto il 31 ottobre, **ventiquattresimo**
run senza una menzione · **il registro resta v1.6** — report e dashboard, note di
credito e WhatsApp sono tutti trattati come dovuti e nessuno ha un requisito ·
**aperto OI-384; il prossimo id libero e 385**.

## 87. Aggiornamento 23/11/2026 — il rilascio festivo non e avvenuto, e la decisione e stata presa in una chiamata privata

**`requirements-check` notturno, watermark 2026-11-20T22:00Z, tre giorni** —
nessun run il 21/11 e il 22/11.

🔴 **Il rilascio in produzione del 23 novembre non e avvenuto.** I report e le
dashboard accettati il 20 novembre dovevano andare in produzione lunedi 23
novembre se richiesti dagli stakeholder e approvati da Angelo Pastorelli e
Gianpaolo Motta →
[#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md).
Verificato alle 21:45Z del 23 novembre:

| Verifica                                    | Risultato                                                                         |
| ------------------------------------------- | --------------------------------------------------------------------------------- |
| Commit su qualsiasi branch dal watermark    | **Nessuno**, a parte il commit di report del 20/11 di questa procedura, `9e989b0` |
| `origin/DevAnita19`                         | **Invariato** su `a25d4b3` — 27 file, +1.132 / -71, ancora non mergiato           |
| `origin/DevMain`                            | **Invariato** su `9e989b0`; non ne contiene nulla                                 |
| La richiesta degli stakeholder              | 🔴 **Non risulta**                                                                |
| L'ok di Angelo Pastorelli / Gianpaolo Motta | 🔴 **Non risulta**                                                                |

Lo sviluppatore si e invece chiamato fuori — _"ciao, in teoria oggi sono off"_, a
Elena Spini alle **11:39 CET**. ⚠ **L'org non e stata aperta**, quindi questa e
una risposta di source control e non di produzione.

🔑 **L'unico messaggio rilevante per Pienissimo in tre giorni** e quello di
Elena Spini, nella DM di gruppo marketing alle **18:44:29 CET**:

> _"ciao ragazzi, stasera **Angelo sentiva Daniela** quindi credo che **domani vi
> daro aggiornamenti** sul da farsi"_

E **una seconda chiamata direzione-a-direzione**, la sera di lunedi 23 novembre,
dopo quella privata seguita all'incontro con il cliente del 20/11 — di nuovo
fuori dal team di progetto, di nuovo senza lasciare traccia →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).
Il piano della settimana e promesso per il **24 novembre**.

🔴 **Il blocco dura ora da quattro giorni senza data di sblocco** →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md),
e il 24 novembre e sia il giorno di apertura di **Pienissimo Live** sia la data
nominale della formazione marketing, non confermata con il cliente e senza
nessuno designato a inviarla →
[#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).
⚠ **Ne lo scadenziario ne le note di credito sono stati menzionati** in tre
giorni.

### Non raggiungibile in questo run

🔴 **Gmail non e stato esaminato.** L'autorizzazione del connettore e scaduta e
due tentativi di riconnessione sono stati rifiutati, quindi le quattro query di
posta previste non sono state eseguite, per la prima volta nella storia di questa
procedura. Il traffico via posta nella finestra e sconosciuto — compresa la PEC
del 17 novembre e la risposta di ROMI come inviata.

### Invariati

🔴 `#tproj-pienissimo` **0 messaggi**, silenzio ripreso dopo il post settimanale
del 19/11 · 🔴 il gruppo dev **0 nuovi messaggi**, nessun essere umano ha mai
risposto a un report notturno · ⚠ **Fathom non ha restituito nulla al
quarantaduesimo run consecutivo** · il canvas Slack e invariato dal 20.08.2026,
**95 giorni** · **nessun file Pienissimo modificato su Drive in tre giorni** —
l'unica trascrizione nuova e una riunione ROMI all-hands sull'AI, senza contenuto
Pienissimo · 🔴 Zoho scaduto il 31 ottobre, ventitreesimo sweep senza una
menzione · **il registro resta a v1.6** e **non e stato allocato nessun nuovo id;
il prossimo libero e ancora 384**.

## 86. Aggiornamento 20/11/2026 — ROMI ha contestato integralmente la messa in mora, e il cliente è tornato a chiedere lo scadenziario

**`requirements-check` notturno, watermark 2026-11-19T22:00Z, un giorno.**

🟢🔑 **ROMI ha risposto alla PEC il 19 novembre.** **Angelo Pastorelli**, in
qualità di _Legale Rappresentante_ di ROMI S.r.l., ha scritto a Pienissimo S.r.l.
alla cortese attenzione del suo legale rappresentante, **Sig. Giuliano Lanzetti**
→ [#379](../notes/items/OI-379%20ROMI%20replied%20to%20the%20PEC%20and%20contested%20it%20in%20full.md).

Il testo, come citato:

> _"riscontriamo la Vostra comunicazione del 17 novembre 2026, che **non
> condividiamo né nella ricostruzione dei fatti né nelle qualificazioni
> giuridiche** e che pertanto contestiamo. **Ci riserviamo di replicare nel
> dettaglio con separata comunicazione.** […] Il presente riscontro, la
> partecipazione all'incontro e **la prosecuzione delle attività non costituiscono
> acquiescenza né riconoscimento** delle contestazioni formulate. **ROMI si riserva
> ogni diritto, azione ed eccezione, anche in relazione ai corrispettivi
> contrattuali.**"_

🔑 **La postura è contestare-e-proseguire, non sospendere.** ⚠ È stato letto come
testo incollato nella group DM marketing da Elena Spini alle 09:11:03 CET del
20/11; **il documento inviato non è stato visto** e non è nella casella
consultata, come non lo è la PEC a cui risponde.

### 🔑 Tre nomi stabiliti da un solo documento

| Era                       | È                                                                                                                                                                                                                                                                                                                                              |
| ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| "Angelo"                  | **Angelo Pastorelli**, legale rappresentante di ROMI, `a.pastorelli@romicompany.com` → [la nota persona](../notes/people/Angelo%20Pastorelli%20-%20ROMI%20legal%20representative.md)                                                                                                                                                           |
| "Giancarlo"               | **Gianpaolo Motta** — il verbale del 19/11 aveva frainteso; Giancarlo Spadini è Life365, altro progetto                                                                                                                                                                                                                                        |
| il destinatario della PEC | **Sig. Giuliano Lanzetti**, legale rappresentante di Pienissimo — il che **conferma il nome di battesimo** marcato `uncertain:` da agosto, con un atto formale e non con una trascrizione Gemini. [La nota è rinominata](../notes/people/Giuliano%20Lanzetti%20-%20CEO%20of%20both%20Pienissimo%20companies.md) e i suoi sette link aggiornati |

### 🔴 L'incontro delle 14:30 si è tenuto e non ha deciso nulla

L'incontro che ROMI aveva confermato si è tenuto il **20 novembre alle 14:30
CET**, 🔑 **con Salesforce presente** — fatto nuovo su questo progetto →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).

Il racconto di Elena Spini: _"call iniziata malissimo (**Daniela NERA per aver
ricevuto la pec di risposta**) alla fine andata un po meglio"_.

🔑 **L'esito è una richiesta, non un accordo:**

> _"cosa è uscito: **vogliono ASAP lo scadenziario e le note credito**"_

**Sono entrambi perimetro di Fase 2 richiesti sotto la Fase 1**: la retromarcia
dello scadenziario era il rilascio **R1 del 14 dicembre** nella roadmap di Fase 2,
e nel registro non esiste alcun requisito sulle note di credito. È il terzo capo
della PEC reso concreto per la prima volta: non una disputa su un allegato, ma due
deliverable con nome e cognome e un "ASAP".

🔴 **E non è stato deciso nulla.** _"per ora tutti fermi perché poi **Angelo ha
chiamato in privato Daniela** e non ho più saputo nulla"_ — è seguita una
telefonata privata di cui il team non conosce il contenuto, il blocco resta su
entrambe le nuove voci, e la settimana prossima non ha un piano: _"finché non
arriva il feedback di Angelo e Gianpaolo non so come muovermi"_. ⚠ **In quella
settimana cade Pienissimo Live, 24-26 novembre.**

🔴 **L'incontro non è stato registrato.** Niente Fathom, niente trascrizione Meet,
niente appunti Gemini, nessuna minuta su Drive — su un progetto la cui difesa
dichiarata è _"abbiamo tutto registrato"_.

### 🟢 Report e dashboard esistono

Anita Aga li ha costruiti **a mano** in un giorno. Sono stati mostrati e accettati
nella [review interna delle 09:30](../notes/meetings/2026-11-20%20INTERNA%20Check%20Report.md)
→ [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).

Su `origin/DevAnita19`, **tre commit, 27 file, +1.132 / -71**:

- **Cinque dashboard** — `Lead_per_Stato`, `Pipeline_Opportunita`,
  `Valori_Ordini_per_Mese` in `Pienissimo_Dashboards`;
  `Fatture_Incassi_e_Insoluti`, `Tranche_in_Scadenza` in
  `Pienissimo_Admin_Dashboards`.
- **Sei report** in `Pienissimo_Dashboard_Reports` — esattamente i _"sei
  report"_ — più altri tre report, un tipo di report personalizzato, la Home
  (`Getting_Started_Home.flexipage`, `salesHomeTemplate`,
  `standard__LightningSales.app`) e `Agente.permissionset`.

🔑 **Questo chiude la domanda che lo sweep del 19/11 non poteva risolvere**:
`026cc33` **è** il lavoro di OI-377, e sono seguiti altri due commit.

🔴 **È il piano di rilascio il problema** →
[#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md).
Il branch **non è mergiato** e `DevMain` non ne contiene nulla; il rilascio è
previsto per **lunedì 23 novembre, giorno festivo**, da un solo sviluppatore che
lavora senza dirlo; ed è esplicitamente non accompagnato — _"senza però fornire
spiegazioni agli utenti"_, e in call _"I can do it, but I'm not going to explain
them. Nothing"_. ⚠ Scavalca inoltre l'**istruzione solo-UAT del 19/11, mai
ritirata**, ed è subordinato ad Angelo Pastorelli e Gianpaolo Motta.

⚠ **Il requisito continua a non esserci.** Lo hanno detto entrambi, a verbale:
_"we have **invented** six of them"_ e _"we can invent … report"_. 🟢 Una sola
voce è riconducibile a una richiesta del cliente — Fabrizio Paganelli sulle
fatture da saldare, ricondotta al report insoluti — come ricordo, non come
documento.

🟡 **Un impegno concreto ci viaggia sopra**: il report tranche va **schedulato
all'amministrazione prima della fine del mese** per le tranche in scadenza il mese
successivo. Basta la schedulazione standard; non è schedulato nulla; novembre
finisce fra dieci giorni.

### 🟢 Il giro in produzione è stato verificato il 16 novembre

> _"**Primo lunedì in PROD (16/11):** con Fabrizio P. ed Elisa abbiamo rifatto il
> giro **preventivo >> DocuSign >> ordine >> Mexal >> fattura >> incasso** e
> **funziona**."_

🔑 **Quindi DocuSign in produzione funziona**, dentro un ciclo completo
preventivo-incasso percorso col cliente: risponde a quattro finestre di domande →
[#373](../notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md).
⚠ **Non del tutto**: il giro provato era preventivo → DocuSign, mentre la riga
aperta riguarda l'allegato PDF dell'**ordine** rilasciato due giorni dopo, e il
trigger di ritorno sull'ordine non è ancora stato costruito.

🔑 **E un fatto nuovo dallo stesso test**: _"**Dai dati migrati non è partito
nessun biglietto**."_ ⚠ Se sia comportamento corretto — nessun ordine migrato
idoneo, o le date fine evento ancora non ripristinate — oppure un difetto,
**nessuna fonte lo dice**, e nessuno risulta incaricato di verificarlo.

### 🔴 Altre due cose in mano al cliente, e una che ROMI aveva dimenticato

- 🔴 **WhatsApp è fermo ed è lato cliente**: _"WhatsApp resta fermo: il numero è
  bloccato da Meta, lato cliente."_ ROMI la conta fra le **tre voci di chiusura
  della Fase 1**, e ⚠ **nel registro non esiste alcun requisito WhatsApp** →
  [#382](../notes/items/OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md).
- 🟡 **La formazione marketing ha delle date**: **24/11** segmenti e newsletter,
  **26/11** form e landing page — ⚠ entrambe _"da confermare con il cliente"_,
  entrambe dentro Pienissimo Live, e **nessuno è autorizzato a inviarle** →
  [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).
- 🆕 **Il dominio delle landing page.** Il cliente ha rinunciato a
  personalizzarlo — ma la cosa è stata concordata **solo con la sua
  amministrazione**, e il dominio non personalizzato compare sulle **landing page
  pubbliche e nella community**. Fabrizio Paganelli chiede che si avvisi il
  marketing, perché possano cambiare **il solo dominio delle landing page**, non
  quello Salesforce. 🟢 Il **dominio di invio email è cosa distinta, obbligatoria
  e già fatta a luglio** su indicazione del cliente stesso →
  [#383](../notes/items/OI-383%20The%20landing%20page%20domain%20must%20be%20re-raised%20with%20the%20marketing%20team.md).

### 🆕 Una V.4.1 dell'offerta contestata

`Pienissimo_Offerta_Fase_2_V_4.1.pptx` è comparsa su Drive, creata alle
**08:13:19Z** e modificata per ultimo alle **12:36:20Z da Angelo Pastorelli** —
due ore prima dell'incontro col cliente, per mano di chi ha firmato la risposta
alla PEC. La V.4 è stata toccata alle 12:35:07Z da Andrea Galotto. ⚠ **Nessuna
delle due è stata letta e nessun importo è trascritto** →
[#342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md).

### 🔑 La posizione di ROMI, per la prima volta per iscritto

> _"Per noi **tutto quello concordato per la Fase 1 è in PROD dal 16/11**."_

⚠ Con la sua stessa red flag contro: _"**Fase 1 senza data di chiusura**"_, perché
restano report e dashboard, formazione marketing e WhatsApp — e **due dei tre
dipendono dal cliente**. La red flag sul perimetro è il terzo capo della PEC in una
riga: _"il cliente si aspetta che i punti della Fase 2 siano compresi nel
contratto di fase1."_

### 🔴 Cosa resta ignoto

🔴 **La PEC resta non letta e il suo termine ex art. 1454 c.c. resta ignoto —
secondo giorno.** Altre quattro formulazioni in posta e due ricerche su Drive non
ne hanno trovato copia. **ROMI ha risposto a una messa in mora di cui questo
archivio non sa indicare la scadenza.** La replica di dettaglio che ROMI si è
riservata non è scritta. 🔴 **Fathom non ha restituito nulla per la
quarantunesima esecuzione consecutiva**, in una giornata con una call Pienissimo
registrata.

---

## 85. Aggiornamento 19/11/2026 — il cliente è andato per vie legali, e il progetto si è fermato

**`requirements-check` notturno, watermark 2026-11-18T22:00Z, un giorno.**

🔴🔑 **Pienissimo ha inviato a ROMI una PEC — notifica registrata e giuridicamente
opponibile — datata 17 novembre 2026.** Oggetto, verbatim: _"Formale contestazione
delle attività di implementazione Salesforce – **Sospensione del golive del 16
novembre 2026** – Messa in mora e diffida ad adempiere ai sensi degli artt. 1454 e
1662 c.c. – **Contestazione della cosiddetta «fase 2»**"_ →
[#375](../notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md).

È arrivata a ROMI il **18 novembre per telefono** — Gianpaolo Motta ha chiamato
Elena Spini nel suo ultimo giorno di ferie per una call urgente con Angelo e
Andrea G. — e al team di progetto il **19 novembre alle 08:00 CET**, nella DM del
gruppo marketing.

⚠ **Il documento non è stato trovato.** Non è nella casella consultata e nessuna
copia è su Drive: tutto ciò che si sa del contenuto è il resoconto di Elena Spini
nella [call interna del 19/11](../notes/meetings/2026-11-19%20INTERNA%20Check%20temi%20PEC.md),
tenuta deliberatamente su Meet perché restasse registrata. Ha rifiutato di leggere
la PEC. 🔴 **L'art. 1454 c.c. opera per termine fisso, e nessuna scadenza risulta
in alcuna fonte.**

### I capi di contestazione, come ROMI li riferisce

1. 🔴 **Report e dashboard mancanti** — e ammessi come contrattuali: _"le
   dashboard che mancano, che sono nel contratto e mancano, ok?"_ Il cliente non
   ha mai dato un requisito, _"non c'hanno dato nessun requisito"_, e il meeting
   di requisiti previsto non si è mai tenuto. L'unico requisito esistente è una
   frase di **Marco Montesi, che si è dimesso** →
   [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).
2. 🔴 **Formazione mancante**, in particolare la parte **marketing**. La risposta
   di ROMI è un calendario, non una smentita. La parte commerciale è dichiarata
   _"più di 5 giorni da 8 ore di formazione col cliente … è tutto registrato"_ a
   fronte di 20 ore contrattuali — ⚠ e **questo repository non contiene alcun
   registro della formazione** → [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md),
   [#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md).
3. 🔴 **La «fase 2» è contestata integralmente**, col suo costo aggiuntivo, sulla
   tesi che _"tutti i punti della fase due sono inclusi nel contratto"_ →
   [#342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md),
   [#343](../notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md).
   ⚠ Nessun importo trascritto.
4. ⚠ **Anche il go-live del 16 novembre è contestato**, cosa che ROMI respinge
   perché la data l'ha proposta il cliente ([#268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md)) —
   _"non puoi contestare il 16 quando io ti ho fatto il favore che il 16 andava bene?"_

### Cosa si è fermato

🔴 **La Fase 2 è ferma** — _"Quindi per ora fase due, stop."_ La roadmap a sette
rilasci fino ad aprile 2027, la retromarcia R1 del 14 dicembre e il prezzo della
manutenzione sono sospesi, non ripianificati ([#349](../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md)).

🔴 **Tutto il resto è bloccato.** Aurel Mrruku aveva già detto ad Anita Aga _"di
non toccare più niente su pianissimo"_; Elena Spini ha confermato _"il resto fermi
tutti"_. Lui aveva chiesto alle 09:12:30 CET _"devo fermarmi su questo progetto?"_
e ha avuto risposta quattro ore dopo tramite una call e una DM, mai per iscritto →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md).

🟡 **R0 resta in produzione** _"per ora"_, dopo che Elena Spini ha scritto ad
Angelo — l'unico codice di Fase 2 nell'org resta lì mentre la Fase 2 è contestata.

🔴 **La project manager di ROMI non può più parlare col cliente** — _"ormai non
posso più parlare con il cliente"_; le conferme passano da Giancarlo e Angelo, ⚠
cognomi non accertati → [#348](../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md).

### L'unica cosa autorizzata

Report su Lead e Opportunità più una dashboard in Home per gli agenti, con due
report aggiuntivi su ordini e fatture, realizzati da **Anita Aga solo in UAT** —
_"confermo niente PROD per i report/dashboard"_, _"facciamo solo UAT"_ — per una
revisione **interna** il **20/11 alle 09:30**. 🔑 Lo scopo è dichiarato:
_"così almeno nella risposta noi diciamo che abbiamo tutto."_

⚠ Dentro c'è un disaccordo di processo irrisolto: per Elena Spini i report sono
configurazione e si potrebbero fare direttamente in produzione; per Aurel Mrruku
_"anche un campo, anche una label deve passare sempre"_ da UAT e git. Il lavoro è
andato in UAT, ma la sua posizione finale era _"fai come vuoi"_: la regola poggia
sulla prassi, non su una decisione.

### 🔴 E al test marketing il cliente non si è presentato

`[ROMI-PIENISSIMO] - Test Finale Flusso MKT`, 19/11 **09:31 CET**: cinque
indirizzi Pienissimo invitati, **presenti solo Elena Spini e Fabrizio
Mastracci**, 00:14:29, chiusa dopo due minuti di attesa →
[la riunione](../notes/meetings/2026-11-19%20Test%20Finale%20Flusso%20MKT.md).

🟢 **Cosa non è stato visto:** entrambi i flussi marketing **completati** con le
landing page condivise, i record di test ripuliti e mini campagne che richiedono
solo lo spostamento della data, così che il cliente potesse testare da solo.
🔴 **L'offerta di inviare quel pacchetto di test è rimasta senza responsabile.**
⚠ Pienissimo Live è il **25 novembre**.

### Cosa si è mosso comunque

🟢 **Due righe chiuse sul foglio di modifiche del cliente** — `Categorie` e
`Sottocategorie`, da `IN LAVORAZIONE` a `SI`, **sette su diciannove ora fatte** —
modificato alle 07:30:07Z **da Elena Spini, non dal cliente**, prima modifica di
mano ROMI su quel file. ⚠ Il cliente non l'ha confermato, e la metà
"obbligatorietà" di quelle righe resta candidata v1.7 senza decisione. 🆕 La
colonna A è `Priorità` con `1` su quattro righe, e la riga 5 aggiunge ora
_"+ rinominare fonte in origine"_ — ⚠ nessuna delle due datata →
[#344](../notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md).
🔴 **Le quattro righe `IN LAVORAZIONE` sono ora interrotte a metà**, e il workbook
del 13/11 di Elena Spini — **atteso per venerdì 20 novembre** — non è mai stato
trovato, quarta finestra.

🟡 **Il formato data ha finalmente un resoconto.** Aurel Mrruku: comunicato al
cliente lunedì 16/11, _"li porto col rilascio del 18, quindi c'è traccia del 18"_,
contratto _"prima del 24"_. Una **modifica del Locale a livello di org non è
metadato**, ed è esattamente per questo che il delta di 60 file non poteva
mostrarla. ⚠ Resta un resoconto, non una verifica →
[#358](../notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md).

🟢 **La provenienza del pannello Mexal è accertata** contro una contestazione
diretta: è un **pannello di pulsanti, non una dashboard**; **l'ha chiesto Fabrizio
Paganelli** a voce il 16/11 e per iscritto lo stesso giorno; ed è passato da
**UAT a Prod** → [#370](../notes/items/OI-370%20The%20client%20cannot%20run%20the%20Mexal%20syncs%20by%20hand.md).
🔴 I due impegni collegati sono inevasi al terzo giorno e ora non hanno nessuno
che li invii.

⚠ **La project manager di ROMI non avrebbe fatto il rilascio del 18/11** — _"non
avrei fatto un rilascio così … hanno l'ennesima cosa in più"_, e _"e contestano
pure"_. La sua obiezione sui test non ha mai avuto risposta →
[#374](../notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md).

### Invariato

**Un commit nella finestra** — `026cc33`, `Reports, Dashboards and Home Page
Layout edits`, Anita Aga, 17:52:37+01:00, su **`DevAnita19`** e **non
mergiato**; `DevMain` resta a `1a46bf2`, albero pulito. 🔴 `#tproj-pienissimo`
silenzioso al **settimo** giorno · 🔴 il gruppo dev non ha **mai** risposto a un
report notturno · ⚠ **Fathom non ha restituito nulla al quarantesimo giro
consecutivo**, in un giorno con due call registrate · canvas Slack invariato dal
20.08.2026, **91 giorni** · ⚠ il registro resta alla **v1.6** · **l'org non è
stata aperta**, quindi `STATUS.md` e il mirror Notion sono **obsoleti** · 🔴 Zoho
è scaduto il 31 ottobre, non menzionato da diciotto giri · nessuna classe di test
Apex scritta o proposta.

## 84. Aggiornamento 18/11/2026 — il rilascio è andato in produzione, e al cliente è stato detto più di quanto il delta possa mostrare

**Il rilascio del 18 novembre è live. L'intero delta di `DevMain` è entrato in Pienissimo Prod con tre quick deploy, insieme ai pulsanti di sincronizzazione Mexal e alla home page degli agenti, e Pienissimo ha ricevuto la prima nota di rilascio scritta di questo progetto. Due delle cose che quella nota comunica al cliente non trovano riscontro in nulla del delta.**

### Cosa è entrato

|                      |                                                                                                                                                                                                                                                                                                                            |
| -------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Delta                | `4478915..4d18d57`, **60 file `force-app`**                                                                                                                                                                                                                                                                                |
| `0AfSW000001Malp0AC` | **13:43:49Z** — 33 componenti non Apex: `Categoria__c` e `Sottocategoria__c` su Lead e Opportunity con i loro record type, `LeadSource` con le etichette italiane, `Asset.Ordine__c`, le list view Preventivo, il compact layout Opportunity, 3 flexipage, 4 layout, 6 LWC e i permission set `Agente` e `Full_Permission` |
| `0AfSW000001Map30AC` | **13:45:39Z** — un ripristino di permission set, vedi sotto                                                                                                                                                                                                                                                                |
| `0AfSW000001MbQ90AK` | **14:23:28Z** — il bundle Mexal della home page: `MexalSyncController` con la sua nuova test class, `mexalSyncPanel`, `Getting_Started_Home`, `salesHomeTemplate`, 3 report donut, l'app Sales con l'assegnazione home per gli amministratori                                                                              |

Tutto tranne due esclusioni permanenti — il profilo `Agente` e il locale della Community, che la produzione ha già come `it` — è ora in produzione. Ogni deploy è stato verificato con un nuovo retrieve dall'org.

🟢 **La PR #131 ha mergiato `DevAnita17`** alle 14:25:29 CET, portando `DevMain` da `92899c3` a `1a46bf2`. Il campo `Ordine__c` su Asset e i formati prezzo italiani, ieri fermi e non mergiati, non lo sono più.

### 🔴 Una regressione in produzione di due minuti, causata e risolta nella stessa sessione

Il permission set `Agente` del branch ha i grant Event e Task in **sola lettura** e `standard-Event` come `Available`; la produzione li aveva **modificabili** e `DefaultOn`. Quelle voci sono state omesse dal deploy, assumendo che le voci omesse di un permission set sopravvivano. Non è così. La produzione ha perso **15 grant di campo Event/Task e il tab Event**, al terzo giorno di uso reale, e li ha riavuti alle 13:45:39Z, verificati via SOQL.

🟢 Il sorgente è stato poi allineato alla produzione — `Agente` e `Full_Permission` recuperati dalla Prod dentro `force-app` e committati in `1a46bf2` — quindi un redeploy di quei file non revoca più nulla.

### 🟢 I pulsanti Mexal erano promessi per oggi, e sono attivi

Il bundle non è entrato nel primo deploy: la validazione `0AfSW000001MafN0AS` ha superato 40/40 componenti e 176/176 test ma ha dato **74,55%** di copertura org, **65 righe sotto la soglia**, perché `MexalSyncController` aveva 211 righe allo 0%. È stata poi scritta una test class su richiesta esplicita di Aurel Mrruku — undici test, 11/11 in UAT, controller al 92% — e la validazione `0AfSW000001MbMv0AK` ha dato **186/186 al 76,36%**. ⚠ Riportato qui come stato, da istruzione permanente; lo sviluppatore ha aggiornato lui stesso [il record del rischio copertura](../notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md).

🔴 **Due impegni collegati restano non mantenuti, secondo giorno**: la documentazione promessa nella call del 16/11 e la mail a Sabatino Rinaldi con gli orari esatti dei job, perché le procedure notturne del cliente non collidano con il giro delle 05:00.

### 🔑 La prima nota di rilascio al cliente — e cosa afferma

`Rilascio 18/11/2026`, **14:40:26Z**, da Aurel Mrruku a `amministrazione@pienissimo.com`, Fabrizio Paganelli e Sabatino Rinaldi, con Elena Spini. Il suo titolo non è nemmeno nella lista modifiche:

> _"abbiamo rilasciato in produzione la Change Request (CR) per la generazione automatica dei contratti a seguito degli ordini ricevuti da WooCommerce … L'invio tramite DocuSign, come richiesto, dopo la conferma di ricezione dell'ordine da Mexal."_

🔴 **Tre cose che la mail non dice** → [OI-374](../notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md):

1. La riga dei manual step _"Configure DocuSign in Prod for the attachment of the pdf in orders"_ è stata modificata **quattordici minuti dopo** ed è **ancora vuota per la produzione** (OI-373).
2. **Il percorso di ritorno non esiste.** `force-app` contiene le classi di invio lato ordine e nessuna gestione del ritorno, invariato dal 3 novembre (OI-322). Il contratto parte e il documento firmato non ha dove tornare.
3. Il codice ha **sei giorni** — è andato in produzione il 12 novembre alle 16:19Z — e **nessun test su un ordine reale è mai stato registrato**.

⚠ Una cella vuota del tracker non prova che il passo non sia stato fatto, e chi ha scritto la mail è la persona che avrebbe fatto la configurazione. ⚠ La project manager di ROMI era **fuori ufficio**: la risposta automatica di Elena Spini a questa stessa mail, quaranta secondi dopo, indica ferie _"fino al 18/11 compreso"_.

### 🔴 Il formato data è dichiarato fatto, e nulla nel delta cambia una data

La riga 1 del recap modifiche inviato al cliente è passata a **`Già fatto`** alle 10:37:52Z, e la mail di rilascio elenca _"Formato date: aggiornato al formato italiano"_.

Il delta di 60 file non contiene **nessuna pagina Visualforce, nessun template PDF o email e nessuna modifica di formato data**. Ciò che è uscito è `Intl.NumberFormat("it-IT", EUR)` in sei bundle LWC, e il locale della Community è stato escluso dal deploy perché la produzione ha già `it`. 🔑 L'unico meccanismo per cui l'affermazione può essere vera è il **Locale a livello di org** — non è metadato, non lascia traccia nel repository, ed è la correzione che lo sviluppatore stesso aveva indicato. ⚠ **L'org non è stata aperta in questo run**, e la data in questione è sul PDF del preventivo firmato che arriva ai clienti di Pienissimo. Nessuno ha riferito di averne guardato uno da allora. → [OI-358](../notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md)

### 🟢 La documentazione si è mossa insieme al codice

- **Sette delle dodici righe** del [recap modifiche](../notes/The%20Pienissimo%20recap%20of%20open%20changes.md) riportano ora `Già fatto` — le righe 1, 2, 3, 5, 6, 7 e 8 — modificate da Anita Aga alle 10:37:52Z. È cambiata solo la colonna stato; ogni nota e ogni data sono come il 12 novembre.
- [Il tracker dei manual step](../notes/Manual%20Steps%20Pienissimo%20tracker.md) ha **cinque celle di produzione su sette compilate**, il massimo mai raggiunto: la traduzione di Lead Source si è chiusa oggi. 🟡 La cella dei job schedulati è invariata alla terza lettura, ma la sessione di deploy ha verificato in produzione che i sei job Mexal e `Quote Negotiation Aging - Daily` sono `WAITING` — quindi i job esistono, e resta aperta solo la domanda che la riga pone davvero: **con quale identità girano**.
- ⚠ Una differenza di formulazione da tenere: la mail dice _"eliminato il valore «Altri servizi»"_, mentre i metadati lo hanno **disattivato** anziché cancellarlo — che è il trattamento corretto, e non è ciò che è stato detto al cliente.

### 🔴 Il cliente non ha detto nulla, terzo giorno

Nessuna mail da Pienissimo, nessun messaggio su `#tproj-pienissimo` dal 13 novembre, nessuna modifica del cliente su Drive, nessun meeting — Fathom non ha restituito nulla per il **trentanovesimo** run consecutivo — e nulla da Kreosoft, DocuSign o Anticipay.

🟡 **Il deck della Fase 2 è stato riaperto da Andrea Galotto** alle 11:42:03Z, nove giorni dopo l'ultima modifica; Drive conserva una sola revisione, quindi cosa sia cambiato non è stabilibile, e il deck letto integralmente oggi risulta invariato su ogni elemento che il record conserva. **Otto giorni** dopo la mail di Andrea Galotto del 10 novembre non c'è ancora risposta → [OI-342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md).

🔑 L'unico racconto del silenzio viene dal lato ROMI — Aurel Mrruku a Elena Spini nella DM ROMI alle 10:38:22 CET, mentre lei rientrava in volo: _"si Lunedì abbiamo fatto dei test in prod ed è andato tutto bene. poi e arrivato **la loro direzione in ufficio** e non si sono più fatti sentire."_ ⚠ _"la loro direzione"_ non è nominata, e nulla la collega a Daniela Morgese. Elena Spini rientra il **19 novembre**.

## 83. Aggiornamento 17/11/2026 — il rilascio del 18 novembre ha preso forma in un giorno, e la modifica che il cliente aveva messo in priorità non c'è

**Un giorno dopo la partenza degli utenti, undici commit e tre pull request mergiate hanno assemblato su `DevMain` il rilascio del 18 novembre. Sei righe del recap delle modifiche inviato al cliente sono entrate nel codice. Il formato data del PDF del preventivo — la riga che il cliente aveva messo in priorità perché arriva ai suoi clienti — non è tra queste. Il cliente, dal suo lato, non ha detto nulla.**

### Cosa è stato realizzato

`DevMain` è passato da `18a106a` a `92899c3`: **52 file, +4.250 / -198 righe**, con la **PR #128** da `DevAnita16` (10:15 CET), la **PR #129** da `DevAnita_Modifications` (15:37) e la **PR #130** da `DevMain_ExperienceCloud` (15:58).

| Riga recap | Richiesta                                                | Cosa è arrivato                                                                                                                                                 | Stato                                 |
| ---------- | -------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------- |
| 1          | Formato italiano ovunque                                 | lingua del sito Community `en_US` → `it`; `Intl.NumberFormat("it-IT", EUR, 2 decimali, raggruppamento sempre)` in `quoteAcceptancePage` e `quoteManageProducts` | 🟡 solo valute e lingua               |
| 2          | Valori categoria/sottocategoria                          | `Categoria__c` / `Sottocategoria__c` su Lead e Opportunity e cinque record type                                                                                 | 🟢 fatto come richiesto               |
| 3          | Preventivo primario nella list view e nel compact layout | `Is_Primary__c` in quattro list view Preventivo, una nuova vista `mine`, `Opportunity_Awesome_Companct_Layout`                                                  | 🟢 fatto come richiesto               |
| 5          | Valori italiani della fonte lead                         | `LeadSource.standardValueSet`, 124 righe                                                                                                                        | 🟢 su `DevMain`                       |
| 6          | Oggetto Note collegato ad Account                        | `RelatedContentNoteList` su due layout, `AttachedContentNotes` sulle record page Azienda e Locale                                                               | 🟢 fatto come richiesto               |
| 7          | Ordine di riferimento nella vista Asset dell'Account     | un nuovo campo formula Ordine su Asset                                                                                                                          | 🟡 solo su `DevAnita17`, non mergiato |
| 8          | Home page e calendario per gli agenti                    | flexipage `Getting_Started_Home`, `salesHomeTemplate`, tre report a ciambella, `standard-Event` `DefaultOn` sul profilo `Agente`                                | 🟢 entrambe le metà realizzate        |

🔑 **La riga 2 è stata verificata, non data per buona.** `Altri Servizi` e `Generica` sono ancora presenti nel value set ma con `isActive: false` — il modo corretto di ritirare un valore di picklist senza orfanare i record che lo contengono. Quindi _"togliere `Altri servizi`"_ è rispettato e _"verificare `Generica`"_ è risolto nello stesso modo. `Cassa Zucchetti` è mantenuto, `Libro` aggiunto, insieme a `Corso`, `Pacchetti`, `Servizi Mktg`, `Piattaforma` e `Servizi Revenue`.

🟢 **I pulsanti di sync Mexal promessi al cliente entro il 18 novembre sono mergiati**, un giorno prima: `mexalSyncPanel` con un controller di 169 righe, 164 righe di CSS e **due spec Jest, una per il percorso non autorizzato** — quindi chi può premere i pulsanti sembra risolto nel codice e non assunto, come era rimasto in call. ⚠ `MexalSyncController.cls` è Apex nuovo per 400 righe **senza alcuna test class**; riportato come stato, non toccato.

### 🔴 Il formato data non è nel rilascio

Fabrizio Paganelli l'aveva chiesto in priorità il 16 novembre, guardando un PDF di preventivo firmato in call: _"visto che questi documenti hanno una rilevanza verso i nostri clienti, dagli la priorita, se riesci a sistemarlo anche in giornata."_ Ha accettato _"facciamolo domani mattina"_ — che era oggi.

Il delta di 52 file non contiene **nessuna pagina Visualforce, nessun template PDF, nessun template email e nessuna modifica di formato data**. È uscito il denaro e la lingua. Il rilascio è domani, e il locale a livello di org — il rimedio indicato dallo sviluppatore stesso — resta intoccato.

### 🔴 Due nuove lacune in produzione, e una che nessuno ha riverificato

[Il tracker dei manual step](../notes/Manual%20Steps%20Pienissimo%20tracker.md) è passato da cinque a sette righe alle 10:46:26Z, modificato da Anita Aga e non dalla sua proprietaria. Entrambe le nuove righe sono vuote per la produzione:

- 🆕 **Configure DocuSign in Prod for the attachment of the pdf in orders** — aperto come [OI-373](../notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md). 🔑 È il percorso **ordine**, non quello preventivo: `DocuSignOrderEnvelopeService` e `DocuSignOrderEnvelopeQueueable` sono su `DevMain` dal commit `54adb2e` del 9 novembre, quindi l'invio è scritto, la configurazione di produzione non è spuntata e il trigger di ritorno non è ancora realizzato (cfr. OI-322). Il contratto da palco va in produzione prima di Pienissimo Live, 24-26 novembre.
- 🆕 **Change the Translation of Lead Source in Italian** — i cui metadati erano stati mergiati **31 minuti prima**. Uno standard value set è deployabile, quindi cosa resti da fare a mano qui non è detto; i due record potrebbero tracciare due volte lo stesso lavoro.

⚠ **La cella dei job schedulati della riga 3 è invariata dal 12 novembre**, parola per parola, nonostante i tre scheduler Mexal siano stati rischedulati in produzione il 16 e i nuovi orari approvati per iscritto dal cliente. La cella non è stata riverificata, e lascia aperta una domanda reale: la riga chiede che i job girino **come `amministratore pienissimo`**, l'Apex schedulato gira con l'identità di chi l'ha schedulato, e nulla stabilisce quale identità porti la rischedulazione. Non si manifesterebbe come un sync fallito, ma come un sync che gira con i permessi sbagliati.

### 🔴 Il cliente è stato in silenzio, e una risposta promessa è scaduta

Da Pienissimo non è arrivato nulla in tutta la finestra — nessuna mail, nessun messaggio in `#tproj-pienissimo` (nessuno dal 13 novembre), nessuna modifica su Drive, e nulla da Kreosoft, DocuSign o Anticipay. Fathom non ha restituito nulla per la trentottesima volta consecutiva.

**La risposta di Daniela Morgese sulla Fase 2 era attesa oggi** — l'ipotesi di Elena Spini, _"sparo martedi"_ — e non è arrivata. Nessuno sollecita: ha rifiutato un sollecito scritto il 13 ed è in ferie dal 16, rientro il 19. A sette giorni dalla mail di Andrea Galotto del 10 novembre, ROMI continua a sviluppare su un documento che il cliente non ha approvato.

Restano inoltre senza risposta: la richiesta di Sabatino Rinaldi per le API di integrazione Mexal (16/11 15:54Z), il via libera di Fabrizio Mastracci sui form di Pienissimo Live, e qualsiasi esito del retest WooCommerce rinviato.

### 🟡 L'accettazione preventivo è stata ritestata, e qualcosa è andato in produzione senza spiegazione

Il sito Landing Page è stato pubblicato sulla sandbox parziale **sette volte tra le 13:51:16Z e le 14:24:26Z**, e una mail di accettazione per il preventivo `00000322`, intitolata _"Preventivo - test 11/17 2"_, è partita alle 15:29:41Z — il secondo test della giornata per sua stessa etichetta.

⚠ **Lo stesso sito è stato pubblicato in produzione alle 14:40:33Z**, da `Tech Romi` — **dieci minuti prima** del commit sul locale italiano e diciotto prima del merge della PR #130. Su un progetto con l'abitudine consolidata di modificare prima la produzione e recuperare dopo, è un indizio, ma **nulla in questa sweep stabilisce cosa contenesse quella pubblicazione**. È registrata come un timestamp, non come un rilascio.

Sono arrivate altre due conferme Salesforce non attribuibili — una modifica dei valori predefiniti di condivisione a livello org completata alle 13:46:32Z e una verifica di indirizzo email a livello org alle 16:41:26Z. **Nessuna delle due nomina l'org**, e nulla le collega a Pienissimo.

## 82. Aggiornamento 16/11/2026 — gli utenti sono partiti, la regola dell'Opportunity è stata riscritta durante il rilascio, e il primo ordine reale dello shop è fallito

`requirements-check` notturno, watermark **2026-11-12T22:00Z**, quattro giorni — la
finestra del go-live. **Due riunioni Pienissimo analizzate, entrambe da trascrizione
integrale**: la **Richiesta call urgente** del 13/11 (14:03 CET, 00:27:14, convocata dal
cliente a pranzo) e **Ultimi Check PROD** del 16/11 (09:14 CET, **02:17:59**, sei persone,
la prima mattina di uso reale). Aperti gli item **#365 → #372**; **chiusi #338, #355 e
#360**; #352 ritolato perché il suo presupposto era falso.

### L'Opportunity passa in Vinta alla prima fattura incassata, e non può tornare indietro

Il cliente ha convocato una riunione urgente alle 13:05 di venerdì 13 novembre, in pieno
rilascio finale in produzione, e l'ha aperta assumendosi la responsabilità: Sabatino
Rinaldi — _"nostra culpa perché c'è stato tra di noi non ci siamo capiti e sta roba non va
bene."_ La regola costruita era la regola specificata: Opportunity vinta quando l'ordine è
pagato per intero.

Elisa Migliano ha dato la ragione commerciale — una Performance Plus venduta su dodici
tranche mensili si chiude solo alla dodicesima, e _"questo è lato commerciale sbagliato …
non è proprio un dato corretto a livello statistico, a livello commerciale, a livello
marketing."_ La nuova regola: **Vinta alla prima fattura incassata**, esplicitamente la
prima _fattura_ e non la prima tranche, perché una fattura può contenere più tranche.
WooCommerce incluso. È stata costruita la sera stessa.

ROMI l'ha messa per iscritto entro l'ora. La mail di Elena Spini del 13/11 14:46:20Z la
definisce _"**in deroga a quanto previsto nel Blueprint**"_ e chiude con _"altrimenti
procediamo con il rilascio come descritto."_ 🔑 È la posizione formale di ROMI agli atti — e
convive male con la contestazione, ancora senza risposta, in cui il cliente sostiene che il
contratto da palco _fosse_ dentro il Blueprint.

🟢 **È stata provata end to end in produzione il 16 novembre**, su un ordine reale: un
preventivo Performance Plus con quattro tranche, firmato con DocuSign, l'ordine su Mexal,
fatturato in parte, la prima fattura incassata. Fattura e scadenza a pagato, l'ordine
correttamente **non** in `Fatturato` perché non tutto era stato fatturato, e l'Opportunity in
`Vinta`. Fabrizio Paganelli — assente dalla call che l'aveva decisa — ha riformulato lui
stesso la regola generale e l'ha avuta confermata.

🔴 **Quanto costa.** L'Opportunity non torna più indietro. Aurel Mrruku lo ha detto tre
volte: _"non c'è nessuna casistica che mi fa portare indietro l'opportunity."_ Peggio: un
ripristino manuale non è recuperabile, perché i pagamenti successivi non riattivano una
regola che scatta solo sul primo. Il caso che lo richiede — un pagamento registrato per
errore e poi stornato su Mexal — è l'esempio del cliente stesso, citato di seconda mano
mentre il suo autore era altrove. La soluzione concordata è un System Admin che corregge a
mano, con _"dei dati che non matciano con le logiche che avete implementato."_ Per
permetterlo, **il blocco sulle modifiche a ordine, righe e asset di un'Opportunity vinta è
stato allentato**. La logica sulla data fattura, che la risolverebbe davvero, è parcheggiata
su una Fase 2 non ancora approvata. Non esiste alcun runbook per l'admin.

### Tre cose si sono rotte la prima mattina

**I sync notturni Mexal erano falliti**, e la causa è nuova e non è di ROMI: Mexal fa girare
procedure notturne che buttano fuori gli utenti. Fabrizio Paganelli — _"ci sono delle
procedure che girano in notte su Mexal che **buttano fuori gli utenti** … quindi qualsiasi
procedura non funziona."_ I run dell'1:00 e delle 2:00 hanno dato HTTP 500; quello delle
3:00, i promemoria preventivi, che non chiama Mexal, è andato a buon fine. Rilanciato in
call, sono arrivati 109 articoli. I job sono poi passati a due giri al giorno, che il cliente
ha approvato per iscritto la stessa mattina come `PUNTO 5` — ⚠ chiedendo che il giro del
pomeriggio finisse alle **14:00**, mentre quello rilasciato gira dalle 13:00 alle 13:30, e
nessuno gliel'ha detto.

**La conversione lead è andata di nuovo in errore in produzione, alle 09:16:51Z**, con un
errore diverso e più ampio di quello del 5 novembre: accesso insufficiente sul record
Opportunity stesso, non solo sui suoi campi. La causa si sente nella stanza: un'utente stava
convertendo lead prima che a qualcuno fosse stato spiegato come lavorare. Marco Montesi —
_"li ho già avvisati tutti stamattina … **anche perché non sappiamo come muoverci**."_ La
sola mitigazione applicata è stata chiedere di fermarsi.

🔴 **Il primo ordine WooCommerce reale non è mai arrivato in Salesforce.** Sabatino Rinaldi
ha rivelato che il flag del plugin **non era mai stato attivato** — cinque giorni dopo che il
collegamento era stato dato per attivo — l'ha attivato durante la call, ha fatto un ordine
reale, ed è morto sul product code match. Sono stati provati tre codici articolo sostitutivi
e tutti risultavano non attivi, perché Fabrizio Paganelli aveva passato la domenica a
cambiare il gruppo merceologico su Mexal degli articoli Performance Plus perché i tutor non
li vedessero, e il sync lo traduce in prodotti inattivi. Nessuno aveva confrontato gli
articoli disattivati con quelli che lo shop vende. Il retest è stato rinviato al pomeriggio e
questo sweep non ne ha trovato traccia. **Lo shop è in produzione con un catalogo
disallineato.**

### La migrazione è completata, e i valori fittizi non sono mai stati usati

8.307 Aziende, 4.873 Locali, 17.775 Contact, **49.811 Lead**, 63 ordini inseriti e 32
eliminati, 10.969 fatture, 15.670 scadenze, **19.574 biglietti disponibili e nessuna mail
biglietto partita**. 🟢 Tutti i punti aperti del carico ordini si sono chiusi: i 28 ordini di
sei clienti sconosciuti restano fuori per scelta del cliente, la data dell'ordine 77241 è
confermata, e le 33 fatture senza cliente sono spiegate — i loro ordini 2022-23 non sono mai
stati importati, e una fattura raggiunge il cliente attraverso l'ordine.

🔑 **I valori inventati di ragione sociale e partita IVA promessi al cliente l'11 novembre
non sono mai stati scritti.** La `Partita IVA` non è obbligatoria su Lead; lo è solo
`Company`. Aurel Mrruku lo ha scoperto in apertura della call del 13/11, Elena Spini lo ha
ammesso agli atti — _"mi ha ripreso, ha detto che si può mettere anche blank, quindi è ancora
meglio"_ — e tutti e tre hanno scelto `Referente Importato` come segnaposto. ⚠ La mail che il
cliente ha formalmente approvato descrive ancora una bonifica di valori che non esisteranno
mai.

🔴 **Il consenso marketing su quelle 49.811 lead è stato deciso in due battute di una
call.** Aurel Mrruku: _"sì, li metto tutti a true"_; Sabatino Rinaldi: _"chiaro, per forza
tutti."_ Nessuna base scritta è stata chiesta né data, e 41.880 di quelle righe non
portavano alcun consenso nel file di origine.

### Metadati inseriti in produzione, mentre gli utenti lavoravano

Quattro picklist di Product2 sono state modificate dal Setup di produzione durante la call,
con lo sviluppatore che dettava il percorso: `Anno accademico`, che esisteva solo su
Campagna; `Tipo bundle`, che ha guadagnato un valore contestato da una delle persone del
cliente stesso; `Evento di origine`, che **non aveva alcun valore** e la cui dipendenza è
stata ricostruita a mano; e il permesso sul record type Bundle, concesso dal vivo. Nulla di
tutto questo è in `force-app`, e il sospetto che lo slash in `2026/27` rompa la dipendenza è
stato sollevato e lasciato cadere senza un verdetto.

### Cosa è dovuto, e quando

Il **rilascio del 18 novembre** porta la creazione del preventivo sugli ordini WooCommerce,
il formato data italiano sul PDF del preventivo che va ai clienti — che Fabrizio Paganelli ha
chiesto di prioritizzare perché _"questi documenti hanno una rilevanza verso i nostri
clienti"_ — e i pulsanti per il lancio manuale dei sync Mexal che il cliente ha chiesto per
iscritto. **L'elenco di modifiche di Elena Spini scade venerdì 20 novembre**, e ⚠ un secondo
workbook, più recente, con i punti emersi nei test tutor è stato inviato il 13 novembre e non
è nel repository.

🟢 Due commit esistono su `DevAnita16` e in nessun altro posto: un pannello di sync Mexal in
home page con `MexalSyncController.cls` (`f2a3294`) e le etichette italiane di `LeadSource`
(`13b16da`), entrambi non mergiati e non rilasciati al momento dello sweep.

### Ancora senza risposta, e ormai urgente

La Fase 2 non è stata approvata il 13 novembre, nonostante i solleciti. 🔑 Sabatino Rinaldi
ha indicato chi decide — **Daniela Morgese** — ed Elena Spini ha posto lei stessa
l'aspettativa: _"vediamo risposta entro … sparo martedì"_, cioè il 17 novembre. Nel
frattempo 🟢 l'analisi del contratto da palco **è approvata** e si sta costruendo come primo
rilascio di Fase 2, da portare in produzione **prima di Pienissimo Live, il 24-26 novembre**,
senza alcuno sviluppatore impegnato per dicembre.

E il nuovo business entra ancora in Zoho: alla squadra commerciale è stato detto di
reinserire a mano le opportunità che aveva su Zoho, i form di iscrizione a Pienissimo Live
sono pronti e testati e attendono una parola da Fabrizio Mastracci, e il campo del consenso
che quei form dovrebbero scrivere resta senza nome per la quarta finestra. 🔴 **La project
manager è in ferie dal 16 al 18 novembre**, quindi per i primi tre giorni di uso reale
l'unica presenza ROMI su questo progetto è lo sviluppatore.

## 81. Aggiornamento 12/11/2026 — la migrazione si carica domani, e il referente commerciale del cliente è dimissionario

`requirements-check` notturno, watermark **2026-11-09T22:00Z**, tre giorni. ⚠ **Un run è stato
eseguito il 10 novembre e il suo lavoro non è mai arrivato nel repository**: il commit
`17b3bc1` è stato bloccato due volte dal classifier dell'ambiente, quindi gli item
**#351 → #356 sono stati annunciati al gruppo dev ROMI su Slack e qui non sono mai esistiti.**
Sono ricostruiti in questa sezione e nel tracker dalle fonti originali, non da quel report.

**Quattro riunioni Pienissimo analizzate, tutte da trascrizione integrale**: la call Referenti
del 10/11 (14:35 CET, 00:12:27), il follow-up interno del 10/11 (16:02 CET, 00:41:42), il
**Check Pre-Import** col cliente del 12/11 (11:03 CET, **02:06:02**, cinque persone — la
sessione cliente più lunga dal 3 novembre) e la call Modifiche Marco del 12/11 (17:44 CET,
00:46:31).

### Il referente commerciale e il referente web del cliente se ne vanno entrambi

**Marco Montesi è dimissionario** e **anche Sabatino Rinaldi se ne va**, entrambi detti da
Fabrizio Paganelli nella call del 12/11 — _"Marco è di[missio]nario. **Marco Montesi**"_ e
_"**Sabatino va via**"_. ROMI l'ha appreso in riunione; la reazione di Elena Spini a verbale è
una parola. Marco Montesi è titolare di tutte e venti le richieste di modifica Sales, della
coda di lavoro in home e dell'elenco fonti lead; Sabatino Rinaldi detiene il plugin
WooCommerce, le credenziali dello shop, i due form lead pubblici e il file di migrazione Lead.
**Per nessuno dei due esiste una data di uscita, un successore o un passaggio di consegne**
(#357).

### La migrazione

Piano definitivo, carico **venerdì 13 novembre** con il weekend come riserva e tutto pronto per
**lunedì 16 novembre alle 09:00**. Il cliente ha smesso di lavorare su Zoho il 12-13 novembre e
deve reinserire a mano quei due giorni il lunedì; quegli ordini non arrivano a Mexal. Il 12
novembre sono arrivati quattro file — Account, **Referenti (67.154 righe)**, Locali con i codici
Mexal e il workbook ordini — e nessuno è stato aperto, perché tutti e quattro contengono dati
reali di clienti.

Due cambiamenti sostanziali. **Tredici ordini reali annullati su Mexal vanno prima cancellati
dalla produzione**, in un'org costruita deliberatamente perché gli ordini non si possano
cancellare: ognuno si porta dietro asset, link evento e biglietti, via script, in produzione,
alla vigilia del go-live (#360). E **il delta non è più solo in inserimento** — il cliente ha
richiesto l'aggiornamento dei 19 ordini modificati, e Aurel Mrruku ha accettato: _"Ok, vado in
modifica"_ (#310).

### La decisione sui referenti, e cosa è costata

La risposta che il #290 attendeva dal 4 novembre è arrivata per iscritto il 10 novembre ed è
stata confermata dal cliente l'11 novembre: i referenti senza codice diventano Lead standard con
`Lead from Zoho` e `Referenti Marketing` valorizzati, esposti in una list view, con la bonifica a
carico del cliente (#351). **Il #290 chiude.**

Quello che è costato è il #352. `Company` e `Partita IVA` sono obbligatori su Lead, cosa che
nessuno aveva verificato prima di inviare l'impegno — il dubbio è arrivato 33 minuti dopo la
mail. La soluzione è scrivere valori progressivi inventati in entrambi i campi per circa 50.000
record di produzione. La prima risposta di Aurel Mrruku è stata _"nop"_; è stata messa per
iscritto al cliente l'11 novembre e **approvata**. Nessuna delle due opzioni di bonifica è stata
scelta, la visibilità non ha un disegno, e le 107 righe mal codificate non sono state menzionate.

### Cosa è andato bene

**Anticipay funziona in produzione e il #312 chiude.** Un ordine WooCommerce reale nella call del
12/11 ha percorso tutta la catena — shop → Salesforce → Anticipay (verifica alle 11:40, ATECO
restituito) → Mexal — il primo percorso completo in produzione, confermato al fornitore la stessa
mattina. Nulla dice cosa sia cambiato: il fornitore aveva negato ogni problema, e la descrizione
del guasto chiesta a ROMI non è mai stata scritta, quindi l'item chiude su un risultato
funzionante e non su una diagnosi. **WooCommerce stesso è attivo**, collegato dal cliente l'11
novembre (#354), anche se lo shop accetta ancora una provincia non valida che rompe Mexal in
silenzio, ormai due volte.

**Il flusso biglietti ha ricevuto le sue due regole mancanti** — una data di invio futura non
scattava mai, e l'uscita su data fine evento era stata scritta e dimenticata. Il #230, bloccante
dal 13 ottobre, non è stato nominato per una seconda ora consecutiva di lavoro su quello stesso
flusso.

### Due buchi senza alcun meccanismo

**Un contratto interrotto non si può disfare** (#359). Un cliente che si ferma a sei tranche su
dodici lascia tranche, asset sbloccati e link evento inviati senza nulla che li annulli, e una
nota di credito richiede che i biglietti siano annullati e non solo non disponibili: _"Per il
momento non l'abbiamo previsto."_ È la stessa retromarcia mancante del #331 ma più ampia, ed è
stata parcheggiata su una lista della spesa di Fase 2 in cui non compare in nessun documento.

**Le presenze di Pienissimo Live non possono arrivare in Salesforce** (#361). I biglietti e i QR
code dell'evento del 24-26 novembre sono tutti di Zoho, il fornitore non ha costruito niente, e
~450 presenze saranno ricostruite con un incrocio manuale di ID, con il Campaign Member
abbandonato per quell'edizione.

### Quattro giorni al go-live, e la produzione non è pronta

L'org **non è mai stata impostata sull'italiano** — date in ordine americano, separatori
invertiti, nessuno spazio prima del simbolo dell'euro — trovato dai tutor in formazione e non da
un test (#358). **I profili marketing e Performance Plus non esistono** e sono previsti per la
settimana dopo l'avvio degli utenti, con il walkthrough marketing fissato al 19 novembre, prima
del profilo che gli serve (#363). **Tre job schedulati su quattro non sono schedulati** in
produzione, confermato nel tracker di ROMI e attribuito ad Aurel Mrruku (#334, #301). **Non c'è
il logo.** **Gli agenti non vedono né il calendario né alcuna pagina iniziale**, e la home non è
mai stata progettata (#364). Le licenze, almeno, non sono il vincolo: dodici, nove in uso, tre
libere (#341).

Tutte le richieste di modifica post-formazione sono state rinviate alla settimana prossima e il
cliente è stato informato la stessa sera, con
[un recap di dodici righe](../notes/The%20Pienissimo%20recap%20of%20open%20changes.md) che è la
prima risposta formale di ROMI al #344 — il cui foglio ora porta un verdetto sulla maggior parte
delle sue venti righe.

## 80. Aggiornamento 09/11/2026 — la roadmap di Fase 2 ha guadagnato un rilascio, una retromarcia e un mese, e l'unico sviluppatore ha detto che dicembre non lo può fare

`requirements-check` notturno, watermark **2026-11-06T22:00Z**, **tre giorni** —
nessun run il 07/11 o l'08/11. **Due sessioni Pienissimo sono state registrate ed
entrambe analizzate**, le prime da giorni:
[la review interna](../notes/meetings/2026-11-09%20INTERNA%20Review%20temi%20Fase%202.md)
(10:01 CET, 00:26:39, Aurel Mrruku ed Elena Spini da soli, **trascrizione
integrale**) e
[la review con il cliente](../notes/meetings/2026-11-09%20Review%20temi%20Fase%202.md)
(10:29 CET, 00:56:14). 🔴 **Della sessione con il cliente la trascrizione esiste solo
da `00:30:41`**; la prima mezz'ora è retta dal solo auto-riassunto Gemini, che in
questo progetto è già stato colto a contraddire le trascrizioni, ed è segnalata come
tale.

### 🟢🔑 Sette rilasci, accettati, fino al 12 aprile 2027

| Rilascio | Contenuto                                                     | Go-live                                         |
| -------- | ------------------------------------------------------------- | ----------------------------------------------- |
| R0       | Contratti post-vendita da palco                               | **nov 2026**, prima di Pienissimo Live 24-26/11 |
| **R1**   | **Aggiornamento scadenziario**                                | **14/12/2026**                                  |
| R2       | Annullamento e cambio nome, più l'import contatti provvisorio | **14/01/2027**, prima dell'Academy del 19/01    |
| R3       | Info Point ⇆ Salesforce                                       | **15/02/2027**                                  |
| R4       | Eventi multi-edizione e multi-giorno (Mastery)                | **08/03/2027**                                  |
| R5       | Integrazioni e notifiche (Zoho, GLS, Teachable, WhatsApp)     | **22/03/2027**                                  |
| R6       | Note di credito                                               | **12/04/2027**                                  |

**`Pienissimo Offerta Fase 2_V.4`** è comparsa alle **20:34:39Z** di quella sera,
creata da Andrea Galotto e ancora in modifica alle 21:43:06Z. 🟢 **Risolve tutto ciò
per cui era aperto
[OI-342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)**:
un solo ordinamento su fascia riassuntiva, slide di dettaglio e timeline; slide
`RILASCIO X` duplicate eliminate; lo scadenziario datato una volta sola.

🔴 **E il project plan, modificato sei ore prima, descrive ancora sei rilasci fino al
26/03**, con un significato diverso per ogni numero di rilascio e `60 - 80 + 10` gg
contro le `150 giornate` dell'offerta. 🔴 **Porta inoltre due slide di stima che si
contraddicono**, la superata non rimossa — lo stesso difetto della V.2. ⚠ **Quale dei
due documenti il cliente approvi il 13 novembre non è accertato.**

🔴 **Le `150 giornate` non si sono mosse**, benché Elena Spini avesse detto al cliente
in call che la stima _"aumenterà, non può diminuire"_ passando da cinque a sette
rilasci.

### 🟢🔑 R1 è la retromarcia, prezzata e specificata

[OI-331](../notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md),
la cosa irrisolta più grande della sessione di produzione del 4 novembre, è ora lo
scope di R1 messo per iscritto: controllo notturno delle rate su Mexal e 🔑 _"**Rata
non più pagata: l'asset torna da Disponibile a Ordinato**. Nessun ingresso senza
incasso registrato"_, con _"**Incassi registrati per errore**"_ — questo punto alla
lettera — tra i casi coperti, e _"**Nessuna email**: aggiornamento dello stato del
record"_.

🟢 **Il cliente ha anticipato l'analisi tecnica di dettaglio a prima di giovedì
12 novembre** e Aurel Mrruku ha chiesto di partire subito. 🔴 **Ma la questione delle
mail resta senza risposta**: la sua obiezione — _"se sono inviate le comunicazioni
come faremo?"_ — è stata girata a Rebecca Marmo, che non era in nessuna delle due
call
([OI-350](../notes/items/OI-350%20The%20R2%20date%20and%20the%20ticket%20email%20timing%20conditions%20need%20Rebecca.md)).
⚠ Il cliente ritiene il lavoro _"super facile"_.

### 🔴🔑 Nessuno è impegnato a costruirlo

Aurel Mrruku, internamente, quattro giorni prima che al cliente si chieda di firmare:

> _"**Ti dico già che non lo posso fare dicembre.**"_ · _"devo iniziare per forza su
> **un altro progetto che è enorme** … non ho le risorse a disposizione"_ · Rexhina
> Hysi, Sara Aga e Anita Aga tutte impegnate altrove · assente **dal 17 al
> 22 dicembre** · _"**Non facciamo la fase due, Elena, basta, consegniamo fase
> uno.**"_

La risposta di Elena Spini è stata _"dovrò capire con Giampaolo"_ e ⚠ **nulla
registra che lo abbia fatto**; il planning tecnico settimanale ROMI dello stesso
pomeriggio è stato verificato e non contiene alcuna discussione di staffing su
Pienissimo →
[OI-349](../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md).

### 🟢🔑 La manutenzione è prezzata, il supporto di Fase 1 no

🟢 **Entrambi i documenti hanno ora una voce di manutenzione** — l'offerta una slide
intera, _"COPERTURA **10 giornate, da R0 a R6**"_, rendicontata a ogni SAL e con le
attività oltre le dieci giornate quotate a parte; il plan una riga `Maintenance`,
_"2 giorni al mese (fino ad aprile)"_, `10` gg, con la riga trasversale per rilascio
alzata da `7 - 9` a `9 - 11`. 🔑 **Entrambe le cifre sono state concordate nella
mezz'ora interna di quella mattina.**
[OI-308](../notes/items/OI-308%20Fase%202%20maintenance%20was%20left%20out%20of%20the%20estimate.md)
si chiude come omissione.

🔴 **Resta sotto il minimo dichiarato da Aurel Mrruku, si ferma ad aprile e resta
diverso da quanto ha sentito il cliente** (_"8 ore al mese"_, non corretto).
⚠ **Se le dieci giornate siano dentro o fuori le `150` non è mai detto.**

🆕🔴 **E il supporto di Fase 1 dopo l'avvio utenti del 16 novembre non ha una cifra in
nessun documento** — Elena Spini: _"qua non l'aveva più messo … E lo dobbiamo
mettere. **Non gliel'ho detto, alla fine non l'ha promesso**"_ →
[OI-348](../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md).
🔑 Aurel Mrruku ha detto al cliente lo stesso giorno che la manutenzione di
produzione ha priorità sullo sviluppo di Fase 2.

### 🆕🔑 Il contratto deve essere firmato dal legale rappresentante

Nuovo scope su R0, che è già in sviluppo: _"il contratto lo deve firmare **il legale
rappresentante dell'account** … **mi informo anche meglio con l'avvocato**"_. I campi
che lo identificano potrebbero non essere mai stati costruiti; Aurel Mrruku ha
proposto il meccanismo del contatto principale già esistente ed entrambi hanno
rinviato a una verifica congiunta →
[OI-346](../notes/items/OI-346%20The%20contract%20must%20be%20signed%20by%20the%20account%20legal%20representative.md).
🟢 **La parte ragione sociale è già risolta** dal codice azienda precedente
sull'Account, verificato a schermo. 🔑 Si sovrappone all'`OP-2` aperto.

### 🔑 Le carte di ROMI contraddicono la posizione di ROMI sul Blueprint

🟢 **`#tproj-pienissimo` ha rotto un silenzio di cinque sweep** con un report di stato
completo alle 09:00:06 CET: go-live **16/11 invariato**, delta finale dei dati
**12-13/11**, **12 giornate a finire**, e una red flag: se il contratto da palco non è
in produzione prima di Pienissimo Live, le vendite da palco restano senza contratto
automatico.

🔴 **E data il requisito del contratto da palco al 30 ottobre** — _"Contratti da
palco: nuovo requisito emerso il 30/10"_ — mentre l'analisi funzionale contestata dal
cliente dice che la richiesta _"è emersa nella call del 02/11/2026"_. ⚠ Questo non
risolve se fosse previsto nel Blueprint di Fase 1, **ma toglie la versione facile
della risposta di ROMI**, la registrazione che Aurel Mrruku proponeva di trovare
([OI-343](../notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)).
🔴 **Quarto giorno senza risposta al cliente**, mentre R0 è in costruzione e ha appena
acquisito un requisito di firma.

### 🟡 La lista di modifiche Sales si è mossa, e anche la posizione di ROMI

🔑 **Lo stesso report di stato porta la prima regola di triage**: _"**le modifiche di
layout e di campi le facciamo in Fase 1, il resto va in una Fase 2 successiva**"_.
🟡 **E il foglio è cresciuto** — intervallo ora `A1:D19`, **diciassette righe**, la
riga `Task` prima vuota compilata, una nuova richiesta sul valore di riga del
preventivo, una quarta colonna con **`CR`** e **quattro righe marcate** (`SI`, `SI`,
`SI`, `TBD`). 🔴 **Tredici su diciassette restano vuote**, nessuna riga è assegnata a
un lato della regola, e ⚠ **chi le ha marcate non è accertato** →
[OI-344](../notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md).

### 🔴 Anticipay si è mosso, e in peggio

Andrea Parmeggiani, sollecitato da Fabrizio Paganelli: 🔴 _"**Avevo già verificato che
non avevo rilevato problemi**"_ — così Fabrizio Paganelli ha chiesto ad **Aurel
Mrruku** di specificare cosa non funziona, e ⚠ nulla mostra una sua risposta.
🆕 **Due alert in sandbox lo stesso giorno con HTTP 404**, un modo di fallire diverso
dal timeout di produzione. 🔑 **Il timeout del QR scanner che ricordava Elena Spini
era di Anticipay**, ed entrambi i sistemi sono dello stesso fornitore. 🟢 Fabrizio
Paganelli è andato da lui di persona dopo la call; ⚠ nessun esito compare da nessuna
parte. 🔴 **Settimo giorno, ancora senza data**
([OI-312](../notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md)).

### 🔴 La risposta sui Referenti esiste e non si riesce a raggiungerla

Sabatino Rinaldi ha scritto a Elena Spini **su WhatsApp venerdì** che una soluzione è
stata decisa con Daniela Morgese — _"la mail che gli ho chiesto di inviarmi non è
arrivata, quindi **non so ancora cosa vogliano**"_. **49.788 righe senza codice Mexal
e 107 non abbinate** sono in attesa, il delta è il **12-13/11**, ed è il terzo record
consecutivo in cui si deve una risposta scritta
([OI-290](../notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md)).

### 🆕 Due cose minori

- **Salesforce ha segnalato una login SOAP API non supportata** sull'org di
  produzione, risolta in 73 secondi a memoria invece che con un'ispezione, e con la
  data limite dell'avviso mai registrata →
  [OI-347](../notes/items/OI-347%20Salesforce%20flagged%20an%20unsupported%20SOAP%20API%20login%20in%20the%20production%20org.md).
- 🟢 **Il flusso di richiesta conferma biglietto è documentato dal suo autore** — tre
  condizioni di avvio, cinque di arresto e un tetto di quindici mail, con la cadenza
  tenuta nei campi Wait Interval per campagna →
  [il flusso](../notes/flows/The%20ticket%20confirmation%20request%20flow.md). ⚠🔴 **È anche
  il flusso che [OI-230](../notes/items/OI-230%20The%20ticket%20confirmation%20request%20flow%20queries%20a%20relationship%20name%20as%20a%20field.md)
  porta come bloccante dal 13 ottobre**, per una query che non può riuscire — la
  descrizione non menziona alcun difetto e **non è prova di una correzione**, e i
  flussi tornano attivi al delta del 12-13/11. ⚠ Le landing page promesse la stessa
  mattina non sono comparse.

### Invariato

🔴 Il gruppo dev non ha avuto **nessun messaggio umano per il terzo giorno** e nessun
report notturno ha mai ricevuto risposta · ⚠ **Fathom non ha restituito nulla per il
trentacinquesimo run consecutivo**, in un giorno con due call registrate · il canvas
Slack è invariato dal 20.08.2026, **81 giorni** · 🔴
[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
**invariato da ventisei notti**, ora con un rimedio datato 14/12 e nessuno sviluppatore
dietro · 🔴 **Zoho è scaduto il 31 ottobre e nessuna fonte lo menziona da diciassette
sweep**, mentre l'R5 dell'offerta si impegna a integrare Zoho a marzo 2027 · ⚠ il
registro resta a **v1.6** · ⚠ **nessuna registrazione né trascrizione esiste per la
formazione commerciale 11:30-13:00** dello stesso giorno.

## 2026-11-13 - Campi consenso Lead in produzione

**13/11, perimetro finale verificato in produzione dopo la correzione dell utente:** entrambi i campi consenso sono true su tutti i **49.818 Lead non convertiti**, con **5.917 aggiornamenti netti** e nessun valore false residuo in questa popolazione. Tutti i **4 Lead convertiti conservano i valori originali**; i 3 inizialmente modificati sono stati ripristinati dal backup. Restano tutti i **4.617 opt-out email**; i campi di opt-out email e fax non sono cambiati. Il flow dei consensi Lead e rimasto attivo; la creazione di Opt-In Marketing a valle non e stata verificata.

[OI-351 source](../notes/items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).

## Aggiornamento 25/11/2026 - rilascio report validato e bloccato dal limite delle dashboard dinamiche

PR #132 integrata in DevMain al commit `56a7020`, verificato localmente il 25 novembre. L utente ha richiesto esplicitamente il rilascio in produzione e indicato Amministrazione Pienissimo per le due dashboard amministrative. Pacchetto: cinque dashboard, dieci report (nove del branch piu il report Lead mancante), tre tipi di report personalizzati, quattro cartelle, Home/template, navigazione e accesso report per gli agenti. I tre report a ciambella gia presenti coincidono con produzione e sono esclusi. Due tipi di report e il report Lead sono dipendenze recuperate da UAT, assenti da Git. Le configurazioni di produzione sono mantenute aggiungendo soltanto le modifiche di reporting. Due destinatari UAT non hanno un account attivo corrispondente in produzione: nessun accesso sostitutivo e stato assegnato. Il filtro ridondante del report Lead su tutti i tipi di record e stato normalizzato nel candidato, includendo i sette Lead senza tipo di record. Validazione check-only `0AfSW000001NQE90AO`: 24 componenti su 26 validi, due errori dovuti al limite delle dashboard dinamiche e al riferimento Home conseguente. Non e un rilascio parziale. Produzione ha quattro dashboard dinamiche esistenti e le tre nuove richiedono almeno sette posti. L utente chiede lo stesso comportamento di UAT: nessuna conversione delle nuove dashboard a utente fisso. Serve capacita aggiuntiva oppure una decisione esplicita sulle dashboard esistenti. Nessun deployment effettivo, modifica di produzione o invio schedulato. Collaudo del cliente e ulteriori decisioni sulla visibilita restano non verificati.

## Aggiornamento 25/11/2026 - rilascio report completato con utente di esecuzione fisso

L'utente ha richiesto che tutte e cinque le nuove dashboard siano eseguite come Amministrazione Pienissimo, sostituendo la precedente indicazione di mantenere le tre dashboard dinamiche di UAT. Account attivo verificato in produzione. Validazione `0AfSW000001NQMD0A4` riuscita su tutti i 26 componenti; deployment effettivo `0AfSW000001NQPR0A4` riuscito il 25/11/2026 alle 17:19:59Z (18:19:59 Europe/Tirane). Rilasciati cinque dashboard, dieci report (nove del branch più la dipendenza Lead mancante), tre tipi di report, quattro cartelle, Home/template, navigazione dell'app Sales e accesso report per gli agenti. Verificati tramite nuova estrazione da produzione l'utente di esecuzione di tutte le dashboard, i dieci report, i tre tipi di report, l'assegnazione Home agli agenti, le schede Report/Dashboard e il permesso RunReports. Tutti i dieci report sono stati eseguiti correttamente via Analytics REST API con allData=true. Le quattro dashboard dinamiche preesistenti non sono state modificate. Le dashboard mostreranno i dati secondo l'accesso dell'account amministrativo indicato, come richiesto. Le condivisioni UAT sono state mappate su account attivi di produzione; due destinatari senza corrispondenza non hanno ricevuto accessi sostitutivi. I tre report a ciambella esistenti erano identici e non sono stati rilasciati di nuovo. Il filtro Lead ridondante su tutti i tipi di record è stato normalizzato mantenendo anche i sette Lead senza tipo di record. Dipendenze mancanti e utenti di esecuzione sono aggiornati localmente nei sorgenti; nessun commit o push. Collaudo con il cliente e invio schedulato del report tranche restano da eseguire: il rilascio tecnico è completo, ma il punto rimane in corso.
## Aggiornamento 26/11/2026 - il perimetro residuo della Fase 1 e redatto dentro l'offerta di Fase 2 contestata

`requirements-check` notturno, watermark **2026-11-25T22:00Z**, un giorno. Nessuna
modifica al codice, nessun commit nella finestra e nessuna pull request aperta:
questa voce registra una modifica documentale e due lacune di processo.

**L'elenco di quanto resta aperto sulla Fase 1 ora esiste per iscritto.** Elena
Spini ha modificato `Pienissimo_Offerta_Fase_2_V_4.1.pptx` il **26/11/2026 alle
11:43:11Z** — unica revisione registrata dalla creazione del 20 novembre —
aggiungendo una slide `CRONOPROGRAMMA` intitolata *"Cronoprogramma attivita
residue · Le attivita ancora aperte per la fase 1 e i tempi previsti per
completarle"*. Contiene tre voci: report e dashboard (*"In produzione lunedi"*),
formazione marketing (*"settimana prossima"*, con il test finale marketing a
*"data da concordare"*) e configurazione WhatsApp (*"Non dipende da ROMI … Lo
sblocco e in carico a Pienissimo"*).

**Lo scadenziario e le note di credito non compaiono in quell'elenco**, pur
essendo stati chiesti entrambi *ASAP* dalla direzione del cliente il 20 novembre, e
lo stesso deck continua a quotarli come Fase 2 — `R1 · Scadenziario` al 14 dicembre
2026 e `R6 · Note di credito` al 12 aprile 2027, quest'ultima descritta come
*"collocata ad aprile in accordo con voi"*, un accordo che nessuna fonte documenta.
Assenti inoltre: le sedici modifiche al flusso Sales, *"la nuova migrazione"* che
ROMI stessa ha messo sul calendario del cliente per il 30 novembre, la
configurazione DocuSign del PDF d'ordine, le date di fine evento retrodatate in
produzione, i prodotti inattivi che fanno fallire il match dei codici WooCommerce e
i referenti importati come lead marketing. Un elenco di chiusura della Fase 1
collocato dentro l'offerta di Fase 2 che la PEC del 17 novembre contesta
integralmente induce il cliente a leggere le due cose come un unico pacchetto. Si
veda il punto #386.

**V.4.1 e stata letta per la prima volta**, risolvendo un'incognita pendente. I
sette rilasci, le `150 giornate` e il completamento al 12 aprile 2027 sono
invariati rispetto alla V.4, e restano le dieci giornate di maintenance da R0 a R6;
sono nuovi la slide sul residuo, il dettaglio prezzi per rilascio, una voce di
maintenance quotata a parte e un totale rivisto. Nessun importo e riportato, per la
regola vigente.

**Il check preparatorio per il 30 novembre non ha prodotto alcun verbale.**
`PIENISSIMO - Rapido Allineamento` era fissato il 26/11 dalle 11:30 alle 12:00 CET
proprio per preparare quell'incontro. I due partecipanti si sono mancati di circa
quindici minuti, la trascrizione del Google Meet non contiene alcun contenuto di
progetto e la sostanza e passata a un huddle Slack alle 12:02:47 CET che non lascia
trascrizione. L'assenza di Aurel Mrruku il 30 novembre e l'1 dicembre e stata
riconosciuta la mattina stessa e non e stato indicato alcun sostituto; la sessione
dell'1 dicembre si svolge in produzione.

**Il cliente non ha inviato nulla.** Nella finestra non esiste alcuna mail
`@pienissimo.com`, quindi il calendario 30/11-4/12 non e confermato dal cliente. La
PEC resta assente dalla casella per il sesto giorno e il termine ex art. 1454 c.c.
e ancora ignoto.

## Aggiornamento 27/11/2026 - il cliente non ha mai iniziato a usare la piattaforma, e il perimetro si e ribaltato in un giorno

**Pienissimo non usa Salesforce.** Il primo status settimanale di ROMI su
`#tproj-pienissimo` dopo la PEC, pubblicato il 27 novembre alle 17:00 CET, lo dice
senza giri di parole: _"Avvio sulla piattaforma: Pienissimo non la usa ancora."_ Il
cliente ha continuato a lavorare su Zoho e il 25 novembre Fabrizio Paganelli ha
chiesto una nuova importazione dei dati e una nuova data di avvio su Salesforce.
Quella richiesta e l'antecedente che all'espressione _"la nuova migrazione"_ mancava
da quando e comparsa sul calendario del cliente; la richiesta in se non e stata
trovata in nessuna fonte - ne Gmail, ne Slack, ne Drive, ne Fathom - quindi testo,
canale e destinatario sono ignoti, e l'importazione non ha perimetro: quali oggetti,
se sostituisce o integra il carico del 13 novembre, e come si riconciliano i record
gia creati in Salesforce. E la prima affermazione esplicita agli atti che il go-live
del 16 novembre non ha attecchito, e sta accanto alla posizione costante di ROMI
secondo cui tutto quanto concordato per la Fase 1 e in produzione da quella data.
Possono essere vere insieme, e insieme sono la controversia.

**Il perimetro residuo si e ribaltato entro trenta ore.** Lo stesso status afferma
_"Per noi mancano solo scadenziario e note di credito"_ e mette entrambe le voci
all'ordine del giorno del 30 novembre. Sono esattamente le due voci che la slide
`CRONOPROGRAMMA`, scritta nell'offerta di Fase 2 la mattina precedente, lascia fuori,
mentre le tre voci della slide risultano fatte o calendarizzate. Vince l'evidenza
piu recente: la posizione operativa di ROMI e che scadenziario e note di credito
siano residuo di Fase 1 e non Fase 2, cioe la qualificazione che il cliente chiede
dal 20 novembre. Il deck non e stato corretto: non presenta revisioni il 26 o il 27
novembre dopo le 11:43:11Z, quindi l'unico perimetro scritto le omette ancora e le
quota ancora come R1 e R6, e nulla registra quale delle due versioni ROMI portera al
cliente.

**Dall'1 dicembre il progetto perde entrambe le persone che vi hanno lavorato.** La
riassegnazione di Anita Aga ha ora una data: il 27 novembre e stata abilitata la
rendicontazione sul progetto ricevente e Aurel Mrruku l'ha approvata - nulla fino al
30 novembre, poi lei inizia li il giorno 1. Non risulta concordata con lei in nessuna
fonte, non risulta approvata sopra di lui, e la quota del suo tempo non e dichiarata.
Lo stesso giorno in cui ha confermato quello spostamento, ROMI ha pubblicato un piano
che contiene una nuova migrazione e una nuova data di avvio. Aurel Mrruku ha detto due
volte di essere assente il 30 novembre e l'1 dicembre e non e stato indicato alcun
sostituto: la call sul perimetro si tiene senza la parte tecnica e il check marketing
dell'1 dicembre si svolge in produzione senza nessuno dei due.

**Le sessioni di formazione hanno una spiegazione e nuove date.** Le sessioni del 24 e
26 novembre sono saltate per Pienissimo Live, versione di ROMI non confermata da
alcuna fonte del cliente. Il Modulo 1 passa al 3 dicembre e il Modulo 2 al 4 dicembre,
con l'1 dicembre come ultimo check del flusso marketing in produzione, tempi di
reminder inclusi, subordinato alla preparazione da parte del cliente di una campagna
di test che non ha ancora un responsabile. Il cliente non ha risposto al calendario:
il thread contiene un solo messaggio ed e ancora non letto, secondo giorno.

**Il progetto non ha previsioni.** Lo status lascia sia la data di chiusura stimata
sia le giornate a finire come _"da definire dopo la call del 30/11"_. Il cliente non
ha inviato nulla nella finestra, settimo giorno, e la PEC del 17 novembre resta
assente dalla casella con il termine ex art. 1454 c.c. ancora ignoto.

---

## Aggiornamento 30/11/2026 - la call sul perimetro si e tenuta, i due scenari residui sono specificati, e il cliente ha detto che si puo iniziare a usare la piattaforma

Scansione notturna, watermark **2026-11-27T22:00Z**, **tre giorni** (dal venerdi
sera al lunedi). **Due riunioni lavorate da trascrizione integrale** - la call col
cliente `[ROMI-PIENISSIMO] - Next step` (30/11 ore 10:00 CET, **01:29:18**, 103 KB)
e il follow-up interno ROMI (ore 11:31 CET, **00:27:57**, 24 KB), entrambe
conservate in `meetings/`. ROMI ha comunicato l'esito al cliente per iscritto la
stessa sera.

**✅ DECISO - i due scenari residui non bloccano l'adozione.** Interpellata
direttamente da Angelo Pastorelli se lo scadenziario e le note di credito
impediscano l'uso della piattaforma, Daniela Morgese ha risposto _"assolutamente
si ... io andrei avanti anche perche noi cominciamo, dobbiamo riprendere la
migrazione, dobbiamo cominciare a usare lo strumento"_, e la mail di recap lo
ripete: _"i due scenari non bloccano l'utilizzo della piattaforma nel frattempo"_.
**Questo ribalta il presupposto portato avanti dal 20 novembre**: sono lavoro
residuo, non un blocco. La sequenza e ora **go live dopo la migrazione → questi due
come primo rilascio → poi Fase 2** (_"ancora da capire cosa"_).

**✅ DECISO - il flusso inverso dello scadenziario** (#388). Ragiona solo sulle
rate: quando lo stato di pagamento di una fattura passa da pagato a **qualsiasi**
stato precedente, blank compreso, l'asset torna da **Disponibile** a **Ordinato**.
**L'opportunita non si muove**: resta Chiusa Vinta, chiudendosi alla prima rata
pagata. Al suo posto **un task e una notifica al commerciale che ha gestito
l'opportunita**, piu un indicatore _"in sospeso"_ visibile in testata dell'ordine
che rientra quando arriva il pagamento corretto. Realizzazione: un **trigger sulla
fattura/scadenza**, non sulla rata; **asset → riga d'ordine → ordine**;
l'indicatore e un nuovo **valore sul campo `stato mexal` esistente**.

**🔴 FUORI PERIMETRO, per decisione del cliente** - due disegni sollevati da ROMI
sono stati respinti. I biglietti gia nominati e inviati non vengono controllati,
perche Daniela Morgese ha giudicato la casistica inesistente (_"non succede
proprio"_: sotto data si paga per bonifico o carta, e i blocchi RiBa hanno 10-15
giorni di margine, quindi la riconciliazione intercetta prima), con Angelo
Pastorelli d'accordo per ragioni di costo. E **il check-in non verifica lo stato
dell'asset**: il flusso resta monodirezionale; renderlo bidirezionale richiederebbe
che l'app di check-in interroghi Salesforce, _"oggi e fuori perimetro"_.

**✅ DECISO - la nota di credito** (#389). L'emissione resta **manuale sia su Mexal
sia su Salesforce**, senza integrazione sull'emissione. Su Salesforce la nota di
credito si crea dall'ordine di riferimento e si selezionano le **RIGHE d'ordine** da
stornare, cosi da gestire storno parziale e totale; i biglietti delle righe stornate
passano ad **Annullato** e il magazzino biglietti si riallinea, dietro un **pop-up
di conferma**; le email gia inviate non si possono richiamare; **l'ordine va in
Annullato solo con storno totale**. Il requisito e il magazzino e nient'altro -
Daniela Morgese: _"quando c'e una nota credito questa cosa crea un aggiornamento nel
sistema magazzino biglietti"_; Angelo Pastorelli: _"basta che gli aggiorni il
magazzino, basta"_.

**✅ DECISO - prima la nuova vendita, poi la nota di credito.** Il flusso preferito
da ROMI, generare l'opportunita dal record nota di credito, e stato **respinto** per
una ragione commerciale: la nota e spesso _postuma_, e mettere in mano al cliente una
nota di credito prima di chiudere l'upgrade indebolisce la vendita. L'upgrade parte
quindi da una **nuova opportunita aperta dai commerciali**, con un flag e la ricerca
dell'ordine di partenza, e il nuovo ordine resta collegato al vecchio per le
statistiche sugli upgrade.

**🔴 Una trappola di integrazione, dichiarata dal cliente.** Le note di credito
arrivano nell'archivio fatture e nello scadenziario con un **flag pagato**, quindi
Salesforce continua a ricevere aggiornamenti di fattura pagata sulle righe stornate.
**Nessun biglietto deve mai risultare Disponibile su una riga d'ordine con nota di
credito.**

**🟡 CONDIZIONATO - il rilascio ha una stima e una data, ma solo dalla call
interna.** **15 giornate di lavoro** per entrambi gli scenari, comprese migrazione,
test col cliente e deploy, **"entro il 10 di gennaio"** (Aurel Mrruku; il 10 e una
domenica, quindi il giorno lavorativo e l'11). Inizio lavori 1-2 dicembre. Il prima
di Natale e stato chiesto e negato: _"ho altri quattro progetti in cui sto
lavorando"_. 🔴 **Non e registrato se Angelo Pastorelli abbia accettato il numero.**

**✅ DECISO - la migrazione e una ripetizione del caricamento degli ordini** (#392).
I biglietti degli eventi gia svolti vengono **creati** di conseguenza, non migrati -
Aurel Mrruku ha insistito perche la distinzione arrivasse nella mail al cliente.
🔴 **Partecipanti e check-in non possono essere portati**, perche gli identificativi
differiscono fra i sistemi e i dati di contatto non sono affidabili; e stato
comunicato al cliente per iscritto e **rettifica un presupposto su cui Fabrizio
Paganelli stava lavorando** (#361). Il cliente deve fornire le finestre in cui
eseguirla, e 🟢 **ROMI puo creare un'edizione e un bundle di test in produzione**
(_"Createla voi"_).

**🔴 NON risolto.** Nessuna **nuova data di avvio** - Angelo Pastorelli l'ha chiesta
e la call e finita senza (#387). Nessuna decisione se i **biglietti dell'Academy di
gennaio** partano da Salesforce o da Zoho, con la finestra dei 60 giorni gia chiusa e
l'invio da Zoho che implica il check-in su Zoho (#391). Se il passaggio ad
**Annullato** sia automatico. Nome e forma del **campo di tracciamento**, descritto in
tre modi diversi. **Chi emette le note di credito**: mai deciso in call, e colmato
internamente per inferenza. E la distinzione `fatturato` / `incassato`, chiesta due
volte e mai chiarita.

**🔴 Un difetto di produzione, trovato lo stesso pomeriggio** (#390). Elena Spini,
ore 16:46 CET: gli asset creati dalla migrazione che puntano a edizioni passate
risultano _"erroneamente in DISPONIBILE"_ - lo stato a cui reagisce il flusso
biglietti. Senza risposta, senza conteggio, e **la prossima migrazione ne creera
altri**.

**🔴 Il conflitto di risorse e ora esplicito.** Stimando il lavoro concordato, Aurel
Mrruku ha assegnato ad Anita Aga _"la maggior parte del lavoro"_ - la mattina prima
che lei inizi su un altro progetto - dicendo nello stesso respiro che e gia impegnata
altrove (#384). Percorso di escalation, parole sue: _"parlate con gli altri PM, con
Alessandro e con Davide Losco"_.

**🟡 Il calendario della formazione e cambiato di nuovo** (#378). Il check di flusso
dell'1 dicembre e annullato: Fabrizio Paganelli si e rifiutato di lasciare Rebecca
Marmo da sola sul flusso biglietti e ha chiesto uno slot con commerciale, marketing e
amministrazione presenti. Nuovo assetto: **2/12 ore 12:00 interna ROMI pre-flusso;
3/12 mattina due call di seguito; 4/12 ore 10:30 form e landing page**. 🔴 Gli inviti
aggiornati sono stati promessi e non ne e stato trovato nessuno. 🟢 **Rebecca Marmo ha
partecipato alla sua prima call di tutto il registro, e il suo cognome e finalmente
attestato.**

**⚠ Il registro dei requisiti non e stato toccato e resta v1.6.** Entrambi gli
scenari sono ormai concordati col cliente e confermati per iscritto, e **nessuno dei
due ha un id di requisito o criteri di accettazione**. Nemmeno la slide
`CRONOPROGRAMMA` del deck di Fase 2 e stata corretta, quindi continua a omettere
entrambe le voci e a quotarle `R1` 14/12/2026 e `R6` 12/04/2027 - date ora incoerenti
con la stima del 10 gennaio (#386).

## Aggiornamento 01/12/2026 - il primo dei quindici giorni stimati non ha prodotto traccia di se

`requirements-check` notturno, watermark **2026-11-30T22:00Z**, **un giorno**. La
finestra piu scarna dalla PEC del 17 novembre.

**La call del 30 novembre ha datato il lavoro concordato in 15 giornate lavorative,
_"entro il 10 di gennaio"_, con inizio _"1-2 dicembre"_. L'1 dicembre e il primo di
quei giorni e non ha lasciato traccia in nessuna fonte raggiungibile da questo
account**: **0 commit** su qualsiasi branch, **0 pull request**, **0 file
Pienissimo modificati in Drive**, **0 messaggi** in `#tproj-pienissimo` e
**nessuna mail in entrata dal cliente - undicesimo giorno**. ⚠ Questa e l'assenza
di una registrazione, non la prova che non sia stato fatto nulla: nulla di quanto
segue riferisce dell'attivita effettiva di qualcuno.

**L'unico elemento nuovo.** Elena Spini ha annullato lo slot ricorrente interno
ROMI `[PIENISSIMO] - Follow-up Interno` dell'**1/12 17:00-18:00 CET** alle
**10:13:03Z**, con la nota _"Ci allineiamo al meeting di domani mattina"_ (Gmail
`1a23117f9d142931`). Gli invitati - Elena Spini, Aurel Mrruku, Fabrizio Mastracci -
sono gli stessi tre della sessione `PIENISSIMO - Interna Pre-Flusso MKT` del **2/12
12:00-13:00**, che e quindi con ogni probabilita il meeting indicato. ⚠ **Dedotto
dalla lista invitati, non dichiarato**: le 12:00 non sono la mattina e nessun altro
meeting Pienissimo del 2 dicembre in orario precedente risulta nelle fonti lette.
→ **#378**

**Cosa non si e mosso.**

| | |
| --- | --- |
| Gli **inviti di formazione del 3/12 e del 4/12** che Elena Spini si era impegnata a mandare nella call del 30/11 | 🔴 **Ancora non inviati, secondo giorno** - le sessioni sono a due e tre giorni di distanza, e la revisione del flusso biglietti del 3/12 che deve precederle e nella stessa condizione (**#378**) |
| Una **risposta alla mail di recap del 30/11**, che chiedeva al cliente correzioni e le finestre per la migrazione | 🔴 **Nessuna.** Il thread contiene ancora un solo messaggio (**#392**) |
| Una **nuova data di avvio** | 🔴 **Ancora assente**, quarto giorno dalla call convocata per produrla (**#387**) |
| **#390**, gli asset in produzione lasciati `Disponibile` dalla migrazione | 🔴 **Senza risposta, secondo giorno** - nessuna causa, nessun conteggio, e la nuova migrazione che li riproduce attende solo una finestra del cliente |
| L'**edizione e il bundle di test** che ROMI era autorizzata a creare in produzione | 🔴 **Non risultano creati** (**#392**) |
| La **presentazione di Fase 2** | 🔴 **Non toccata dal 26/11 11:43:11Z** - la contraddizione di **#386** con il perimetro concordato resta al quinto giorno |

**Assenze ricorrenti, riportate come assenze.** Fathom non ha restituito nulla per
la **cinquantesima** volta consecutiva: su questo progetto ogni meeting e ormai
registrato da Google Meet. Il canvas Slack `Link utili Pienissimo` e invariato dal
**20.08.2026 - 103 giorni**. Nessun essere umano ha mai risposto a un report
notturno nel gruppo dev ROMI.

**Stato del registro.** **Nessun nuovo id di item allocato; il primo libero resta
393.** Quattro note aggiornate (**#378**, **#387**, **#390**, **#392**). Il
registro dei requisiti e **intatto e sempre v1.6**: i due scenari concordati col
cliente il 30 novembre continuano a non avere un id requisito ne criteri di
accettazione, e questa resta la lacuna piu grande di questo archivio. L'org non e
stata aperta, quindi `STATUS.md` e il suo mirror Notion restano obsoleti; nulla in
questa finestra era una modifica di metadata, quindi il divario org-archivio non si
e ampliato.

## Aggiornamento 02/12/2026 - la prova generale e fallita in modo utile, e il lato cliente ha confermato meta gennaio

`requirements-check` notturno, watermark **2026-12-01T22:00Z**, **un giorno**. Una
riunione analizzata: **`PIENISSIMO - Interna Pre-Flusso MKT`**, 2/12 12:15-13:00
CET, 00:56:36, interna ROMI (Elena Spini, Aurel Mrruku, Fabrizio Mastracci), dalla
trascrizione Google Meet. ⚠ Non ha prodotto **appunti di Gemini** — unica fra le
quattro call ROMI registrate quel giorno — e Fathom non ha restituito nulla per il
cinquantunesimo run consecutivo.

**🟢 Gennaio ha un'accettazione dal lato cliente.** Riportata da Elena Spini negli
ultimi sei minuti: _"mi ha scritto **Angelo**, ha parlato con **Daniela** Aurel.
Abbiamo l'ok per fare quello che abbiamo detto, quindi scadenziario … per **meta
gennaio**, idealmente"_ · _"e **confermato anche da Daniela**"_. E la prima
accettazione di una data da parte del cliente dopo la PEC, e chiude la domanda se
Angelo Pastorelli avesse mai accettato la stima. 🟡 **La allenta anche**: la call
interna del 30 novembre diceva _"entro il **10** di gennaio"_. Vince l'evidenza
piu recente, quindi **la data corrente e meta gennaio** — ma la stima di 15 giorni
e il deck Fase 2 sono costruiti sul 10, e nulla dice chi l'abbia spostata.
⚠ Interamente di seconda mano: ne il messaggio ne la conversazione con Daniela
Morgese sono in alcuna fonte raggiungibile da questo account.

**🔑 La migrazione ha una finestra, ed e il cliente a chiedere il meeting.**
Fabrizio Paganelli ha chiesto un incontro sulla migrazione per il 3 dicembre. La
proposta ROMI, concordata fra Elena Spini e Aurel Mrruku nella DM: **dati pronti 8
dicembre, fermo cliente 9-10, attivi dall'11**, delta preferito e ricarico
completo come fallback. Elena Spini va da sola. La sequenza e fissata — _"Facciamo
i test di marketing. Dopo i test di marketing definiamo queste date"_. ⚠ **L'8
dicembre e festivo per entrambe le parti** ed e il giorno in cui i dati del cliente
sono dovuti. 🔴 Aurel Mrruku e **in ferie dal 15 al 18 dicembre** (corretto su
questa call rispetto a "la settimana prima di Natale"), lasciando il 12-14 dicembre
come unico margine, e questa e **la terza esecuzione della migrazione** — _"E la
terza volta che spendo 2-3 giorni sulla migrazione"_.

**🔑 Un vincolo di produzione che nessuno aveva documentato.** Un prodotto non puo
essere mappato su due edizioni con intervalli di date sovrapposti, perche l'ordine
risolve la propria edizione dal prodotto e dalla data. Ha rifiutato l'edizione di
test tre volte ed e costato circa 40 minuti della call, con il lead tecnico
presente. Il workaround ha richiesto **modifiche ai dati di produzione**: un
prodotto attivo smappato dall'edizione live e l'edizione di test ri-datata a
partire dal 25/26 novembre. 🔴 **Il ripristino e pendente** — assegnato ad Anita
Aga per il 3 dicembre con due messaggi Slack, senza alcun passo di verifica
richiesto, e la regola di sovrapposizione rifiutera il ri-inserimento finche
l'edizione di test non sara ritirata o ri-datata, cosa che nessuno ha detto. Un
campagna di tipo _edizione_ va sempre creata e collegata a una campagna padre
_evento_.

**🔑 La prima evidenza del perche il cliente non ha mai adottato la piattaforma.**
Elena Spini, nel mezzo del fallimento: _"**Perche non lo potevo fare da sola? Cioe,
come potevo fare sta roba da sola?**"_ — e la call si apre sul fatto che il cliente
ha chiesto a ROMI di costruire la campagna, l'edizione e la mappatura al posto suo.
⚠ E un'evidenza, non una spiegazione: nessuno ha chiesto al cliente, sesto giorno.

**🟢 Il difetto Disponibile ha una risposta.** Il rimedio era sempre stato uno
script che porta gli asset delle edizioni passate a **`Utilizzato`**, da eseguire
**dopo l'evento**; non e mai partito perche il go-live e stato bloccato — _"non
siamo andati live … hanno deciso di bloccare tutto"_. I due partecipanti lo hanno
ricordato in modo identico e indipendente. ⚠ A memoria, con la riserva dello stesso
Aurel Mrruku di dover verificare nelle riunioni. 🔴 Non esiste ancora alcuno
script, alcun conteggio e alcuna data, e 🔴 va eseguito **prima** del carico
dell'8-11 dicembre, non dopo — punto che nessuno dei due ha fatto, venti minuti
dopo aver discusso le date della migrazione nella stessa conversazione.

**🔴 Il 3 dicembre e un giro completo, mai osservato, in produzione.** 10:30-11:30
CET con il cliente: Elena Spini guida account → opportunita vendita standard →
DocuSign → ordine → Mexal → pulsanti fattura e scadenziario → asset, poi Fabrizio
Mastracci prende la parte marketing e la formazione. Elena Spini esce prima della
formazione; Aurel Mrruku non e disponibile in tutta la fascia. Fabrizio Mastracci
ha chiesto record di test di riserva e non ha potuto averli, perche la catena e
obbligatoria da capo a fondo — e ha detto la frase che vale la pena registrare:
_"**noi stiamo di fatto andando a far vedere un giro completo che sappiamo che
funziona, ma non l'abbiamo mai visto**"_. 🟢 L'invio mail in produzione e filtrato
da una allow-list di indirizzi nominati, quindi una demo fallita non puo
raggiungere i clienti del cliente. 🔴 **Gli inviti di formazione del 3/12 e 4/12
non sono ancora stati inviati, terzo giorno**, e il record type della campagna che
serve a Fabrizio Mastracci e stato chiesto alle 17:17, rinviato alle 17:35 e mai
risposto.

**🔴 I layout di produzione sono condivisi fra le due app** e vengono modificati
senza preavviso; `data evento` e `data invio biglietto` non sono obbligatori sul
layout marketing, e `data invio biglietto` e il campo da cui parte tutto l'invio.
Sono stati proposti quattro rimedi e nessuno e stato scelto. ⚠ Questo **non**
risponde alla domanda del 13 novembre su chi abbia creato campi e cambiato un
layout in produzione senza dirlo a nessuno.

**🟡 Lo sviluppo e autorizzato e non e iniziato.** Aurel Mrruku ha chiesto due volte
sulla call se potesse partire ed e stato rinviato due volte, poi ha detto che puo
iniziare con Anita Aga sul lavoro di meta gennaio. 🟡 Anita Aga ha lavorato su
entrambi i progetti il 2 dicembre. 🔴 Il passaggio di pianificazione interno che
lui ha chiesto per primo — date, tester, reminder, e nessun test direttamente in
produzione — non e calendarizzato.

🔴 Per il resto: **0 commit, 0 pull request, 0 messaggi in `#tproj-pienissimo`,
nessuna mail in ingresso dal cliente — dodicesimo giorno** — e nessuna risposta
alla mail di recap del 30 novembre. Il registro dei requisiti resta **v1.6** per il
terzo run consecutivo: entrambi gli scenari concordati con il cliente portano ora
una data di consegna confermata dal cliente e non hanno ancora alcun id di
requisito ne criteri di accettazione, il che resta la singola lacuna piu grande di
questo record. L'org non e stata aperta, quindi `STATUS.md` e il suo mirror Notion
restano obsoleti.

## Aggiornamento 04/12/2026 - il piano di migrazione e stato bocciato, e il go-live e il 14 dicembre per iscritto

`requirements-check` notturno, watermark **2026-12-02T22:00Z**, **due giorni**.

⚠ **Prima di tutto, una lacuna in questo registro.** Un'esecuzione notturna si e
svolta il 3 dicembre e il suo risultato non e mai arrivato nel repository: ha fatto
commit in locale come `b6158f5`, il push su `DevMain` e stato rifiutato e il
container e stato dismesso. Non esiste alcuna nota di traccia del 03/12 e `DevMain`
era fermo a `72641fa` all'apertura di questa esecuzione. **La finestra di questa
esecuzione copre interamente il 3 dicembre**, quindi i suoi rilievi sono stati
ricercati di nuovo alle fonti e consolidati qui, e le sue due assegnazioni di id —
`OI-397` e `OI-398` — sono state **mantenute** anziche riutilizzate, perche entrambi
i fatti sono ancora attuali ed entrambi i numeri erano gia stati comunicati al
gruppo di sviluppo.

**La proposta di migrazione di ROMI e durata diciassette ore.** Elena Spini, 3
dicembre 09:46:35 CET: _"bocciato, il nostro piano di migrazione"_. ⚠ Chi l'abbia
bocciata, e in quale sede, non e detto da nessuna parte — il meeting di migrazione
del 3 dicembre chiesto da Fabrizio Paganelli e l'occasione piu probabile, ma non
esiste alcun invito, alcuna registrazione e alcun documento di appunti in nessuna
fonte raggiungibile. La motivazione fornita scioglie il nodo del giorno festivo che
affliggeva il piano 8-11 dicembre: _"hanno bisogno del 9 per chiudere"_ — al cliente
serve il 9 dicembre per la propria chiusura di mese.

**Il piano sostitutivo e arrivato al cliente per iscritto la mattina dopo.** Mail di
Elena Spini `[ROMI-PIENISSIMO] - Pianificazione migrazione e next step`, 4 dicembre
09:02:41Z, a cinque destinatari Pienissimo con Angelo Pastorelli, Aurel Mrruku e
Fabrizio Mastracci in copia: il cliente invia gli export **giovedi 10 dicembre**,
idealmente entro le 11:00 e al massimo entro le 12:00, a scaglioni con account e
anagrafiche per primi e ordini per ultimi; ROMI completa l'import e risolve i
problemi **venerdi 11 dicembre** e comunica quel pomeriggio se i tutor possono
lavorare su Salesforce da lunedi; **lunedi 14 dicembre** e _"obiettivo go-live, tutti
operativi su Salesforce"_; in caso di problemi il 14 si usa per chiudere e il go-live
slitta a **martedi 15 dicembre**; la fatturazione e ferma il 10 e l'11, e anche il 14
nel caso del piano B; e i dati sono un export **completo**, _"come fatto in
precedenza"_ — quindi non un delta. E il primo piano di migrazione mai consegnato al
cliente per iscritto, e fornisce la nuova data di avvio che OI-387 registrava come
mancante da cinque esecuzioni consecutive.

**Il piano B e nullo, e lo hanno detto entrambi prima che la mail partisse.** Nello
stesso scambio del 3 dicembre: Aurel Mrruku, _"il 15 non ci sono"_ e _"fino il 18"_;
Elena Spini, _"dioooo e vero"_, poi _"alle brutte sistemiamo il 14/12, che ci sei"_.
Quindi la contingenza per il fallimento del 14 e il 14 stesso, e il 15 dicembre e
andato al cliente comunque, senza alcuna mitigazione registrata. L'unico margine
offerto e stato ritirato nello stesso istante — _"posso lavorare anche nel weekend se
la vedo male ma non dirlo per adesso"_, cui si risponde _"nono mai sia !!"_ — ed e
registrato come dato di organico, non come piano. Restano quattro giorni lavorativi,
due dei quali non sono di ROMI: il 7 dicembre perso per il ponte ROMI, l'8 dicembre
Immacolata, il 9 dicembre la chiusura del cliente. Una revisione interna Life365 e
stata inoltre spostata su lunedi 14 dicembre 17:00-18:00.

**Il difetto sullo stato degli asset e diventato un impegno scritto.** La stessa mail
lo comunica al cliente e lo assegna: _"con la migrazione di ordini e fatture, i
biglietti pagati risulteranno 'Disponibile'. Dopo la migrazione faremo un
aggiornamento massivo per portarli a 'Utilizzato', anche per avere una reportistica
corretta"_, con ROMI indicata come owner nei prossimi passi e il punto messo per
primo nell'ODG di un meeting con il cliente il 9 dicembre. ⚠ **Questo corregge la
voce del 2 dicembre di questo registro**, secondo cui la bonifica doveva girare
*prima* del carico: e la migrazione stessa a creare gli asset `Disponibile`, quindi
_"dopo"_ e l'ordine corretto e la preoccupazione precedente era un'inferenza errata.
Resta vero che lo script non esiste, che non c'e alcun conteggio e che nessun giorno
e stato indicato per eseguirlo tra l'11 e l'assenza di Aurel Mrruku dal 15.

**E arrivato uno scenario nuovo, per circa cinquanta biglietti.** Clienti che hanno
pagato un'edizione e poi non l'hanno fruita: _"la gestione e da definire, tra le
ipotesi c'e il biglietto omaggio"_. ROMI ha promesso un meeting dedicato e ha
mandato l'invito lo stesso giorno — `[ROMI-PIENISSIMO] - Temi aperti biglietti`,
mercoledi 9 dicembre 11:00-12:00 CET. La collocazione e scomoda: una decisione su
cinquanta clienti paganti cade un giorno prima del fermo dati e tre giorni prima del
go-live, e l'unico meccanismo di creazione biglietti in questo sistema e un carico
ordini. Il numero non ha una derivazione dichiarata, e l'oggetto nota di credito che
avrebbe potuto servire al rimedio e non costruito fino a metà gennaio.

**Metà gennaio e ora testo rivolto al cliente** e non piu un riferito di seconda
mano — _"Iniziamo a lavorare su quanto concordato … Idealmente avrete questa parte da
metà gennaio come condiviso"_ — anche se _"idealmente"_ sopravvive nella copia del
cliente e l'_"entro il 10 di gennaio"_ interno non e mai stato formalmente superato.

**Il record type campagna e stato deciso dal cliente e realizzato lo stesso giorno.**
Aurel Mrruku ha rifiutato di deciderlo il 3 dicembre — _"non tocca noi a decidere.
Si deve chiedere al cliente cosa vuole"_ — e ha funzionato: il cliente ha confermato
quel giorno il record type `Marketing`, e il 4 dicembre Anita Aga ha aperto la PR
#133 che aggiunge `Campaign/recordTypes/Marketing.recordType-meta.xml`, il primo
commit di una persona su questo progetto dal 27 novembre. Non e revisionata, non e
integrata e non e deployata, e la conferma del cliente e arrivata nel registro solo
tramite Elena Spini.

**Tre rilievi riguardano gli accessi in produzione e le pagine pubbliche.** Si e
scoperto che il team marketing del cliente non aveva alcuna utenza Salesforce, tre
giorni prima dell'adozione, e la lacuna e stata colmata concedendo admin — contro
l'obiezione scritta di Aurel Mrruku che _"admin ha i superpoteri ed e rischioso"_ e
senza rispondere a nessuna delle due domande che aveva posto, il perimetro e
l'indirizzo mail. Separatamente, uno stack completo di raccolta lead pubblica — un
brand, due form, due landing page e una favicon — e stato pubblicato nell'org di
produzione Pienissimo il 3 e 4 dicembre, senza che alcuna fonte lo avesse richiesto e
con il difetto sul consenso marketing del 5 novembre ancora aperto. E i flussi di
quello stack sono attivi e in errore: `Signup Form Training Flow` e `Form Richiesta
Informazioni Pienissimo Flow` falliscono entrambi su `Create_Lead` con
`DUPLICATES_DETECTED`, quindi nessuno dei due form pubblici puo creare un Lead il cui
indirizzo sia gia presente. Entrambe le interviste in errore sono state avviate
dall'utente Tech Romi, quindi con ogni probabilita sono test interni ROMI; i flussi
sono attivi, quindi il difetto non e teorico.

**La sessione che doveva ridurre tutti questi rischi non ha lasciato traccia.** La
demo in produzione del 3 dicembre e le sessioni di formazione del 3 e 4 dicembre non
hanno prodotto alcun invito — un quinto giorno — nessuna mail di meeting records,
nessun appunto Gemini, nessun artefatto su Drive, nessun materiale formativo, nessun
messaggio nel canale di progetto e nulla nel DM di Fabrizio Mastracci, mentre la
stessa pipeline di registrazione ha funzionato per altri quattro progetti negli
stessi due giorni e lui aveva detto che avrebbe registrato la sessione. Questa e
assenza di prove, non prova di annullamento, e due tracce indirette suggeriscono che
un contatto con il cliente il 3 ci sia stato. Ma la prima esecuzione end-to-end del
ciclo di vita del biglietto che qualcuno avrebbe mai osservato resta non
documentata, quattro giorni lavorativi prima che il cliente debba iniziare a usare
la piattaforma.

Il registro dei requisiti resta alla **v1.6** per la quarta esecuzione consecutiva, e
la lacuna si e allargata: un go-live impegnato col cliente sta ora davanti a sei
punti senza id di requisito e senza criteri di accettazione. L'org non e stata
aperta, quindi `STATUS.md` e il suo mirror Notion restano obsoleti, e cinque fatti di
produzione di questa finestra non sono stati verificati.

## Aggiornamento 07/12/2026 - il ciclo di vita del biglietto ha girato end-to-end in produzione, con esito positivo

**`requirements-check` notturno, watermark 2026-12-04T22:00Z, tre giorni.**

**Il titolo ribalta quello precedente.** Il 4 dicembre questo documento concludeva
che la demo in produzione del 3 dicembre e le due sessioni di formazione marketing
non avessero lasciato alcuna traccia. L'avevano lasciata. Una sola mail del
**7 dicembre 17:18:05Z** - `Pienissimo: Recap check Flusso Marketing e Formazione
MKT 03-04/12` di Fabrizio Mastracci, a sei destinatari Pienissimo, cc Elena Spini e
Aurel Mrruku - le documenta tutte e tre, e le sessioni si sono tenute nelle date
proposte. **Il rilievo del 4 dicembre era un artefatto della pipeline di
reporting, non un fallimento di progetto.**

### La catena del biglietto ha girato end-to-end, in produzione

> _"Sessione "Flusso Finale MKT": **test end-to-end in produzione** del flusso
> biglietti (opportunita, preventivo firmato con DocuSign, ordine, pagamento della
> fattura, asset da "Ordinato" a "Disponibile", invio email di registrazione
> all'evento), **con esito positivo**."_

E' esattamente la catena che il record tiene come non provata dal **3 agosto**, e
precisamente la cosa che Fabrizio Mastracci il 2 dicembre diceva nessuno avesse mai
visto: la gamba marketing unita alla gamba sales in un unico giro continuo. L'ha
vista il cliente, in produzione, e ha funzionato. Lo status settimanale di Elena
Spini lo conferma dall'altro lato della stanza, e il contratto dei reminder
documentato il 9 novembre - fino a 15 mail, il campo vuoto successivo fa uscire il
contatto, `Rinuncia` interrompe la sequenza - e' stato confermato per osservazione e
non piu' dal suo autore.

**Il rischio sul ciclo di vita scende da alta a media. Non e' chiuso**, perche' la
sola registrazione che lo proverebbe restituisce _"Requested entity was not found"_
per questo account mentre entrambe le registrazioni *di formazione* sono condivise,
non esiste transcript ne' appunti Gemini per nessuna delle tre sessioni, si tratta
di un singolo giro, l'org non e' stata aperta e il check-in resta non osservato.

**E il giro ha lasciato residui.** Ogni fase nominata e' un record scritto nell'org
di produzione del cliente: un'opportunita, un preventivo firmato, un ordine, una
fattura pagata, un asset, un invito evento. Nessuno li inventaria e nessuno ha in
carico la bonifica, tre giorni prima che l'export **completo** del cliente venga
caricato nella stessa org il 10-11 dicembre. E' il **#403**, nuovo, ed e' la
conseguenza dell'assenza di un test seam nel flusso: una prova riuscita e un insieme
di record falsi in produzione sono lo stesso evento.

### La formazione marketing e' stata erogata

Due moduli - **3/12** segmenti sulla base anagrafica unificata, email promozionali e
transazionali, invio tramite campagna e flow, lettura delle performance; **4/12**
form collegati al Lead, landing page, conferma automatica tramite flow,
consultazione dei lead e report - seguiti da una sessione di Q&A sulla costruzione
autonoma di flussi personalizzati, con `ROMI_Guida-Marketing-Cloud-Next_2026-12.pdf`
in allegato. **Il primo materiale formativo che questo record possa citare.** Il
**#378 e' risolto**; la partecipazione resta non indicata da nessuna fonte, l'assenza
del cliente al test del 19 novembre e' invariata, e il registro delle ore di
formazione ROMI contro le 20 contrattuali continua a non esistere.

### Il piano di migrazione ha i nomi che mancavano, e il piano B ha una copertura

Lo status settimanale di Elena Spini - primo messaggio in `#tproj-pienissimo` in
dieci giorni - chiude tre lacune insieme. **Il meeting migrazione del 3 dicembre si
e' tenuto ed e' nominato**: _"piano deciso il 3/12 con Fabrizio P. ed Elisa"_, quindi
il _"bocciato"_ era il piano ROMI 8-11/12 sostituito in una sessione di lavoro con
Fabrizio Paganelli ed Elisa Migliano - la domanda che cinque run consecutivi hanno
portato. **L'export completo e' un limite di capacita del cliente**, non una
preferenza: _"il delta non riescono a farlo"_, il che rende il blocco della
fatturazione del 10-11/12 una conseguenza e non una scelta. E **il piano B del 15
dicembre ha finalmente una mitigazione** - _"se slitta si va al 15 e Aurel non c'e'
per qualche giorno, ci sarei io"_ - che e' pero' copertura di presenza e non di
competenza: l'import e' il task assegnato ad Aurel Mrruku nella sua stessa lista di
next step, e nessun secondo sviluppatore e' nominato.

**Il cliente non ha ancora risposto.** Ne' il piano di migrazione del 4 dicembre,
che invitava esplicitamente a correzioni, ne' il riepilogo del 7 dicembre hanno
risposta, e non arriva mail dal cliente da **diciassette giorni**. Ogni data del
piano resta un'affermazione di ROMI, comprese quelle fissate con le persone del
cliente.

### Build e configurazione

- **PR #133 mergiata** il 7/12 11:09:07Z come `0376c61` - **con zero review e zero
  commenti**. Il record type `Marketing` su Campaign ha ora uno scopo dichiarato al
  cliente (_"separata da Evento ed Edizione, per gli invii non legati ai
  biglietti"_), e **due vincoli sono arrivati dopo il merge** - senza campi
  obbligatori, visibili solo da app Marketing - non verificati contro il metadato,
  che modifica anche `Full_Permission`. Nessuna traccia di deploy, nessun id
  requisito.
- **Il mittente dei flussi biglietti e' stato cambiato in produzione**, dal
  responsabile commerciale dimissionario del cliente a _Pienissimo Eventi_, in due
  flussi attivi. Giusto nel merito; **`force-app/` non contiene alcun metadato
  Flow**, quindi non esiste diff, revisore ne' rollback, e nulla registra in quale
  org (**#402**, nuovo).
- **`Nome Form Origine`** e' ora un impegno scritto verso il cliente, con uno scopo
  (attribuzione per form) e un meccanismo (un campo nascosto per form, con valore
  preimpostato dal cliente) - **ancora non realizzato**, in carico ad Aurel Mrruku
  senza data, nella settimana della migrazione e prima delle sue ferie.
- **WhatsApp** e' riformulato come verifica del numero su **Meta Business Manager**
  in attesa, con **Matteo Distaso** incaricato di reperire un nuovo numero - il che
  mina la motivazione con cui e' stato concesso l'admin al marketing.
- **L'invio Academy** _"puo partire da Salesforce se ci confermano quanto fatto
  finora"_ - la prima volta che qualcuno dice Salesforce, contro una condizione che
  nessuno ha definito.
- **La stima a finire e' salita da 15 a 20 giornate**, prima revisione in aumento
  dalla PEC, con la data di meta gennaio verso il cliente invariata.
- **Il #394 e' senza conferma da cinque giorni**, con solo il 9 dicembre residuo
  prima di un carico che risolve le edizioni per prodotto e data, e una correzione a
  due passi di cui ne e' stato istruito uno.

Il registro dei requisiti resta a **v1.6** per il quinto run consecutivo, ora con
otto punti davanti a un go-live impegnato col cliente che non hanno id di requisito
ne' criteri di accettazione. L'org non e' stata aperta, quindi `STATUS.md` e il suo
mirror Notion restano obsoleti, e i fatti di produzione di questa finestra - i
record di test, il cambio di mittente, il record type mergiato, la mappatura
edizione e i due flussi lead in errore - non sono stati verificati.

## Aggiornamento 09/12/2026 - una modifica normativa e finita in produzione fuori processo, e il biglietto omaggio non ha un percorso nel sistema

**`requirements-check` notturno, watermark 2026-12-07T22:00Z, due giorni** (l'8
dicembre era l'Immacolata e non ha prodotto nulla).

**La finestra cliente piu ricca dalla PEC.** `[ROMI-PIENISSIMO] - Temi aperti
biglietti`, 9 dicembre 11:01 CET, **70 minuti** con **Elena Spini, Aurel Mrruku,
Fabrizio Paganelli e Rebecca Marmo**, con **Appunti di Gemini e trascrizione
completa** — il primo artefatto testuale di una sessione Pienissimo dal 2 dicembre, e
il primo di una sessione *con il cliente* dal 19 novembre. E conservata in
[meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md](2026-12-09-temi-aperti-biglietti-transcript.it.md)
e analizzata nel
[recap](results/2026-12-09-temi-aperti-biglietti.it.md).

### 🔴 La fatturazione elettronica San Marino e stata configurata in produzione, dal vivo, e il repository non e allineato

Fabrizio Paganelli ha portato a ROMI un obbligo di cui non esisteva traccia nei
record: dal **1° gennaio 2027** la fatturazione elettronica diventa obbligatoria
anche tra societa e clienti di San Marino, e Mexal era stato attivato il **4
dicembre**. La riga `Residenza_Fiscale` di San Marino e stata quindi modificata dal
vivo, in produzione — `Sezionale_IVA__c` **1 → 5**, `Fatturazione_Elettronica__c`
**P → S** — dopo _"non si può fare il deploy in ogni caso"_ e _"allora la facciamo
direttamente in produzione"_. L'Italia e stata controllata e correttamente lasciata
invariata.

🔴 **A `52f9b95` il `Residenza_Fiscale.SM` del repository contiene ancora `P` e `1`.**
E la prima modifica in questo record in cui source e produzione **risultano**
divergenti su un campo con una scadenza normativa: a differenza dei metadati dei
Flow, il file e nel repository, e il prossimo deploy che lo includa annullerebbe
l'impostazione. Nessuno ha menzionato il file in source. Nessun commit, nessun record
di deploy, nessun id di requisito, nessun test → **[#404](open-items.it.md)**, nuovo.

### 🔴 Il biglietto omaggio e stato deciso, e poi si e scoperto che non e realizzabile

🟢 **Il caso dei ~50 biglietti Academy e chiuso e il numero ha finalmente una
derivazione.** E una sola edizione — l'**Academy 2026** — e riguarda clienti che
hanno pagato senza partecipare; la decisione del cliente e **biglietti omaggio per
l'Academy 2027**, il che elimina la dipendenza dalla nota di credito non sviluppata e
**non** rientra nel carico del 10-11 dicembre.

🔴 **Ma non esiste un percorso a valore zero.** Elena Spini ha provato la scorciatoia
che si dava per esistente e _"obiettivamente non si crea sto cavolo di ordine"_:
DocuSign e il trigger dell'ordine e non esiste un modo manuale per attivarlo, mentre
la fattura a zero _"non è contemplata nei sistemi contabili come Mexal"_. Alle
**18:20:15Z** il cliente ha ricevuto una **procedura manuale in sette passaggi**, il
cui passaggio 5 fa forzare a mano le righe d'ordine a `pagato` alla sua
amministrazione su ~50 record reali; l'automazione e proposta come _"primo passaggio
della Fase 2"_, che non ha sviluppatori → **#405**, nuovo. 🔴 Nella stessa mail un
tampone dice al cliente di **sostituire temporaneamente il referente principale** per
sopprimere la mail del preventivo, con _"il rischio è lasciare il database sporco"_
dichiarato e nessun presidio associato → **#406**, nuovo.

🔑 **La posizione di ROMI sul perimetro e ora per iscritto** — _"elena è un flusso
nuovo"_, _"altrimenti questo progetto non finisce mai"_, _"prima voglio un documento
dove verrà definito cosa si deve fare"_ — e il confine ha tenuto: dentro la Fase 1
restano solo lo scadenziario e la nota di credito.

### 🟢 Il go-live ha una data detta dal cliente, e 🔴 il ripiego cade ancora nell'assenza

Fabrizio Paganelli, sulla registrazione: _"se riusciamo **lunedì 14 siamo live, sennò
martedì 15**"_, preceduto da un allineamento di gruppo **venerdì 11 dicembre**. 🔑 La
prima volta dalla PEC che una data arriva dal lato cliente. 🔴 Aurel Mrruku ha detto
_"io dal 15 al 18 non c'[i sono]"_ nella stessa call e il gruppo ha accettato la
copertura fino al 14. 🔴 L'export atteso per il 10 viene sollecitato per
**telefono**. 🔴 **Nessuna mail in entrata dal cliente da diciannove giorni.**

⚠ **Gemini colloca tutta la call a gennaio.** La trascrizione non nomina alcun mese,
il 14 dicembre 2026 e un lunedi e l'assenza del 15-18 dicembre e gia a record: il
mese e un'inferenza del riassunto automatico e **non** e prova di uno slittamento.

### 🟢 Risolto, e 🔴 dichiarato ma assente

🟢 **Il #394 e risolto.** La mappatura edizione e stata ripristinata da **Aurel
Mrruku** alle 14:22 CET del 9 dicembre — sette giorni in ritardo, e non da Anita Aga,
a cui era stata affidata con una DM di due righe il 2 dicembre e che non ne ha mai
dato riscontro in cinque sweep. Elena Spini l'ha chiesto direttamente e ci sono voluti
sei minuti.

🔴 **Il record type e il campo marketing non sono nel repository.** Aurel Mrruku
riferisce _"la struttura l'ho fatto in uat e l'ho portato sul branch per il deploy in
prod"_, e non esiste **alcun commit su alcun branch** dopo `52f9b95`, nessuna nuova
pull request, e `DevAnita09/12` non ha commit propri. Il vincolo _senza campi
obbligatori_ e stato indirizzato; quello _visibile solo da app Marketing_ **non e
implementabile come dichiarato** (_"ma rt se non mi sbaglio non centra con l'app"_) e
la regola provvisoria e il suo opposto. Un deploy in produzione e previsto per il
**10 dicembre**, dietro un check del project manager e non una code review →
**#395, #401**.

### 🔴 E lo stack dei lead pubblici e cresciuto di nuovo

Salesforce CMS ha pubblicato _"Copia di Pienissimo Pro - Form Home"_ alle
**18:51:35Z** — lo stack esteso per **duplicazione** mentre entrambi i flussi lead
esistenti continuano a fallire con `DUPLICATES_DETECTED`. 🟡 Otto minuti dopo Elena
Spini ha posto per la prima volta la domanda sulla causa — come debba comportarsi il
controllo per un lead che e in realta un contatto di un'azienda esistente — e Aurel
Mrruku l'ha rinviata al giorno successivo → **#398, #399**.

### 🔑 Due fatti che chiudono questioni di migrazione invece di aprirne

🟢 **I biglietti delle edizioni passate non contengono partecipanti** — solo l'ordine
e il referente aziendale, perche i rappresentanti del cliente non hanno completato
l'inserimento dei nominativi — quindi la chiusura massiva e l'unica strada anche in
principio, e 🟢 **le presenze agli eventi passati si consulteranno nel sistema
precedente**, che il cliente mantera attivo su un'unica licenza master a pagamento
senza data di fine dichiarata. 🔴 L'aggiornamento massivo a `Utilizzato` che da questo
dipende e finito nella lista azioni **senza responsabile**, e Aurel Mrruku ne ha
nominato per la prima volta la modalita di guasto: il 1° gennaio l'invio
raggiungerebbe tutti i clienti che hanno mai comprato un biglietto Academy →
**#390**.

🔴 **Sei delle quattordici azioni prodotte da questo meeting non hanno un
responsabile, e sono tutte quelle tecniche.** Il registro dei requisiti resta
invariato a **v1.6** per il sesto run consecutivo, ora con **undici** item non
registrati davanti a un go-live impegnato col cliente.

---

## Aggiornamento 10/12/2026 - i dati sono entrati, e i form pubblici si sono rivelati bloccati dal nostro stesso codice

**L'export che il progetto rincorreva per telefono e arrivato il 10 dicembre ed e
stato caricato in produzione lo stesso giorno. Nella stessa finestra il team marketing
del cliente ha segnalato che nessuno sa mostrargli come un form pubblico diventa un
Lead, la vera causa dei fallimenti dei form e stata trovata in questo repository, e due
controlli di produzione sono stati spenti per rendere possibile il caricamento, senza
che nessuno abbia in carico il loro ripristino.**

### 🟢 La tappa di migrazione promessa dal cliente e stata rispettata

Quattro mail in ingresso dal cliente prima delle 09:00 — account, articoli, referenti e
lista locali — poi gli ordini, un file respinto, una correzione e **cinque risposte
scritte entro le 16:29:00Z**. Si chiudono **diciannove giorni senza posta in ingresso
dal cliente**.

**Caricato in produzione lo stesso giorno** (→ **#407**), con chiave il codice cliente
Mexal:

- **48 nuove aziende**, **10 aggiornate** (ragione sociale, indirizzi, email, ATECO, id
  Zoho), **nessun invio a Mexal**, agente non modificato sulle aziende esistenti;
- **177 nuovi ordini** con righe, tranche e **biglietti**, **nessun ordine inviato a
  Mexal e nessuna mail ai clienti**;
- riapplicate le regole di novembre — agente dal file, **codice pagamento 4 → 12 su 29
  ordini**, **data tranche 01/01/2021 lasciata com'e su 75**;
- **22 cambi agente** poi applicati dopo la conferma del cliente: _"Ho aggiornato tutto
  in prod"_.

🔴 **Il primo file degli ordini e stato respinto con numeri alla mano**: 188 righe senza
alcuna data tranche, e sul resto l'importo dell'ordine scritto nella colonna della data
tranche. `rev_01` e arrivato 25 minuti dopo.

🔑 **Il resto avviene da solo.** _"Le fatture di questi ordini verranno collegate dalla
sincronizzazione notturna con Mexal. Gli ordini pagati passeranno quindi a Incassato e
i loro biglietti a Disponibile"_ — alle **05:00**. ⚠ L'analisi su quali ordini caricati
siano gia pagati e **dovuta e non assegnata**, e lo spegnimento dei flussi di invio e
stato proposto e lasciato indeciso.

### 🟢 Tre decisioni del cliente per iscritto

- **Le venti aziende di test in produzione possono essere cancellate**, con ordini,
  referenti, opportunita e locali — _"Ok, cancellate pure tutto per le aziende di
  test"_ (→ **#409**). La prima autorizzazione scritta a una bonifica che questo
  progetto abbia avuto, e **non ancora eseguita**.
- **Le 457 aziende senza partita IVA non verranno importate** — _"Potete non importarle
  anche perche non ci sono ordini collegati"_ (→ **#410**, risolto).
- **Lo storico dei duplicati non va spostato** — _"No lo storico non va spostato"_.

### 🔴 Sei clienti esistono ora due volte, deliberatamente

Sei aziende sono arrivate con un **nuovo codice Mexal per una partita IVA gia presente
in Salesforce**. Il codice e generato dal sistema, quindi una modifica non puo crearne
uno nuovo; la lettura data nella call interna e che le anagrafiche siano state
cancellate e ricreate in Mexal. 🔴 **Le anagrafiche Salesforce vecchie portano le
fatture, lo scadenziario e gli ordini** — 13 ordini, 20 referenti e 4 locali sulle sei
— e il cliente ha stabilito che lo storico resta la. 🔴 **Quale codice Mexal sia valido
e stato chiesto e non e stato risposto** → **#408**.

### 🔴 Due dei quattro registri non sono arrivati

`Anagrafica REFERENTI` dice _"vi giro i referenti"_ e **non porta alcun allegato**; la
lista locali e arrivata e **non ne e stato fatto nulla**; l'anagrafica articoli e stata
dichiarata sincronizzata **a memoria** — _"se non ricordo male"_ — e mai verificata →
**#416**. Il freeze e l'**11 dicembre**, e **177 ordini con i loro biglietti sono ora
caricati prima dei loro referenti**.

### 🔴 I fallimenti dei form sono causati dal nostro stesso Apex

Un errore di flusso Salesforce alle **14:51:57Z** su un **quarto** form pubblico,
`Richiesta Info Diretta 15/12/2026`, e fallito su `Create_Lead` con
`FIELD_CUSTOM_VALIDATION_EXCEPTION: Esiste gia un Lead aperto con la stessa Partita IVA
oppure con la stessa email e lo stesso telefono.`

🔑 **Quella stringa e in questo repository**, in `LeadConversionTriggerHandler`,
sollevata con `addError`. Blocca sui **Lead aperti non convertiti** che corrispondono
sulla partita IVA normalizzata, oppure su email **e** telefono insieme. 🔴 Il
fallimento e quindi **Lead contro Lead**, non Lead contro Contatto; _"la validation
rule e standard, non abbiamo creato noi nada"_ e errato; e **abbassare le duplication
rule standard non lo rimuove** → **#412**, che corregge **#399**.

### 🔑 Il disegno form → Lead, concordato settantanove giorni dopo la prima domanda

Sabatino Rinaldi ha segnalato che il suo team marketing _"non hanno idea"_ di come una
compilazione di form diventi un Lead o un'Opportunita, e _"lo vuole vedere ora"_. 🔴
Nessuno dei due partecipanti ROMI sapeva dirlo — _"non lo sapevamo neanche noi"_ — e il
lavoro era stato fatto da una sviluppatrice che non era in call.

🔑 **Elena Spini ha poi trovato l'impegno nel Blueprint**, §6.1.1: _"Se invece un
cliente gia esistente manifesta una nuova richiesta, questa entra direttamente come
opportunita senza passare da nuovo lead"_, con _"matching su email + partita IVA"_ —
dopo che Aurel Mrruku aveva detto _"Non ce l'hai per scritto"_.

**Concordato:** far entrare ogni Lead da form; un trigger verifica un Account con quella
partita IVA e un Contatto con quella email; se entrambi corrispondono, converte in
**sola Opportunita**, record type `Standard`, owner e agente dall'Account; senza match
sulla partita IVA resta un Lead. Risponde a **#163** e rovescia **#100**.

⚠ **Verificato sul sorgente**: il percorso Account e realizzato, ma il match sul
Contatto richiede **account + email + telefono**, quindi un form senza telefono crea un
secondo Contatto — non il match sulla email che il Blueprint promette. 🔴 **Va
sviluppato e testato direttamente in produzione l'11 dicembre** per una demo al cliente
alle **16:00 CET** → **#414**.

### 🔴 Due controlli di produzione sono spenti e nessuno ne ha in carico il ritorno

Per eseguire il caricamento sono stati **spenti i flussi di creazione di Account, Lead
e Contatti** e si e ordinato di **abbassare le duplication rule standard**. 🔴 E la
forma realizzata del rischio che **#307** porta dal 30 ottobre — _"solo per l'import"_,
senza passo di riattivazione — a quattro giorni dal go-live e a cinque dall'assenza del
referente tecnico. 🔴 I form pubblici sono attivi mentre i flussi di creazione sono
spenti, e il team marketing del cliente ci sta provando sopra → **#413**.

### 🟢 Il flusso inverso dello scadenziario e realizzato, e non mergiato

La **PR #134**, aperta alle 16:47:56Z, porta i primi commit umani dal 7 dicembre: il
layout del record type marketing, **`Nome_Form_Origine__c`** sul Lead (Testo(255),
popolato tramite un campo nascosto del form — chiude la domanda sull'API name in
**#401**), e l'intera **automazione di storno pagamento** per **#388** — un flag di
storno sulla riga d'ordine, un flag di sospensione aggregato sull'Ordine sotto lock
`FOR UPDATE`, una notifica personalizzata e **i biglietti riportati indietro su tutta la
tranche**. 🔑 **Il primo codice del progetto che riporta indietro un biglietto**, cosa
che **#331** registra come impossibile. 🔴 Una sola PR non revisionata, due modifiche
non correlate, **nessun id di requisito** → **#415**.

### 🟢 L'invio dei biglietti non partira stanotte

La condizione di invio e stata enunciata a voce ed e ora a verbale: la mail parte solo
mentre **`Data invio biglietto` e anteriore a `Inizio evento`**. Academy 2027 ha
**31/12/2027**, quindi non parte nulla. 🔴 **La sicurezza e accidentale** — il cliente
dovra spostare quella data, e quando la sposta tutti i biglietti pagati dell'edizione
partono insieme (**#390**). 🔴 Altre tre edizioni 2027 **non hanno date affatto** e Sold
Out 2027 invia dieci mesi dopo il suo evento → **#411**.

🔴 **Il registro dei requisiti resta intoccato alla v1.6 per la settima volta
consecutiva**, ora con **diciotto** item non registrati davanti a un go-live preso con il
cliente — fra cui la macchina a stati dello storno pagamento.

---

## Aggiornamento 11/12/2026 - la migrazione si e chiusa, il go-live e stato dichiarato, e tre cose per cui la demo non era stata convocata

**Il giorno in cui il progetto ha ottenuto una data di go-live che non si e qualificata.**
Elena Spini al cliente alle 17:18:35Z: _"tutta la migrazione e stata conclusa … **da
lunedi 14/12 i tutor potranno utilizzare la piattaforma**"_ — la prima dichiarazione di
go-live senza condizioni prodotta da questo progetto, senza data di ripiego → **#417**. Si
appoggia a lavoro realmente eseguito e verificato: i 177 ordini del 10 dicembre hanno
avuto fatture e scadenze collegate, **18.582** biglietti delle edizioni passate sono stati
chiusi a `Utilizzato` con le loro 9.076 inviti `Completed`, 22 ordini non saldati sono
passati alle edizioni 2027, l'automazione lead e i metadati marketing sono arrivati in
produzione, e il cliente ha risposto per iscritto a ogni domanda aperta sul caricamento.

### Cosa si e chiuso

🟢 **Il caricamento ordini e chiuso** → **#407**. Aurel Mrruku, 16:29:05Z: _"Per noi la
parte ordini e biglietti delle edizioni passate e chiusa."_ 🔑 **E ha portato alla luce
una proprieta stabile dell'integrazione:** _"la sincronizzazione notturna non torna sulle
fatture gia importate"_ — quindi un ordine caricato dopo la sua fattura non si riconcilia
mai da solo. Mexal e stato riletto **dal 1 ottobre** e le fatture ricollegate a mano; la
stessa condizione aveva lasciato scollegati **99** ordini della migrazione di novembre,
ora collegati (72 `Incassato`, 27 `Fatturato`). **Solo letture su Mexal, nessuna
scrittura.** Comunicati al cliente: 102 ordini con fattura, 122 scadenze, 78 `Incassato`,
24 `Fatturato`, 75 ancora `Ordinato`, 160 biglietti `Disponibile`, **nessuna mail ai
clienti**.

🟢 **La chiusura delle edizioni passate e stata eseguita** → **#390**. Undici edizioni,
18.582 biglietti a `Utilizzato`, `Data_CheckIn__c` lasciato vuoto perche una chiusura
massiva non possa essere confusa con un check-in reale. 🔑 **Due lacune del record sono
state chiuse dalla call col cliente:** la conferma sui quattro ordini senza fattura e
arrivata **in call**, non per mail; e la data di scadenza `01/01/2021` su 645 righe Mexal
e una **convenzione del cliente per gli ordini non ancora fatturati** — _"per gli ordini
che devono essere ancora fatturati abbiamo messo a 1121"_ — non un dato sporco.

🟢 **Il flusso di storno dello scadenziario e in produzione** → **#415**. PR #134 mergiata
alle 15:01:47+01:00. 🟢 **Le note di credito sono costruite** → **#425**, **#389**:
`Nota Credito` e `Riga Nota Credito`, due LWC e un'azione che annulla i biglietti
collegati alle righe ordine selezionate, nella PR #136. 🔑 **Entrambe le meta della
richiesta del cliente del 20 novembre esistono ora in codice.** 🟢 **WhatsApp e
sbloccato** e un template e presso Meta → **#426**, **#382**.

### Cosa ha prodotto la demo

🟢 **Il percorso da form a Lead e stato dimostrato** a sei persone di Pienissimo, 01:07:17
→ **#414**. Una compilazione la cui partita IVA corrisponde a un'azienda nota viene
agganciata a quell'azienda, con il contatto creato se la persona e nuova; una partita IVA
sconosciuta genera un lead; e _"vince sempre l'account perche l'account e gia stato
consolidato"_. **I criteri di accettazione esistono per iscritto per la prima volta.**
⚠ Sabatino Rinaldi, che aveva sollecitato la sessione, non ha partecipato.

🔴 **E tre risultanze per cui non era stata convocata.**

1. 🔴 **ROMI ha indicato al cliente come aggirare la chiave del match** → **#419**. Per
   consentire form brevi: nascondere `Azienda` e `Partita IVA` e precompilarli — la partita
   IVA con un valore **dinamico**, _"perche noi facciamo un check su partita IVA quando si
   genera un lead"_. 🔴 **Quel controllo era stato rimosso dalla produzione venticinque
   minuti prima** dal rilascio di ROMI stesso → **#412**. Una partita IVA generata
   garantisce che il match non avvenga mai, come Elena Spini ha detto in call, e cio e
   l'opposto del requisito per cui il disegno esiste.
2. 🔴 **Il test del form condotto dal cliente non ha prodotto nulla** → **#421**. Il form
   `Diretta`, ricostruito e inviato dal vivo con una partita IVA inventata, non ha creato
   alcun record dove era atteso un lead; un lead `Standard` e arrivato nella stessa
   finestra. _"Non so che dirti io qua, sinceramente."_ Rinviato a lunedi — il giorno del
   go-live. 🔴 **E non e diagnosticabile da fuori, perche una compilazione rifiutata non
   lascia alcuna traccia** → **#420**.
3. 🔴 **Il marketing ha modificato a mano in produzione l'edizione di un biglietto pagato**
   con l'utenza admin → **#424**, **#397**. L'hanno dichiarato e hanno chiesto se fosse
   corretto. L'edizione e scelta una volta sola alla creazione; ROMI ha dovuto cancellare e
   ricreare 37 ordini per spostare i biglietti tra edizioni.

### Cosa e arrivato dopo

🔑 **Un nuovo requisito, novanta minuti dopo l'annuncio del go-live** → **#418**. Rebecca
Marmo, per iscritto: un funnel di invio parallelo per l'anno accademico precedente con
testi e-mail e WhatsApp propri, un tag `EDIZIONE SALTATA` sugli asset non in
`PARTECIPATO`, e `NON PARTECIPATO` se saltano di nuovo. Origine indicata in call: Daniela
Morgese. ⚠ **Introduce stati dell'asset che la macchina a stati non ha, e la chiusura
eseguita poche ore prima ha rimosso la distinzione su cui il tag si baserebbe.** La call
del 14 dicembre serve a decidere se sia un extra.

🔴 **Un errore di flusso in produzione alle 20:27:05Z** → **#423**. `Update_Lead_Consent`,
versione 6, attivo, in errore su `Opt_In` con _"L'indirizzo non e valido"_, eseguito come
utenza di integrazione con record nullo. **E arrivato dopo che tutti erano andati via e non
e stato preso in carico.**

### Cosa entra in esercizio irrisolto

🔴 **L'unico sviluppatore che conosce la migrazione la prossima settimana c'e solo lunedi**
— _"io settimana prossima ci soono solo lunedi"_. 🔴 **Due dei quattro registri non sono
mai arrivati**: la mail dei referenti e ancora senza allegato e nessuno l'ha richiesto,
secondo giorno, e la lista locali non e caricata → **#416**. 🔴 **Le date di invio dei
biglietti 2027 sono tutte sbagliate e il cliente ha scelto di lasciarle** — _"le date
invio biglietto sono tutte da aggiornare"_ — quindi l'unica cosa che impedisce un invio
massivo e una condizione che intendono cambiare → **#411**. 🔴 **Le picklist di
`Categoria` sono incomplete, e due valori offerti dai form generati non esistono in
nessuna delle due org**, cosa che perde la richiesta in silenzio → **#422**. 🔴 **I ~50
biglietti Academy 2026 sono stati chiusi con gli altri e sono ora indistinguibili** →
**#400**.

🔴 **Il registro dei requisiti e intoccato a v1.6 per l'ottava run consecutiva**, ora con
**diciannove** punti non registrati — tra cui una macchina a stati di storno pagamento
attiva in produzione e un motore di note di credito in review. 🔴 **Tre pull request sono
state mergiate senza review**, una delle quali 26 minuti dopo l'apertura.

## Aggiornamento 14/12/2026 - giorno del go-live: il cliente ha iniziato a usarla, ha ritirato un requisito, e tre cose si sono rotte

**La piattaforma si e aperta ai tutor come dichiarato, e il primo giorno ha prodotto un
proprio verbale.** Sono successe tre cose distinte, nessuna delle quali pianificata: il
cliente ha confermato in riunione di aver davvero iniziato a usare Salesforce, ha
ritirato il nuovo requisito sollevato tre giorni prima, e la produzione ha prodotto il
suo primo difetto visibile al cliente — con l'unico sviluppatore indisponibile da quella
mattina.

### 🟢 L'adozione, dichiarata per la prima volta

Rebecca Marmo, alla sessione delle 11:00, interpellata direttamente sull'uso di
Salesforce: _"la domanda e pericolosa, non ti rispondo neanche si **per scaramanzia**,
pero si, **hanno iniziato a utilizzarlo**"_ — Elena Spini: _"Mi devo aspettare un'altra
PEC?"_ → **#417 risolta**, e la domanda che **#387** porta dal 30 novembre ha risposta.
⚠ E di seconda mano: il marketing che riferisce sull'ufficio commerciale. 🔴 **La presa
d'atto scritta del cliente sul go-live non e mai arrivata, per nessuna data.**

### 🟢 La richiesta di invio differenziato e stata ritirata, non concessa

→ **#418**. La riunione convocata per deciderla si e tenuta alle 11:01 **senza Aurel
Mrruku**. Elena Spini ha contestato la tempistica, non il merito — a un mese dall'invio,
contro un flusso gia costruito — e Rebecca Marmo ha accettato: _"facciamo **un invio
unico. Amen.** E poi dopo sistemeremo la cosa"_. **Un invio unico per i ~50 biglietti
Academy adesso; il funnel parallelo rinviato ai "prossimi eventi", con un ulteriore
invio gia previsto per i primi di febbraio.**

🔑 **ROMI ha concesso due cose in cambio:**

- **Un booleano edizione saltata sul biglietto** → **#429**. _"lato nostro sara
  semplicemente vi aggiungiamo un flag true e poi voi fate tutte le regole che volete"_.
  ⚠ Quattro nomi proposti, nessuno scelto; quando va alzato, rinviato; il secondo salto
  non ha rappresentazione, perche un booleano non puo portare un conteggio.
- **`data inizio evento` e `data fine evento` nella mail dei biglietti** → **#430**.
  L'unico campo `data evento` restituisce il primo giorno e i clienti rispondono
  chiedendo degli altri. ROMI modifica il primo template, il cliente lo riporta sugli
  altri dieci. ⚠ Non e stato accertato se il campo di fine evento esista, e le quattro
  edizioni 2027 non hanno alcuna data (**#411**).

🔑 **Il biglietto viene riemesso, mai modificato** — _"non dite biglietto vecchio perche
il biglietto e sempre nuovo"_ — il che risolve il secondo punto di **#418** a favore di
ROMI e ribadisce il percorso corretto dopo **#424**.

### 🔴 Cosa si e rotto, in ordine

| Ora | Cosa | Punto |
| --- | --- | --- |
| 09:12:12 CET | Il responsabile tecnico diventa indisponibile, non pianificato, senza rientro dichiarato | **#428** |
| 15:43-15:52Z | **Undici** notifiche del flusso consensi in produzione, una submission ritentata dieci volte | **#423** |
| 16:01:21Z | La prima segnalazione del cliente: un'utente senza i privilegi per creare un evento a calendario | **#427** |

🔑 **#423 e ora diagnosticata.** Le notifiche portano un `consent_import_errors.csv` che
nomina il valore in errore — e anche quella dell'11 dicembre ne aveva uno, non aperto
dallo sweep precedente. 🔒 I valori sono dati personali e non vengono copiati. In
entrambi i casi e un **numero di telefono**, non una mail: l'11/12 un numero con prefisso
internazionale e troppe cifre per essere reale, il 14/12 un normale cellulare italiano in
formato nazionale senza prefisso. **Quindi l'azione di consenso rifiuta telefoni
malformati, con ogni probabilita perche nulla normalizza il numero prima della
chiamata** — ⚠ dedotto dalla forma dei due valori, **non verificato in org**. Le dieci
notifiche del 14/12 portano lo stesso valore: **una sola submission ritentata dieci volte
in nove minuti, non dieci persone.**

🔴 **#427 e un permesso di creazione a livello di oggetto o record type**, sollevato al
salvataggio. E l'immagine speculare di **#397** e **#363** — l'utenza marketing ha i
permessi di admin perche i requisiti di profilazione non sono mai arrivati, mentre questi
utenti non riescono a creare un record, e nessuna delle due popolazioni e mai stata
specificata. 🔴 **Quattro delle cinque caselle del cliente in copia sono nuove per questo
progetto**, ed e la prima prova di chi sia davvero in org (**#356**).

🔴 **Nulla e stato risposto.** Tutte le notifiche e la mail del cliente erano ancora non
lette alle ~21:40Z, perche l'unico destinatario e assente (**#428**).

### 🔑 Cosa chiude la Fase 1, detto dalla project manager

Elena Spini, di sua iniziativa: _"il nostro obiettivo adesso e lavorare su
**scadenziario e nota di credito**. Questi, detti da Daniela, sono **i punti che
mancavano per chiudere la fase uno**"_ → **#386**. Coincide con cio che e in lavorazione —
il flusso inverso dello scadenziario mergiato nella PR #134, gli oggetti nota di credito
non revisionati nella PR #136 (**#425**). **Indicati come Fase 2 nello stesso passaggio:**
il tema infopoint / check-in, _"multiedizione, multiingresso"_ e il funnel di invio
differenziato. ⚠ Il perimetro di Fase 2 era in revisione interna lo stesso giorno —
`Pienissimo_Offerta_Fase_2_V_4.1.pptx` modificata alle 14:14:35Z — e poi va portato a
Daniela Morgese con Angelo Pastorelli.

### Inoltre, a verbale

- 🔴 **L'utenza marketing puo modificare stato, edizione e campagna dell'asset** →
  **#397**, **#424**. _"si puo fare sia con marketing che con amministrazione"_, e il
  costo e stato finalmente dichiarato: _"se tu mi modifichi un record esistente **perdi
  lo storico**"_, senza generare alcun biglietto.
- 🔴 **I template WhatsApp dei biglietti sono undici, non uno, e il loro stato di
  approvazione e ignoto a entrambi i ROMI presenti** → **#426**. Il responsabile, Matteo
  Distaso, non c'era. L'invio Academy ne dipende questa settimana.
- 🔴 **Il giro omaggio con aggiramento di DocuSign parte questa settimana** — circa
  cinque persone del cliente che creano dieci ordini manuali ciascuna, sostituendo un
  contatto interno come firmatario del preventivo → **#400**, **#405**, e una nuova nota
  di rischio. 🔑 Ha anche accertato che un `prodotto omaggio` **esiste** in anagrafica ed
  e in uso commerciale ordinario.
- ⚠ **Il disegno di prodotto e campagna per l'omaggio e irrisolto** — quattro proposte,
  tutte contestate, chiuse su farle entrambe _"per estrema sicurezza"_ senza che nulla
  sia stato messo per iscritto, assegnato o datato.

🔴 **Nessuna attivita git o GitHub in tre giorni.** La PR #136, che contiene meta di cio
che chiude la Fase 1, e aperta e non revisionata dall'11 dicembre alle 16:50:23Z.
🔴 **Il registro dei requisiti e intoccato a v1.6 per la nona run consecutiva**, ora con
**ventitre** punti non registrati.

---

## Aggiornamento 16/12/2026 - il cliente ha chiesto dodici cose, ROMI ne ha corrette altre tre e non gliene ha comunicata nessuna

**La terza giornata lavorativa ha rotto il silenzio di cinque giorni in entrambe le
direzioni insieme.** Il cliente ha inviato **dodici richieste distinte in tre ore e
mezza**, tutte nate dai tutor che usano la piattaforma su lavoro reale. ROMI, per la
prima volta dall'11 dicembre, ha scritto codice: sette commit, due pull request unite e
tre dei difetti aperti della settimana chiusi nel sorgente. 🔴 **E non una parola e
tornata a Pienissimo.**

### Le dodici richieste, e la decisione di non rispondere

Fabrizio Paganelli ha chiesto una call alle **11:35:32Z** — _"in questi primi giorni di
utilizzo di Salesforce, stiamo raccogliendo da parte dei Tutor varie segnalazioni"_.
Elena Spini ha fissato **lunedi 21 dicembre, 12:00-13:00 CET** sedici minuti dopo. Poi
le richieste sono arrivate comunque, tra le 13:13:30Z e le 16:48:57Z, ciascuna con il
proprio oggetto: note e tag su Lead, Account e Opportunita
([OI-435](../notes/items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)),
righe prodotto ripetute per la gestione delle tranche
([OI-436](../notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)),
una pagina iniziale per utente
([OI-437](../notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)),
il mandato RID sull'Account
([OI-438](../notes/items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)),
una gestione per il cambio di ragione sociale
([OI-439](../notes/items/OI-439%20There%20is%20no%20agreed%20handling%20for%20a%20change%20of%20ragione%20sociale.md)),
il nome del referente sul preventivo
([OI-440](../notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)),
un nuovo tipo di record Opportunita
([OI-441](../notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)),
un salvataggio Lead bloccato
([OI-442](../notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)),
una finestra prodotti che nasconde le proprie righe
([OI-443](../notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)),
due cifre sull'elenco correlato dei bundle
([OI-444](../notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)),
una modifica di testo
([OI-445](../notes/items/OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md))
e un ordine in errore con la richiesta di un report anomalie
([OI-446](../notes/items/OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)).

🔴 **Internamente il blocco e stato trattenuto.** Elena Spini ad Aurel Mrruku, 15:32:51
CET: _"per ora per le cose di Fabrizio **prendiamo tempo** gli ho detto che le vediamo e
**ne parliamo lunedi**"_, con solo _"quelle 4"_ del suo tracker da fare nel frattempo.
🔴 **Nessuna triage classifica alcuna delle dodici** come Fase 1, manutenzione o change
request — e il perimetro di Fase 1 si e chiuso il 14 dicembre. Vedi
[OI-434](../notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).

### 🟢 Cosa e stato costruito

🟢 **La PR #136 e stata unita** alle 13:43:05Z dopo cinque giorni di apertura, e la
**PR #137 aperta e unita in quattro minuti** alle 13:56:06Z. Cinque commit di Anita Aga,
entrambi i merge di Aurel Mrruku.

- 🟢 **`8b425b2` chiude due dei rifiuti autorizzativi della settimana in un colpo solo**,
  aggiungendo `EditEvent` e `CreateCustomizeFilters` al **permission set `Agente`**.
  🔑 Cio da un nome al permesso dietro il fallimento del calendario del go-live
  ([OI-427](../notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md))
  ed e **esattamente il permesso ed esattamente la popolazione** che il
  [OI-432](../notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)
  aveva indicato come ipotesi il giorno prima. Il perimetro e stato ristretto
  deliberatamente: viste elenco per i tutor, **non** la gestione di quelle pubbliche.
- 🟢 **`2b83aff` corregge tutti e tre i difetti del contratto CORSI** — le date a pag. 4
  e 8 tramite un nuovo attributo `documentDate`, le coordinate bancarie sotto la
  modalita di pagamento, e la firma mancante tramite un'**ancora DocuSign `/sig1/`**, che
  e la risposta a dove stesse quel guasto
  ([OI-431](../notes/items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)).
  🔒 Gli identificativi bancari non sono riprodotti in questo registro.
- 🟢 **`940143d`** mette un elenco correlato Note sulle record page di Lead e
  Opportunita, 37 minuti dopo la richiesta del cliente.
- 🟢 **`3ba0ee0`** revoca ai tutor la lettura degli oggetti nota di credito e dei flag di
  storno — 🔑 **quindi le note di credito non sono deliberatamente destinate ai tutor**
  ([OI-425](../notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
- 🟢 **Il referente tecnico e rientrato** un giorno prima del dichiarato, ha letto la mail
  del cliente, si e sentito con Anita Aga e ha fatto entrambi i merge
  ([OI-428](../notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md),
  risolto). ⚠ Le ferie del 15-18 dicembre che aveva annunciato restano inspiegate.

### 🔴 Quanto e costato che nessuno guardasse la produzione

- 🔴 **`LeadConversionTrigger` ha fallito due volte**, alle 10:57:21Z e alle 15:49:02Z,
  entrambe con `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` sull'Opportunita appena
  creata dalla conversione. Non gestita, senza catch, senza log, dentro una sola casella
  non letta
  ([OI-447](../notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)).
- 🔴 **Il flusso dei consensi ha inviato circa cento notifiche in cinque minuti** dalle
  16:20:11Z, una delle quali riporta `Errori: 29`. 🔑 Si tratta di un'**operazione
  massiva, non di traffico da form**, e nessuna fonte dice cosa sia stato eseguito
  ([OI-423](../notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)).
  🟢🔑 Ha pero risolto un'incertezza di lunga data: due campioni indipendenti collocano il
  fuso di visualizzazione dell'utente in esecuzione **esattamente otto ore indietro
  rispetto a UTC**, confermando US Pacific.
- 🔴 **Il cliente ha chiesto per nome la superficie d'errore mancante** — _"c'e la
  possibilita di avere un report anomalie?"_ — ossia la lacuna che il
  [OI-420](../notes/items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)
  registrava sui form, ora segnalata sugli ordini dal responsabile di progetto del
  cliente stesso.

### 🔴 San Marino e andato indietro

L'unico commit a forma di rilascio della giornata, **`931528f`** _"Deployment to prod
modification"_, ha riscritto `MexalIntegrationTest.cls` perche verifichi contro il record
`Residenza_Fiscale__mdt` invece dei letterali `P` e `1` — **e non ha riportato nel
sorgente i valori di produzione**. Il record di custom metadata nel sorgente contiene
ancora le impostazioni pre-normativa, `customMetadata` e distribuibile, e i letterali
erano l'unica cosa nel repository che dichiarasse cosa San Marino debba inviare.
**Sedici giorni all'obbligo del 1 gennaio**
([OI-404](../notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)).

---

## Aggiornamento 15/12/2026 - la prima giornata ordinaria di una piattaforma in esercizio: il cliente segnala, ROMI risponde a due su tre, e quella che richiede l'org aspetta

**La seconda giornata lavorativa non ha prodotto riunioni, commit o documenti — e ha
prodotto il piu ricco insieme di segnalazioni del cliente presente in questo registro.**
Fabrizio Paganelli ha inviato tre mail in quattro ore, tutte nate dall'uso reale della
piattaforma. ROMI ha risposto a due entro novanta minuti. La terza e ancora senza
risposta, e la differenza sta nel fatto che rispondere richiedeva aprire l'org.

### 🟢 Il rifiuto del calendario del go-live e diagnosticato, e riguarda tutti gli utenti

Elena Spini a Fabrizio Paganelli, **15 dicembre 09:02:10Z**, in copia le stesse cinque
caselle del cliente della segnalazione originale:

> _"si **e un problema del profilo Agente, quindi comune per tutti**. Vi aggiorno non
> appena avremo risolto."_

🟢 **Questo risponde alla domanda effettivamente posta il 14 dicembre**: non un utente
ma il **profilo Agente**, quindi tutti i tutor che lo portano. 🔑 Conferma anche la
classe del difetto letta dallo screenshot: un **permesso di creazione a livello di
profilo**, non una regola di validazione e non un flusso. ⏱ Diciassette ore dalla
segnalazione alla risposta, nella prima ora lavorativa successiva.

⚠ **E la diagnosi di ROMI, dichiarata al cliente e non verificata sull'org**, e non
vengono nominati ne il permesso specifico ne l'oggetto. 🔴 **Non e risolto**: _"Vi
aggiorno non appena avremo risolto"_ non porta ne data ne responsabile.

### 🔴 Un secondo rifiuto sulla stessa popolazione, e questo e rimasto senza risposta

Fabrizio Paganelli, **11:35:58Z**, oggetto `Filtri in Preventivi`:

> _"ci segnalano i tutor che **vedono tutti i clienti** (anche quelli che non sono
> clienti loro) e **questo non sarebbe un problema**. Per facilitare la visualizzazione
> potrebbero utilizzare dei filtri ma ci segnalano che **i filtri sono bloccati**."_

🟢🔑 **Due rilevazioni, e la minore e quella che conta.** Quella parentesi e **la prima
accettazione scritta da parte del cliente della visibilita estesa dei record**. Il
modello di sharing non e mai stato concordato con il cliente, e questo ne chiude meta
per consenso anziche per progetto — ⚠ in una sola frase dentro una mail su altro, che
riguarda la visualizzazione e non dice nulla sulla modifica.

🔴 **Il rimedio a quel progetto e bloccato.** Con visibilita estesa e senza filtri, un
tutor non ha modo di restringere l'elenco ai propri clienti, quindi un comportamento
accettato diventa un ostacolo quotidiano. ⚠ **Plausibilmente ancora il profilo Agente**
— _"Create and Customize List Views"_ e un permesso di profilo come il diritto di
creare un Event — ma **in questa run nessuno ha letto il profilo**, e l'oggetto della
mail dice `Preventivi` mentre il corpo dice `clienti`, che non sono lo stesso oggetto.

🔴 **Senza risposta dopo dieci ore**, mentre le altre due mail del cliente della stessa
giornata hanno avuto risposta entro novanta minuti ciascuna. La differenza e che questa
richiede l'org.

### 🔴 Un test reale di contratto firmato ha prodotto tre carenze su tre pagine

Fabrizio Paganelli, **13:14:45Z**, oggetto `Contratto CORSI`, con in allegato
`Preventivo_00000056_-_firma_digitale.pdf` da _"un test che abbiamo fatto questa
mattina"_:

| Pagina | Carenza |
| --- | --- |
| **4** | manca la data |
| **8** | manca la data **e manca una firma** |
| **9** | vanno aggiunte le coordinate bancarie sotto la modalita di pagamento |

🔒 **Il cliente ha fornito nel corpo del messaggio gli identificativi bancari e di
conto. Non sono deliberatamente riprodotti in questo repository**: la fonte per essi e
la mail.

🔑 **Si tratta del contratto firmato, non di un'anteprima.** Il nome dell'allegato dice
`firma digitale`, quindi il documento del test e quello che arriva al cliente via
DocuSign. 🟢 **ROMI ha accettato tutti e tre i punti in novanta minuti**, Elena Spini
alle 14:26:34Z: _"procediamo ad aggiornare il contratto inserendo la data, la firma
mancante e le coordinate bancarie"_ — 🔴 **senza data, senza responsabile nominato e con
l'unico sviluppatore assente**.

⚠ **Il cliente dice _"di cui avevamo gia parlato"_** e in questo registro non risulta
alcuna segnalazione precedente di questi tre punti. 🔴 **Un secondo gruppo di
correzioni, sul contratto PPLUS, e stato promesso alle 14:31:34Z _"se riesco in
giornata"_ e non era arrivato al momento di questa run.**

### 🔑 La macchina a stati del preventivo e stata ribadita dal BBP, e nulla di essa e verificabile

Fabrizio Paganelli, **12:07:23Z**: quando il tutor invia il preventivo per accettazione,
l'Opportunita passa a _"In trattativa (prev.inviato)"_ ma il preventivo **resta** _"In
Trattativa"_ e non passa a _"In Attesa Accettazione"_ — _"E corretto?"_ 🟢
Un'osservazione dall'uso reale, al secondo giorno.

Elena Spini, **14:30:14Z**: _"e il flusso richiesto"_, poi il BBP alla lettera —

- **validita di 5 giorni** di default, **calcolata dal momento in cui l'_Opportunita_
  passa in _In Trattativa_** (⚠ non dall'invio del preventivo);
- la modifica di quella scadenza **lasciata deliberatamente al tutor** come gestione
  manuale, perche la libera configurabilita non svuoti di significato la regola dei
  cinque giorni;
- **alla scadenza il preventivo passa automaticamente in _In Attesa di Accettazione_**;
- **un task automatico avvisa il tutor 2 giorni dopo l'invio** se non ancora accettato,
  con una mail di sollecito al cliente.

🔑 **Quindi lo stato che il cliente si aspettava all'invio e lo stato che il progetto usa
per la scadenza.** _In Attesa di Accettazione_ non significa _in attesa del cliente_;
significa _i cinque giorni sono finiti_.

🔴 **Nulla in questo progetto puo confermare che sia realizzato.** Non esiste **alcuna
cartella `force-app/main/default/flows`**, la stringa _In Attesa di Accettazione_ non
compare **da nessuna parte** in `force-app/`, e il registro dei requisiti non contiene
**alcuna macchina a stati del preventivo** e resta a **v1.6**. ⚠ La nota sul Business
Blueprint registra gia che la stessa tabella di stati omette `Firmato`, rilasciato il 29
settembre — **il documento appena citato al cliente come autorevole e notoriamente
incompleto.**

### 🔴 Il flusso dei consensi e fallito per il terzo giorno, e questo ne cambia il significato

Errore di flusso alle **10:24:41Z** con un report consensi alle 10:24:12Z — `Opt_In`,
versione 6 Attiva, eseguito come **Tech Romi**, `$Record` null, 33 secondi, identico
nella forma all'11 e al 14 dicembre. 🔑 Il report e stato scaricato e **ne e stata
ispezionata la forma; 🔒 il valore non e stato copiato**: il contact point in errore e
di **dieci cifre, senza prefisso internazionale, senza separatori, senza `@`**, `OptIn`
/ `SUBSCRIPTION`, acquisito alle 10:24:11.071Z — **la stessa forma del 14 dicembre**.

🔑 **Il punto e una submission nuova con un cellulare italiano ordinario e ben formato.**
Undici ritentativi di un unico valore errato potevano leggersi come residuo della
migrazione; questo no. **Il form pubblico perde consensi reali nell'uso ordinario**, in
entrambe le giornate lavorative di apertura della piattaforma.

🔴 **Tutte e tredici le notifiche sulle tre date erano ancora non lette** al momento di
questa run. Il secondo destinatario richiesto l'11 dicembre non e ancora stato
aggiunto.

⚠ La discrepanza sull'orario di avvio trascinata dall'11 dicembre si risolve: le _"2:23
AM"_ dichiarate contro un'acquisizione alle 10:24Z sono uno **scarto di otto ore
compatibile con un fuso di visualizzazione US Pacific** sull'utente esecutore. Dedotto,
non verificato — ed e una questione a se, visto che l'org non e mai stata impostata in
italiano.

### 🟡 Il responsabile tecnico dichiara un rientro

Aurel Mrruku sul DM interno, **20:10:16 CET**: _"ciao, **da domani sera sono
operativo**"_ — la sera del **16 dicembre**. 🔒 La ragione dell'assenza e personale e
resta fuori da questo registro.

⚠ **E una dichiarazione di intenti su un DM interno, non un rientro confermato**, non
comunicata al progetto ne al cliente, e non dice che fine abbia fatto l'assenza 15-18
dicembre gia annunciata il 2 dicembre.

### 🔴 Non e stato costruito nulla, quarto giorno

🔴 **Nessun commit in tutto il repository dall'11 dicembre** — quattro giorni. 🔴 **La PR
#136 e aperta, non revisionata e senza commenti da quattro giorni**, `updated_at` ancora
2026-12-11T16:50:23Z, a fronte della nota di credito che il project manager ha indicato
il 14 dicembre come una delle due cose che chiudono la Fase 1. 🔴 **Il registro dei
requisiti e intoccato a v1.6 per la decima run consecutiva**, ora con **ventisei** punti
non registrati — e OI-433 e il caso piu netto finora: una macchina a stati che ROMI ha
appena citato al cliente come autorevole e che il registro non contiene.

## Aggiornamento 17/12/2026 - il cliente e stato finalmente informato, e la notizia peggiore della giornata viene da dentro

**Watermark 2026-12-16T22:00Z, un giorno.** Il primo giorno di questa settimana di go-live
in cui ROMI ha mandato qualcosa a Pienissimo — e lo stesso giorno in cui l'invio biglietti
si e rotto, il referente marketing del cliente si e licenziato e un errore di produzione
fermo in uno screenshot dal 15 dicembre si e rivelato puntare dritto all'obbligo San
Marino.

### 🟢🔑 Il silenzio si e rotto

Elena Spini a Fabrizio Paganelli e ad `amministrazione@pienissimo.com`, **15:35:32Z**,
oggetto `[ROMI-PIENISSIMO] - Modifiche disponibili in produzione`: le list view per gli
Agenti, gli eventi a Calendario, i tre difetti del contratto CORSI e la related list Note
su Lead, Account e Opportunity, tutti dichiarati **in produzione** — e per la prima volta
il rinvio per iscritto: _"**Le successive richieste le discuteremo nella call di lunedi 21
dicembre con Fabrizio.**"_

Questo chiude **#427**, **#432** e **#431**, risolve la domanda aperta del **#434** su
se il cliente sapesse del rinvio, e consegna meta del **#435**. ⏱ Da due a quattro giorni
ciascuno, dalla segnalazione alla comunicazione. ⚠ Nulla e stato verificato sull'org, che
questa procedura non apre.

Altri due hanno avuto risposta individuale: il mandato RID (**#438**) e il salvataggio
Lead bloccato (**#442**). 🔴 **La tutor che aveva segnalato la list view `Account
Personali` vuota ha ricevuto risposta solo sull'altro punto** (**#451**).

### 🔴🔑 L'errore Mexal ha un nome, e ha la forma di San Marino

Fabrizio Paganelli, **09:44:20Z**: _"Si tratta dello stesso errore che vi ho gia segnalato.
**Forse la cosa dipende che il codice Account (anche se di test) e un cliente di San
Marino**"_.

Entrambi gli screenshot — quello del 16 dicembre che il record riportava come non aperto e
quello nuovo — sono stati aperti. Portano lo stesso banner:

> _"Creazione ordine Mexal fallita (HTTP 400): **6001 - errore gestionale [Codice di
> esenzione con Natura differente da quella prevista N4 (riga 1)]**"_

🔑 `N4` e il codice Natura della fatturazione elettronica per le operazioni esenti.
L'ordine `00009377` del 15/12 18:00 e stato creato dal **Landing Page Site Guest User** —
il percorso pubblico, non un test manuale — e l'ordine `00009396` del 17/12 e un ordine
WooCommerce. Entrambi sono fermi a `Ordinato` con `Mexal Integration Status = Fallito` e
senza id Mexal. → **#448**.

🔴 **Se il cliente ha ragione, e il primo fallimento in produzione del #404.** Il
repository porta ancora `P` e `1` contro la `S` e il `5` dichiarati impostati in produzione
il 9 dicembre, `customMetadata` non e in `.forceignore`, e mancano **quindici giorni
all'obbligo**. ⚠ Nessuno a ROMI gli ha risposto.

🟢 Aprire gli screenshot ha anche risposto a meta del **#446**: un campo `Mexal Integration
Status`, un banner `Errore integrazione Mexal` e un pulsante `Reinvia a Mexal` esistono gia
sull'ordine. 🔴 Cio che non esiste e qualcosa che avvisi qualcuno.

### 🔴 L'invio biglietti si e rotto, e le cause sono due

Elisa Migliano, riportata alle **11:50:30 CET**: _"**Abbiamo una grossa urgenza**, abbiamo
provato a fare dei test per **l'invio biglietti ma non partono**"_. Tre ore del canale
marketing interno di ROMI hanno prodotto due cause:

1. _"**Non e entrato nulla nel flow**, stanno sbagliando il giro per l'assegnazione"_;
2. 🔑 _"i nostri contatti **non hanno tutti +39**"_ — ed Elena Spini ne ha confermato
   l'origine: _"**confermo che loro su Zoho li avevano cosi e noi quello abbiamo
   importato**"_.

La divisione dei compiti e stata esplicita: _"Io posso permettere che i contatti entrino
nel flow, **sui prefissi non posso fare niente**"_. 🔴 **Quindi il problema dei prefissi
non ha un responsabile.** → **#449**, **#450**.

🟢🔑 **Rettificato il 18 dicembre: gli invii sono ripartiti nel pomeriggio stesso.** Questa
sezione riportava _"a fine giornata le mail arrivano e i WhatsApp no"_ perche l'analisi del
17/12 si era fermata alle 14:23:22 CET. Il canale prosegue per altri cinque messaggi:
**14:31:22 _"email+whatspp arrivano"_** → 14:34:46 _"Se il test e ok fai attivare la V 58"_
→ 14:40:06 _"siamo al flusso 2 ora"_ → **14:46:30 _"arrivato tutto"_**. 🟢 **Dalla
segnalazione alla soluzione due ore e cinquantasei minuti**, il rimedio piu rapido di questo
mese. 🔴 Il flow e pero rimasto con la **V57 _"di test"_ attiva in produzione e la V58
_"definitiva per i clienti finali"_ in bozza**, da attivare incollando un URL (**#456**), e
🔴 **i prefissi internazionali mancanti (#450) non sono mai stati affrontati**: gli invii
sono ripartiti aggirandoli, quindi quel difetto ora e invisibile, non risolto. 🔴 Nulla di tutto questo e finito in un documento visibile al cliente:
il cliente e stato gestito al telefono e in una riunione delle 14:30 senza minuta.

⚠🔑 **E potrebbe essere lo stesso guasto degli errori sui consensi.** Enumerando le
notifiche del giorno prima, il picco del 16 dicembre risulta di **253 messaggi su quattro
thread**, non del centinaio registrato — e un record di consenso su un numero senza
prefisso internazionale e esattamente la forma di _"L'indirizzo non e valido"_. **Nessuna
fonte afferma il collegamento**; i due problemi sono gestiti da persone che non si sono
parlate (**#423**).

### 🔴 Sabatino Rinaldi si e licenziato

Elena Spini, **13:04:22 CET**, come poscritto a una riunione di 1h30 con Daniela Morgese,
Angelo Pastorelli e Andrea Galotto: _"**P.S. Sabatino che era quello che doveva far tutto
da solo lato MKT si e licenziato**"_.

🔴 Ha scritto e mantiene il **plugin WooCommerce → Salesforce** che oggi scrive ordini in
produzione — uno dei due ordini falliti su Mexal e entrato da li — e Pienissimo non ha un
equivalente WooCommerce di Mirko Merendi per Mexal. Deve ancora la lista dei form Zoho, la
lista dei key user e il report 3CX, dal kickoff di maggio. ⚠ Di seconda mano, una riga,
nessuna data, nessun successore, nulla da Pienissimo. → **#455**.

### 🔴 Una terza categoria di guasto in produzione

`ContactTrigger` `AfterDelete` alle **12:40:06Z**: eliminando un Contact,
`syncAccountPrincipalEmails` aggiorna l'Account e una regola di validazione lo rifiuta con
_"Agente e obbligatorio"_. 🔑 **Due pezzi della configurazione di questo progetto in
conflitto diretto**, ed e il terzo guasto in produzione in quattro giorni a toccare il
concetto di agente, dopo il salvataggio Lead bloccato e il `Codice Agente` sui due ordini
falliti. → **#452**.

### 🔴🔑 Cosa ROMI ha deciso davvero di costruire

Aurel Mrruku ha chiesto esplicitamente alle **13:02:20 CET**: _"ciao, **io devo procedere
con le implementazioni richieste da pienissimo?**"_ La risposta, quattro minuti dopo:

> _"devo ancora vedere tutto e te ne vorrei parlare prima … **per ora andiamo avanti con
> Scadenziario e Nota di credito** se vuoi fare qualcosa di Pienissimo + mi serve dare ad
> Angelo **un idea di flusso per il cambio edizione senza Docusign** (perche Daniela si e
> pianta anche quel flusso)"_

🔑 **Lo scadenziario e la R1 di Fase 2, datata 14 dicembre e in ritardo di tre giorni. Le
note di credito sono la R6 di Fase 2, datata 12 aprile 2027. Il cambio edizione e la R2.**
Tutti e tre sono il lavoro della settimana, mentre dodici richieste di Fase 1 da tutor in
produzione aspettano lunedi. La PR **#138** ha mergiato la seconda tranche delle note di
credito alle 17:44:05Z, diciotto minuti dopo l'apertura e senza review (**#425**), e
aggiunge **due valori di picklist che il registro non contiene** — `OrderStatus.Annullato`
e `Tranche__c.Stato__c.Stornata` con etichetta `Annullata`.

🟢 La sera stessa e stata accettata una nuova richiesta: una **guida di configurazione di
tutto il giro biglietti** (**#454**), _"ok lo facciamo"_, non a budget e senza perimetro.

### 🔴 La superficie di triage, nelle parole di chi la tiene

Il foglio `New Requests 16.12` e passato da **sei righe a diciannove**. Aurel Mrruku l'ha
chiesto alle 18:12:26 _"cosi facciamo una pipeline con ana"_; Elena Spini l'ha mandato alle
18:37:29 con questa premessa:

> 🔴 _"ma e una **lista brutta che dovrei rivedere pre-call** e **le priorita a parte quella
> della community non le so**"_

Quattro righe `Deployed`, tutte di Anita Aga e tutte di ieri; **quindici righe in capo al
responsabile tecnico, nessuna chiusa**; due coppie duplicate; **un solo valore di
`Priorita` su diciannove**; e ancora nessuna colonna che dica Fase 1, manutenzione o
richiesta a pagamento.

### 🔴 Il registro, per la dodicesima volta

**Intoccato a v1.6.** Quarantanove punti gli stanno davanti, e questa run aggiunge due
valori di picklist e uno stato ordine all'elenco delle cose che la build ha e il registro
no.

## Aggiornamento 18/12/2026 - un venerdi silenzioso con un guasto in produzione e un difetto che il cliente ha chiuso senza spiegare

Analisi notturna, watermark **17/12/2026 22:00Z**, un giorno. **Giornata quasi muta**: nessun
commit, nessuna pull request, nessuna mail ROMI al cliente, nulla in `#tproj-pienissimo`,
nessun file Pienissimo toccato su Drive, nessuna riunione. Sono accadute due cose, e una
terza e emersa rileggendo un canale gia citato in questo record.

### 🔴 LeadConversionTrigger e fallito una terza volta, due giorni dopo la seconda

`ApexApplication`, **18 dicembre 10:58:41Z**, utente **`005SW00000R9lJV`** — lo stesso utente
di entrambi i fallimenti del 16 dicembre — Opportunita **`006SW00000esYLpYAM`**, lo stesso
`INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` su
`LeadConversionTriggerHandler.copyConvertedFields` riga 108
([#447](../notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)).

🔴 **Tra il secondo e il terzo fallimento non e cambiato nulla.** L'handler non e stato
aperto, l'utente non e stato risolto, e l'unica query che darebbe un nome a
`005SW00000R9lJV` e dovuta da due giorni. ⚠ Nessuna mail del cliente parla di un fallimento
di conversione: chi lo ha incontrato o non lo ha segnalato, o lo ha segnalato al telefono.

🔑 **Tre fallimenti, tre giorni, tre record, un utente, una riga di codice e nessun
intervento.** E l'unico guasto ricorrente in produzione in questo record di cui si conoscano
classe, riga e utente.

### 🟡 Il cliente ha chiuso da solo il salvataggio Lead bloccato, e nessuno sa come

`amministrazione@pienissimo.com` a Elena Spini e Fabrizio Paganelli, **18 dicembre
11:42:42Z**, in risposta alle sue due domande del giorno prima, per intero:

> _"**Dovremmo aver risolto**"_

🟢 **Oggi nessun tutor e bloccato**, a un giorno e ventitre ore dalla segnalazione
([#442](../notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)).

🔴 **Nessuna delle due domande ha avuto risposta.** Elena Spini aveva chiesto quale tutor e
quale record type di Lead; la risposta non nomina ne l'uno ne l'altro, non indica causa ne
rimedio, e _"dovremmo"_ e un condizionale. ⚠ **ROMI non lo ha corretto**: tra la segnalazione
e la dichiarazione non risulta alcun commit, deploy o modifica di permessi, e un
amministratore del cliente non puo modificare una regola di validazione, un layout o la FLS
in quell'org senza un deploy ROMI. 🔴 **Quindi o la richiesta era una configurazione
raggiungibile dal cliente, oppure a un tutor e stato semplicemente dato il codice agente e il
difetto resta per il prossimo.** Il punto resta aperto e inspiegato, e la causa che
distinguerebbe i tre guasti sull'agente di questa settimana — il salvataggio Lead bloccato,
il `Codice Agente` sui due ordini che non arrivano a Mexal (**#448**) e la regola _"Agente e
obbligatorio"_ che rompe l'eliminazione di un Contact (**#452**) — resta ignota.

### 🟢 Una rettifica al record del 17 dicembre: gli invii biglietti sono ripartiti

🔑 **Il titolo della sezione 17/12 sugli invii era errato, e la prova era nello stesso
canale.** Quell'analisi aveva letto il group DM marketing di ROMI fino alle 14:23:22 CET — un
messaggio che sembra una battuta di chiusura — e aveva registrato _"a fine giornata le mail
arrivano e i WhatsApp no"_. I cinque messaggi piu recenti del canale lo smentiscono:
**14:31:22 _"email+whatspp arrivano"_**, 14:34:46 _"Se il test e ok fai attivare la V 58"_,
14:40:06 _"siamo al flusso 2 ora"_, **14:46:30 _"arrivato tutto"_**. Da allora il canale non
ne ha piu parlato.

🟢 Quindi il [#449](../notes/items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)
e stato **risolto entro la stessa giornata lavorativa** e non risultano regressioni. ⚠ Il
titolo della nota riporta ancora lo stato delle 14:22: e mantenuto perche l'id e i suoi
collegamenti sono citati in tutto il record, e il corpo porta la rettifica con entrambe le
date.

🔴 **Tre cose sopravvivono alla rettifica.** _"perche esce spam mo?"_ delle 14:31:11 e
l'unico accenno alla deliverability in tutto questo record e non ha avuto seguito. **I
prefissi internazionali mancanti non sono mai stati affrontati** (**#450**): gli invii sono
ripartiti aggirandoli, quindi il difetto e invisibile, non risolto, e resta senza
responsabile. E **al cliente non e mai stato comunicato nulla**: una _"grossa urgenza"_ e
stata risolta e la soluzione esiste solo in un DM interno a ROMI.

🔑 **Anche l'istruzione di attivare la V58 e stata data**, alle 14:34:46 CET, con la sua
condizione soddisfatta — e **nulla, in nessuna fonte, dice che sia stata eseguita**
([#456](../notes/items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)):
la versione etichettata _"di test"_ potrebbe essere ancora quella che serve i clienti reali.
E ormai un punto con una sola domanda, risolvibile nell'org in pochi secondi.

### Cosa questa giornata non ha prodotto

🔴 **Nessuna mail ROMI al cliente**, il giorno dopo la prima nota di rilascio in undici
giorni: le tre correzioni annunciate il 17/12 non hanno avuto seguito e la **domanda sul
report anomalie e senza risposta da tre giorni**. 🔴 **Nessun commit e nessuna pull request**:
il repository e fermo dal merge della PR #138 del 17/12 alle 18:44 CET. 🔴
`#tproj-pienissimo` **muto da sette giorni**, e ancora senza status settimanale. 🔴 **Nessun
essere umano ha mai risposto a un report notturno.** ⚠ **Le dodici richieste dei tutor e
l'intero foglio di triage attendono ancora la call del 21 dicembre**, ormai il prossimo
giorno lavorativo.

---

## Aggiornamento 21/12/2026 - la call di smistamento si e tenuta, il foglio ha le priorita, e un punto e stato consegnato la sera stessa

**Perimetro:** sweep notturno `requirements-check` dal watermark **18/12/2026 22:00Z**, tre
giorni (sab 19, dom 20, lun 21 dicembre). Gmail, Slack, Drive, Fathom, git e GitHub. Fonti
complete nella [trace](../notes/traces/Source%20trace%202026-12-21%20nightly.md).

**🟢 La call del 21 dicembre si e tenuta e ha funzionato.** `[ROMI-PIENISSIMO] - Richieste
Tutor/Fabrizio`, 12:01 CET, **01:33:03** — Elena Spini e Aurel Mrruku per ROMI, Fabrizio
Paganelli ed Elisa Migliano per Pienissimo. Esistono sia gli **appunti di Gemini sia la
trascrizione completa**, prima sessione dal 14/12 con entrambi; la trascrizione e conservata
in [meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md](2026-12-21-richieste-tutor-fabrizio-transcript.it.md)
ed e analizzata nella
[nota di riunione](../notes/meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md) e nel
[recap](results/2026-12-21-richieste-tutor-fabrizio.it.md). **#434 risolto.**

**🟢 Il foglio delle richieste ha ora le priorita**, contro una su diciannove del 17/12:
**sette High, tre Low, due TBD** su venti righe, ed Elena Spini lo ha condiviso dopo la call
(17:51:06Z) come aveva promesso. Le coppie duplicate sono in gran parte ripulite, la riga 7
e divisa in 7.1/7.2, e le righe 19 e 20 sono nuove.

**🔑 L'autonomia sui contratti ha una risposta definitiva e il cliente l'ha accettata.** I
PDF contrattuali sono generati da **Apex piu HTML**, quindi una virgola richiede AT/UAT →
copertura al **75%** → validazione → rilascio. Fabrizio Paganelli: _"e molto limitante, pero
e chiarissimo"_. Elena Spini ha poi impegnato ROMI a **formare l'IT interno del cliente a
chiusura progetto** — **nuovo #457** — nonostante l'obiezione di Aurel Mrruku, ripetuta due
volte, che la piattaforma non si insegna in due sessioni. 🔑 **La regola del 75% e ora una
giustificazione esposta al cliente sui tempi di ROMI**, e poggia sulla suite che #64 e #66
registrano come rotta e in parte assente.

**🔑 I bundle si possono vendere in vendita standard, e il cliente non lo sapeva.** Abilitare
due righe di preventivo con lo stesso codice articolo (#436, **High**, mezza giornata)
permette quindi anche a un tutor di scegliere due volte lo stesso **bundle**. Aurel Mrruku
lo ha segnalato prima dell'approvazione; Fabrizio Paganelli ha rilasciato comunque e deve
ancora decidere se bloccare del tutto i bundle.

**🔑 Un tipo di record e stato abbandonato per una checkbox.** Il `Vendita Standard Da
Cliente` di #441 e ora una checkbox `Iniziativa cliente` non obbligatoria sulla schermata di
nuova opportunita, con default false che significa marketing. Elena Spini ha rifiutato il
tipo di record perche il processo di vendita e identico; una picklist e stata proposta da
entrambe le persone ROMI e **rifiutata dal cliente**. La qualita del dato dipende dalla
memoria del tutor, come Elena Spini ha detto in riunione.

**🟢 Un punto e stato consegnato in giornata.** #438 — mandato RID e categoria statistica
Mexal mappati, caricati su tutta l'anagrafica, sync notturna di entrambi rilasciata in
produzione, e **575 Account con mandato / 251 con categoria comunicati al cliente per mail
alle 17:32:52Z**. Kreosoft ha indicato il campo Mexal `cod_cat_sta` alle 17:15:29Z, **sette
minuti** dopo la richiesta di Fabrizio Paganelli. 🔑 Aurel Mrruku ha letto ad alta voce il
proprio commento nel codice durante la call — _"campo libero in attesa della sincronizzazione
con il gestionale"_ — quindi la categoria era stata lasciata non sincronizzata
deliberatamente, ed e la call ad aver cambiato le cose.

**🟢 `#tproj-pienissimo` ha rotto un silenzio di dieci giorni.** Elena Spini ha pubblicato lo
status settimanale alle 10:00:04 CET: go-live il 14/12, funnel Academy attivo dal 18/12,
prefissi WhatsApp bonificati e invii funzionanti, scadenziario e note di credito in sviluppo
con Anita Aga, **16 giornate a finire**, e la red flag _"Richieste che continuano ad
arrivare"_.

**🔴 Tre guasti in produzione, uno dei quali nuovo.**
- **Nuovo #459** — `OrderItemTrigger` fallito alle **14:10:02Z**: _"Nessuna mappatura
  edizione trovata per il prodotto **PIENISSIMO LAB (2GG-2PAX)** alla data ordine
  2026-12-21"_. Una riga d'ordine reale non si e potuta salvare, per un controllo scritto da
  ROMI, senza fallback. La tabella di mappatura edizioni e senza righe e senza responsabile
  da agosto (#121, #96); e la prima volta con un **prodotto nominato su un ordine di
  produzione datato**. 🔴 **Nessuno e stato avvisato.**
- **#423** — il flusso dei consensi e fallito di nuovo alle **17:12:33Z** dopo tre giorni
  puliti. La lettura del 18/12 del silenzio come assenza e non rimedio e confermata. **Dieci
  giorni aperto, nessuno ci ha guardato.**
- **#447** — nessun quarto fallimento di `LeadConversionTrigger`, ma nemmeno nulla e
  cambiato; l'unica query che dia un nome a `005SW00000R9lJV` e dovuta da **cinque giorni**.

**🔴 Cosa la call non ha fatto.** Non ha mai separato Fase 1, manutenzione e modifica a
pagamento — il vuoto per cui #434 esiste. Ha **eliminato la colonna `Owner` del foglio**,
lasciando senza responsabile quindici righe esplicitamente di Aurel Mrruku. Ha dedicato al
difetto a priorita piu alta del lotto (#440, la lookup mancante del `Nome referente`)
**38 secondi** e nessun responsabile. Ha rinviato il cambio ragione sociale per la **terza**
volta, per mancanza di tempo, senza indicare la prossima occasione e ora con priorita `Low`.
E non ha mai nominato due delle venti righe, tra cui quella **High** che e ora il **nuovo
#458**.

**🔴 E fuori dalla call:** le risposte WhatsApp dei clienti non hanno dove andare — **nuovo
#462**. Il referente marketing di ROMI ha costruito un report, dice che una vista chat _"non
era previsto all'inizio"_ e che le licenze sembrano mancare, e non riesce a farlo prima
delle feste; Elena Spini legge nella pagina licenze la presenza di Agentforce Contact Center
Digital. Nessuno dei due e esperto, il passo suggerito e chiedere al cliente cosa gli ha
venduto Salesforce, e nessuno l'ha fatto. Al cliente non e stato detto che e fuori perimetro.

**🟢 Anche nuovo, e a costo quasi nullo:** l'utenza Salesforce del reparto Performance Plus
**esiste gia in produzione** e non e mai stata usata — **nuovo #461**. Servono verifica
email, password e un controllo di profilo, ed e bloccata solo dal fatto che Fabrizio
Paganelli deve sapere quali risorse sono in ferie.

**Repository:** cinque commit dal watermark — tre di Anita Aga su `DevMain21/12` (modifiche
alle note di credito, blocco sullo stato degli asset alla creazione della nota di credito, e
🔑 **valore di picklist `Stato`/`Stato_Scadenza__c` cambiato da `Stornata` ad `Annullata`**
su `Tranche__c`), due di Aurel Mrruku su `DevMain` (il lavoro su RID e categoria statistica).
⚠ La rinomina `Stornata` → `Annullata` e **esattamente la divergenza dal registro che questo
record porta dal 17/12**: il build conteneva uno stato di tranche che le state machine del
registro non contengono, ed e stato rinominato di nuovo senza che il registro si muovesse.
**Il registro dei requisiti resta alla v1.6, quattordicesima run consecutiva.**

**🔴 Calendario:** ROMI e chiusa il **24, 30 e 31 dicembre**; tutte le righe High non sono
iniziate; l'edizione Academy e il **19 gennaio**.

---

## Aggiornamento 22/12/2026 - un canale sistemato da un estraneo, una regola scritta dal cliente violata in produzione, e un form che perde lead da quattro giorni

**Perimetro:** scansione notturna `requirements-check` dal watermark **21/12/2026 22:00Z**,
un giorno (martedi 22 dicembre). Gmail, Slack, Drive, Fathom, git e GitHub.
Fonti complete nella [trace](../notes/traces/Source%20trace%202026-12-22%20nightly.md).

**🟢🔑 La questione WhatsApp a cui nessuno voleva rispondere ha richiesto un pomeriggio.** Il
#462 era stato aperto il 21 dicembre con due persone ROMI in disaccordo sull'esistenza stessa
della licenza, e con il responsabile marketing di ROMI che definiva una vista chat _"uno
sviluppo a parte che non era previsto all'inizio"_ e che non sarebbe riuscito a fare prima
delle feste. Elena Spini ha portato la domanda in `#team-romi-tech` quella sera alle 18:45:59.
**Davide Bocchieri** — ROMI, non assegnato a questo progetto, che ha chiesto _"che progetto?"_
dopo aver accettato di dare una mano — ha risposto alle 08:46:27 che Digital Engagement fa
esattamente questo, e alle **13:05** lo aveva configurato: Omni-Channel e Messaging attivi, due
stati di presenza, il permission set `Operatori WhatsApp` sulla licenza **Messaging Unlimited**,
le code `WhatsApp Assistenza` e `WhatsApp Fallback`, il flow `WhatsApp - Instradamento`
collegato al numero e la Service Console predisposta, con tanto di procedura operativa scritta.
🔑 **La disputa sulla licenza e chiusa e la capability c'era da sempre.** Era configurazione,
non sviluppo. **Il #462 e risolto.**

**🔴 Ma tutto questo esiste solo in produzione, e la mitigazione e un messaggio in chat.** Elena
Spini ad Aurel Mrruku, 14:17:20: _"ricordiamoci di **non sovrascrivere con i prossimi deploy**
questi setting che ha fatto Davide **direttamente in PROD** ok?"_ — **nuovo #465**. Nulla e nel
repository, il canale e **non testato** (_"Manca ancora il test con un messaggio reale"_), al
cliente non e stato detto ne che era fuori perimetro ne che ora funziona, e la domanda sulla
capacity posta da Aurel Mrruku alle 14:02:13 e stata chiusa per ragioni di tempi — _"dobbiamo
chiudere sto progetto indipendentemente da tutto ora"_ — anziche ricevere risposta. 🔑 Il dato
sotto il dato e la frase di Elena Spini delle 08:53:41: **il cliente stava gia usando il canale
e non riusciva a vedere le risposte.**

**🔴🔑 Una regola scritta dall'amministrazione del cliente e violata in produzione, e l'ha
trovata una tutor.** Barbara Giordani, tutor Pienissimo, alla casella amministrazione alle
14:29 CET: _"come mai i biglietti mastery del cliente in oggetto sono **disponibili anche se la
rata non e stata saldata totalmente ma solo parzialmente pagata**"_. L'amministrazione l'ha
inoltrata con il caso — la fattura e aperta perche una rata e tornata **insoluta** — ed e
l'esatto inverso del **#75**, _"saldata per intero; il pagamento parziale non libera nulla"_,
fissato con Elisa Migliano il 6 agosto e **mai verificato contro il build nei quattro mesi e
mezzo successivi**. **Nuovo #463.** Elena Spini ha risposto alle 17:18:44Z che sara il deploy
dello **scadenziario** a correggerlo e che ROMI sta lavorando in UAT secondo le specifiche del
30/11. 🔴 Nessuna data e stata data, la causa non e accertata, e **nessuna fonte afferma che il
perimetro dello scadenziario contenga questa regola.**

**🔴🔑 Il form Academy perde lead in silenzio dal 18 dicembre.** Il marketing lo ha compilato in
produzione con una partita IVA gia presente; e stato creato un Lead e nient'altro. Aurel Mrruku
lo ha diagnosticato in DM alle 16:28:17: _"il form non ha inviato il campo nascosto **Nome Form
Origine** … la conversione automatica non e mai partita. **Non e andata in errore**"_ — il gate
si apre solo con `Nome_Form_Origine__c` valorizzato oppure con `LeadSource` uguale a
`Web`/`Website`, entrambi erano vuoti, e `Web` e arrivato solo in `UTM_Source__c`, **che il
codice non guarda**. 🟢 Verificato su questo repository: `LeadConversionTriggerHandler.cls`
righe 12-14 sono esattamente quel gate. **Nuovo #464.** 🔴 Non genera alcun errore, quindi
l'alerting del progetto non puo vederlo; il funnel e attivo da quattro giorni; **nessuno conta
quanti lead siano andati persi**; e nessuno ha scelto tra correggere il form e allargare il
gate prima che entrambi passassero alla call di un altro progetto.

**🔴 Il flusso consensi e fallito per il secondo giorno consecutivo** — 14:23:02Z e 14:23:11Z,
**#423**, undici giorni aperto, nessuno ci ha guardato. 🔑 Due cedimenti della catena del form
pubblico nello stesso pomeriggio, uno rumoroso e uno silenzioso.

**🟢 Un'altra richiesta del cliente, e una correzione.** Fabrizio Paganelli ha chiesto alle
14:42:02Z perche `Chiusa/Persa` non compaia nella vista kanban — **nuovo #466**, probabilmente
una riga di risposta, non risposta in giornata, e seconda richiesta della settimana ad arrivare
**fuori** dal foglio di smistamento prioritizzato il 21 dicembre. 🔴 **E il record del 21
dicembre era sbagliato sul repository:** la PR **#139** _"Modifications for the Credit Note"_
(`anitaaga`, `DevMain21/12` → `DevMain`) e stata **aperta il 21/12 alle 13:26:45Z**, circa otto
ore prima di quella scansione, che riportava _"0 nuove pull request e nessuna aperta"_. Ora e
aperta da una giornata intera con **0 review e 0 commenti**, e porta la rinomina dello stato
tranche da `Stornata` a `Annullata` che il register ancora non recepisce — vedi **#425**.

**Repository:** un commit dal watermark — il `33875f1` di Anita Aga su `DevMain21/12`, 22/12
alle 10:17:56+01:00, che restringe `PaymentReversalService` ai soli biglietti **disponibili**
in caso di storno di pagamento. ⚠ Registrato come **adiacente** al #463, non come suo rimedio:
quella regola governa lo storno, il #463 riguarda la disponibilita prima del saldo. **Il
requirement register resta alla v1.6, quindicesima esecuzione consecutiva.**

**🔴 Silenzi:** `#tproj-pienissimo` di nuovo silenzioso il giorno dopo il suo status settimanale;
**nessun essere umano ha mai risposto a un report notturno**, dodici report consecutivi; Fathom
vuoto per la **sessantacinquesima** esecuzione; il canvas Slack fermo da **124 giorni**.

---

## Aggiornamento 23/12/2026 - la call di smistamento ha prodotto lavoro consegnato, e un quarto fallimento ha dimostrato che e il codice e non l'utente

**Perimetro:** sweep notturno `requirements-check` dal watermark **2026-12-22T22:00Z**, un
giorno (mercoledi 23 dicembre). Gmail, Slack, Drive, Fathom, git e GitHub.
Fonti complete nella [traccia](../notes/traces/Source%20trace%202026-12-23%20nightly.md).

**🟢🔑 La call di smistamento del 21 dicembre si e tradotta in lavoro consegnato, e il
repository lo dimostra.** Contro la lettura del 21/12 — _"quattro `Deployed` su venti, e sono
gli stessi quattro del 16 dicembre"_ — **quattro righe del foglio richieste sono passate a
`In UAT` in una sola giornata**, e ciascuna ha un commit dietro di se:

| Riga | Richiesta | Cosa e arrivato | #  |
| --- | --- | --- | --- |
| 6 | Pagina community, data inizio e data fine evento | LWC `participantRegistrationPage` + `ParticipantRegistrationController` (+21/-1), commit `25d39f1` | **#430** |
| 7.1 | Prezzo netto componente bundle (p×q) | `BundleComponent__c.Spread_Price__c` + **`BundleComponentTriggerHandler` +75/-0** | **#444** |
| 7.2 | Totale netto riga tranche | nuovo `Bundle_Tranch__c.Totale_Netto__c` | **#444** |
| 11 | Checkbox `Iniziativa Cliente` su Vendita Standard | nuovo `Opportunity.Iniziativa_Cliente__c`, flexipage, LWC `accountNewOpportunity`, `Agente` + `Full_Permission` | **#441** |

tutte mergiate su `DevMain` nella **PR #140** alle **16:57:14Z**, diciannove minuti dopo
l'aggiornamento del foglio da parte di Anita Aga. 🟢 **Tre delle quattro sono High**, quindi
le priorita sono state davvero usate. 🔴 **Le tre High che non si sono mosse sono le tre con
una domanda senza risposta davanti** — #440 (_"qui forse bug"_, mai diagnosticato), #436 (un
buco sui duplicati aperto consapevolmente) e #458 (mai discussa). 🔑 **Si e mosso cio che era
gia compreso.** 🔴 E continua a non esserci una colonna Fase 1 / manutenzione / a pagamento,
terza lettura senza.

**🔴🔑 I referenti Academy 2027 con due ordini ricevono messaggi biglietto doppi, e il cliente
non e stato informato.** La casella amministrazione ha segnalato mail e WhatsApp doppi
tramite Elena Spini alle **11:14:36 CET**; **Fabrizio Mastracci** ha risposto in **cinquanta
minuti** con l'analisi piu pulita di questo record da settimane: il flow `Invio Richiesta
conferma biglietto` lavora sugli **inviti evento, non sui contatti**, un invito per ordine per
edizione, quindi un'azienda con due ordini Academy 2027 ha due inviti attivi, entrambi
rispondenti alle condizioni di ingresso. _"Non sono due copie dello stesso messaggio"_ — ogni
pulsante `Genera i biglietti` punta al proprio ordine — e ogni invito esce dalla sequenza da
solo quando i suoi biglietti vengono assegnati. **70 WhatsApp verso 64 numeri il 23/12, sei
doppi; quindici referenti hanno piu di un invito.** 🟢 **Nessun difetto.** **Nuovo #467.** 🔑 La
causa e una scelta sui dati prodotto — Elena Spini: _"non hanno voluto creare un prodotto
dedicato per sti … omaggio"_ — ⚠ che **nessuna fonte in questo record mette a verbale**, e
nulla dice che il cliente sia stato avvertito della conseguenza. 🔴 **Nessun rimedio e stato
scelto** e **nessuna mail e stata scritta**: _"dopo preparo una mail e capisco come dirgli sta
roba….."_, e il thread finisce su _"non so che dire"_. L'edizione e il **19 gennaio** e la
campagna sta inviando adesso.

**🔴🔑 LeadConversionTrigger e fallito una quarta volta, con un secondo utente.** 23/12
**14:25:29Z**, utente **`005SW00000R9XWh`** — non il `005SW00000R9lJV` dei primi tre —
Opportunity `006SW00000f46aHYAQ`, lo stesso `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` a
`copyConvertedFields` **riga 108**. 🔑 **Questo ribalta cio che il #447 sostiene da una
settimana.** Tre fallimenti con un solo utente potevano essere l'accesso mancante di una
persona; un quarto con un secondo utente no. E il percorso di codice: l'handler non gira
`without sharing` e almeno due utenti di produzione non possono aggiornare l'Opportunity che
la loro stessa conversione crea. 🔴 **Tra il terzo e il quarto fallimento sono passati cinque
giorni senza che si facesse nulla**, e la query che nominerebbe uno dei due utenti e **dovuta
da sette giorni**. ⚠ Non e il **#464**, che e una conversione che non parte e non solleva
nulla; questa parte e muore.

**🟢 Due punti chiusi, uno dei quali gratis.** Elena Spini ha risposto alla domanda sul kanban
alle **11:03:57Z**, la mattina lavorativa successiva — _"e il comportamento standard di
Salesforce: la vista Kanban non mostra le opportunita in Chiusa/Persa"_, con tre alternative —
quindi il **#466 e risolto**, l'oggetto e confermato Opportunity, e lo screenshot non e mai
servito. 🟢 E il **#456 e risolto come effetto collaterale dell'indagine del #467**: _"nel flow
e attiva solo la versione 58"_. La versione lasciata in bozza il 17 dicembre perche la
attivasse il cliente e viva ed e l'unica viva. ⚠ Chi l'abbia attivata e quando non e
registrato da nessuna parte.

**🟢 Il cliente ha chiuso il thread Blu srl e continua a non avere una data.** La casella
amministrazione, **14:46:16Z**: _"Sisi avevo capito, era solo per farvi vedere concretamente a
cosa portava questa situazione"_. 🟢 Non stanno incalzando — e 🔴 proprio per questo la data
conta di piu, non di meno, con ROMI chiusa il 24, 30 e 31 dicembre. 🟢 Una cosa si e aggiunta:
la risposta del 22/12 di Elena Spini dichiara che ROMI sta _"gia lavorando **in UAT** su
questi temi seguendo le specifiche condivise nel meeting del 30/11"_ — **la prima affermazione
in questo record che il lavoro scadenziario sia in UAT**. ⚠ Continua a non esserci una fonte
che dica che quel perimetro contenga la regola di disponibilita del #75. 🔒 Il numero di
fattura e l'importo aperto sono nel thread e non sono registrati. Vedi **#463**.

**Repository:** cinque commit e **due pull request mergiate**. La **PR #139** _"Modifications
for the Credit Note"_ mergiata alle **14:10:59Z** dopo due giorni di apertura — 6 commit, 27
file, **+879/-82** — e la **PR #140** _"Requestsa after prod go live"_ aperta alle 16:55:48Z e
mergiata alle **16:57:14Z**, **86 secondi dopo**, 17 file, +453/-26. 🔴 **0 review e 0 commenti
complessivi**: 44 file e +1.332 righe su `DevMain` in un giorno, non letti. 🔴🔑 **E la #139
porta su `DevMain` la rinomina dello stato tranche `Stornata` → `Annullata`** — la divergenza
di registro che questo record porta dal 17 dicembre ha smesso di essere un artefatto di branch
ed e ora la verita del branch di integrazione. **Il requirement register resta alla v1.6,
sedicesima esecuzione consecutiva.** ⚠ Mergiato non e deployato, e il deploy dello
scadenziario che il cliente attende continua a non avere una data.

**🟢 Silenzio dove conta:** nessun fallimento di `Update_Lead_Consent` (**#423**, primo giorno
pulito dopo due), nessun fallimento di `OrderItemTrigger` (**#459**, terzo giorno pulito).

**🔴 Silenzi:** `#tproj-pienissimo` silenzioso per il secondo giorno; **nessuna mail Pienissimo
in uscita da questo account in tutta la giornata**, secondo giorno consecutivo, con le due
mail al cliente della giornata che sono di Elena Spini; **nessun essere umano ha mai risposto
a un report notturno**, tredici report consecutivi; Fathom vuoto per la
**sessantaseiesima** esecuzione; il canvas Slack fermo da **125 giorni**.

## Aggiornamento 25/12/2026 - il lavoro della notte e andato perso, il foglio e corso avanti rispetto al branch, e la produzione non ha detto nulla per due giorni

**Perimetro:** sweep notturno `requirements-check` dal watermark **2026-12-23T22:00Z**, **due
giorni** (giovedi 24 e venerdi 25 dicembre). Gmail, Slack, Drive, Fathom, git e GitHub.
Fonti complete nella [traccia](../notes/traces/Source%20trace%202026-12-25%20nightly.md).

**🔴🔑 La run del 24 dicembre e stata eseguita e non e mai arrivata al repository.** Lo sweep
era corretto e il report e stato pubblicato; l'esito lo dichiara il report stesso: il commit
**`fd141d7` e stato creato su `DevMain` e il push e stato rifiutato**, dopodiche il container
e stato recuperato. `fd141d7` non e un oggetto valido in questo clone, `origin/DevMain` e
fermo al commit notturno del **23/12** e la nota di traccia piu recente era quella del 23/12.
**Non ha allocato alcun id**, quindi nulla e stato rinumerato. Questa run ha percio
**rifatto lo sweep del 24 dicembre dalle fonti e rieseguito la scrittura**, e ha coperto anche
il 25 dicembre. 🔑 **Seconda occorrenza di questo guasto**: la run del 3 dicembre si e persa
allo stesso modo.

**🟢🔑 Altre cinque righe del foglio richieste sono passate a `In UAT`, e ci sono dentro tutte
e tre le High bloccate.** Foglio modificato il **24/12 alle 16:33:39Z** da Anita Aga, a fronte
di cinque commit scritti lo stesso giorno:

| Riga | Richiesta | Cosa e arrivato | #  |
| --- | --- | --- | --- |
| 12 | `Preventivi - Nome Referente` | `Account.Nome_Contatto_Principale__c` + `ContactTriggerHandler` (+72) + una **formula** su Quote, commit `4311e40` | **#440** |
| 20 | `Pienissimo Lab` nella sottocategoria Corsi | `Sottocategoria__c` su **Lead e Opportunity** + cinque tipi di record, `917efb5` | **#458** |
| 15 | Pagina iniziale tutor filtrata per utente | `dashboardFilters` sul proprietario su **cinque** dashboard + report type `Fatture_per_Agente`, `a94b9f9` | **#437** |
| 10 | `Finestre Gestione Prodotti` | LWC `quoteManageProducts` rifatta, CSS **+137/-27**, `5cca29a` | **#443** |
| 19 | Due righe con lo stesso codice prodotto (Mastery) | `QuoteManageProductsController` riscritto per iterare la richiesta, `5cca29a` | **#436** |

Il foglio ora riporta **4 `Deployed` + 9 `In UAT`** su diciannove righe di richiesta.
🔑 **Le righe 12, 19 e 20 sono esattamente le tre High che il recap del 23/12 dava come ferme
dietro una domanda senza risposta**: era quindi un **ritardo di un giorno, non una regola di
smistamento**.

**🔴🔑 Ma `In UAT` e piu lontano dal vero di ieri.** Le quattro righe del 23 dicembre stavano
almeno su `DevMain`, mergiate nella PR #140. Queste cinque stanno su un branch di sviluppo: la
**PR #141** _"Modifications required by client2"_ e stata aperta alle **16:59:32Z** ed e
**ancora aperta** — 32 file, **+885/-79**, **0 review, 0 commenti, nessuna descrizione**.
**Nulla del 24 dicembre e arrivato su `DevMain`.** L'ordine della giornata e stato: codice
(ultimo commit 16:09:58Z), poi foglio (16:33:39Z), poi pull request (16:59:32Z): le righe sono
state dichiarate `In UAT` **prima ancora che il lavoro fosse messo in review**, da chi lo ha
scritto. 🔑 Con la #139 e la #140 fanno **76 file modificati e +2.217 righe su tre pull request
con zero review e zero commenti fra tutte** — vedi **#425**.

**🔑 La #436 e diagnosticata, e la causa non era nessuna delle tre ipotesi.** La regola di una
riga per codice prodotto non era una regola di validazione, ne un flow, ne il comportamento
standard di `QuoteLineItem`. `QuoteManageProductsController.addProducts` raccoglieva le righe
inviate in una `Map<Id, ProductSelection> selectionByEntryId` con chiave `PricebookEntryId`,
quindi **una seconda riga con lo stesso prodotto sovrascriveva la prima e spariva prima che
venisse inserita qualunque riga**; tre cicli successivi iteravano poi la mappa di catalogo
invece della richiesta. La correzione la sostituisce con un `Set<Id>` usato solo per la query
di catalogo e itera la lista inviata, con il commento _"it must not collapse separate payment
lines"_. 🟢 **Il perimetro e esattamente quello della riga 19**: ripetizioni solo quando
`context.isStandardOpportunity`. 🔴 **Il buco sui bundle duplicati previsto da Aurel Mrruku il
21 dicembre e aperto, come previsto**, perche la vendita standard include i bundle e il
controllo si basa su quel solo flag; la decisione di Fabrizio Paganelli sul bloccarli e ancora
dovuta, senza data. 🔴 **Se questo rompa la logica dei componenti bundle o i rollup delle
tranche resta non valutato da nessuno.**

**🟡 La #440 e stata realizzata come formula, mentre in call si era detto lookup.** Le parole
di Elena Spini il 21/12 erano _"mancava la lookup sul preventivo del nome referente"_. Quello
che e stato consegnato e un campo derivato: `Account.Nome_Contatto_Principale__c` mantenuto da
Apex sul Contatto con `Contatto_Principale__c = TRUE` — identico al pattern gia esistente per
la **mail** del contatto principale — e una **formula** sul preventivo. Quattro lacune: una
formula non e sovrascrivibile sul singolo preventivo e resta vuota dove non c'e Opportunita;
**il PDF del preventivo non e stato toccato**, quindi la domanda record/PDF/mail resta;
**`Record.ContactId` e stato rimosso dalla pagina record del preventivo** invece che
affiancato, cosa che nessuno aveva chiesto; e **serve un ricalcolo sugli Account esistenti,
senza owner e senza data** — il metodo e `public` apposta per poter essere lanciato dopo il
deploy.

**🟢 La #458 e localizzata, e non e il guasto in produzione.** `Pienissimo Lab` e andato su
`Sottocategoria__c` di **Lead e Opportunity**, sotto i valori di controllo `Cassa Zucchetti` e
`Corso`, con cinque tipi di record — **non** su una picklist di prodotto, come il punto aveva
ipotizzato. ⚠ Il titolo del commit dichiara una modifica a `Categoria` che la diff non
contiene. 🔴 **Non e la mappatura edizione mancante della #459**, che resta intatta:
`OrderItemTrigger` semplicemente non e piu andato in errore dal 21 dicembre.

**🟡 La #437 e stata risolta con un filtro di dashboard, che e un controllo di visualizzazione
e non di visibilita.** Cinque dashboard della pagina iniziale hanno ricevuto un filtro sul
proprietario. Il tutor atterra ancora sui dati aziendali complessivi e deve selezionarsi da
una tendina; non viene limitato nulla. Il meccanismo indicato da Elena Spini il 21/12 erano
dashboard duplicate e pre-filtrate. 🔴 Le opzioni del filtro sono **undici persone scritte a
mano nei metadati**, quindi la lista invecchia a ogni cambio di organico — e **c'e Sabatino
Rinaldi**, che la **#455** registra come dimesso. 🔒 I nomi non sono riportati in questi
documenti.

**🔴 Una related list Note e finita su una pagina che nessuno aveva chiesto.** Il commit
`54833ea` si intitola _"added note related list on account"_ e l'**unico** file che modifica e
`Contact_Record_Page_Three_Column.flexipage`, con `parentFieldApiName = Contact.Id`. ⚠ Quale
oggetto fosse inteso **non e stabilito**. 🔑 ROMI ha comunicato al cliente il 17 dicembre che
Lead, Account e Opportunita avevano tutte la related list e il cliente lo ha confermato il 21
dicembre: quindi o questo intervento e ridondante su Account e non richiesto su Contact,
oppure quella dichiarazione non era vera. La riga 17 del foglio resta vuota — vedi **#435**.

**🟢🔑 La produzione non ha detto nulla per due giorni.** **Zero** notifiche di eccezione
Salesforce di qualunque tipo fra il 24 e il 25 dicembre: nessun errore `LeadConversionTrigger`
(**#447**, primo giorno pulito dopo il quarto), nessun errore `Update_Lead_Consent`
(**#423**, secondo), nessun errore `OrderItemTrigger` (**#459**, quarto). **Registrato come
assenza, non come correzione**: nulla e stato modificato in nessuno dei tre.

**🔴 Silenzio, e poi proprio nulla.** Il 25 dicembre non ha prodotto **nessuna mail, nessun
messaggio, nessuna modifica in Drive, nessun commit, nessuna attivita sulle pull request e
nessun meeting**. `#tproj-pienissimo` silenzioso da **quattro** giorni e senza status
settimanale; il gruppo marketing fermo dalle 13:16 CET del 23/12, quindi la mail Academy della
**#467** non esiste ancora a **25 giorni dall'edizione del 19 gennaio**; **nessuna mail in
uscita di alcun tipo da questo account in due giorni**; Fathom vuoto per la
**sessantottesima** run; il canvas Slack invariato da **127 giorni**; **nessun essere umano ha
mai risposto a un report notturno**, ora quattordici. Il registro dei requisiti resta
**v1.6**, **diciassettesima** run consecutiva.

## Aggiornamento 28/12/2026 - un fine settimana morto, un solo lunedi lavorativo, e la risposta al cliente piu rapida del mese

Tre giorni di sweep — sabato 26, domenica 27 e lunedi 28 dicembre — dal watermark del 25/12.
**Il 26 e il 27 dicembre non hanno prodotto nulla**: nessuna mail, nessun messaggio, nessuna
modifica su Drive, nessun commit, nessuna attivita sulle pull request, nessun meeting. Tutto
cio che segue e accaduto il lunedi.

**🟡🔑 Una nuova segnalazione del cliente, risposta in quattro ore — vedi #468.** Fabrizio
Paganelli, **28/12 10:33:53Z** (11:33 CET), ad Aurel Mrruku ed Elena Spini, cc
`amministrazione@pienissimo.com`, oggetto _«Anomalia Aggiornamento Codice Agente»_:

> _«ho notato una anomalia aggiornando l'agente. Mentre la **Categoria provvigioni cliente
> si aggiorna subito** al cambiamento dell'agente, il **codice agente invece non si aggiorna
> subito**, ma devo andare nuovamente in modifica dell'agente»_

🟢 **La risposta di ROMI e la piu rapida che questo record registri a dicembre.** Aurel
Mrruku ha inoltrato la mail ad Anita Aga alle 13:55:08Z e ha risposto al cliente alle
**14:35:21Z** — quattro ore e due minuti — dopo aver verificato **entrambi gli ambienti con
l'utenza del cliente**: _«ho effettuato delle verifiche sia in ambiente di test che in
produzione utilizzando la tua utenza, ma non riscontro l'anomalia che hai segnalato. Ti
chiedo la cortesia di provare a pulire la cache del browser e riprovare.»_ E anche **la prima
mail Pienissimo in uscita da questo account dal 21 dicembre**.

**🔑 Il sorgente gli da ragione, e non riesce a spiegare la segnalazione.** Le due etichette
citate nella mail sono esattamente quelle di `Account.Codice_Agente_Esterno__c` (`Codice
Agente`) e `Account.Categoria_Provvigioni_Cliente__c` (`Categoria Provvigioni Cliente`);
entrambi sono `Text` semplici ed **entrambi vengono valorizzati nello stesso ciclo, nello
stesso before-save, da un'unica query sull'`Utente`** in
`AccountTriggerHandler.copySelectedAgentFields()`. Non c'e alcuna diramazione ne alcun
ordinamento tra i due: se uno si aggiorna al cambio agente, deve aggiornarsi anche l'altro.
⚠ **Ma il repository non contiene alcun metadato di Flow**, quindi un percorso di scrittura
presente solo nell'org che tocchi un campo e non l'altro e l'unica spiegazione che il
sorgente non puo escludere — e `requirements-check` non apre l'org.

**🔑 E la seconda vita del #248, il cui rimedio e stato rilasciato il 19 ottobre senza mai
essere registrato.** Stessa persona, stessi due campi, aperto il **15 ottobre**. Il rimedio
concordato — _«Te li metto aggiornati di la»_ — e stato realizzato quattro giorni dopo con
**`10fa31e`** (Anita Aga, _"Logic to populate the agent related fields on account"_), e **il
#248 e rimasto fermo al 15/10 per settantaquattro giorni senza dirlo**. 🔴 **Due dei suoi tre
campi sono coperti e il terzo non puo esserlo**: la segnalazione del 15/10 citava anche la
`zona`, `Account.Zona__c` esiste, e **in sorgente non esiste alcun `User.Zona__c`** da cui
aggiornarla. 🔑 Le parole di Fabrizio Paganelli il 15/10 erano _«se io cambio l'agente mi
deve cambiare anche la categoria provvigioni cliente»_ — **la meta che ora funziona e proprio
quella che aveva nominato**, e lui sta segnalando l'altra.

**🟡 Due righe del foglio richieste si sono mosse, e il foglio e stato riletto al referente
tecnico.** La modifica di Anita Aga del **28/12 14:30:09Z** ha portato la riga **14** (il
mandato RID, **#438**) da vuota a **`Deployed`** e la riga **16** da `TBD` a **`In UAT`**; il
foglio ora riporta **5 `Deployed` + 10 `In UAT`** su diciannove righe, con `Owner` ancora
assente alla **quinta** lettura consecutiva. 🟢 Il lavoro della riga 14 era stato consegnato
il **21 dicembre** — sette giorni e cinque letture perche il record se ne accorgesse.
🔴 **La riga 16 non ha alcuna corrispondenza con un punto aperto e nessun commit, pull request
o messaggio di questo sweep la nomina**; se si e mossa perche `5cca29a` ha rimosso il
controllo sul codice duplicato, allora e lo stesso lavoro della riga 19 contato due volte, e
nessuno lo ha detto. 🔑 Cinquanta minuti prima della modifica, alle **13:40:20Z**, Anita Aga
ha riassunto il foglio ad Aurel Mrruku — _«la maggior parte sono in UAT tranne i punti 4, 8,
13, 14 e 17»_ — **indicando la riga 14 tra quelle su cui non aveva informazioni**. Lo stato
di un punto gia consegnato era noto solo a chi lo aveva fatto.

**🔴 La PR #141 e aperta da quattro giorni senza un solo evento, e non e stato costruito
nulla.** Creata il 24/12 16:59:32Z, `updated_at` ancora **un secondo dopo la creazione**:
nessuna review, nessun commento, nessun push, nessuna label, 0 review e 0 commenti su 32 file
e +885/-79. 🔴 **Nessun commit e arrivato su alcun branch del repository il 26, 27 o 28
dicembre** — `origin/DevMain` e ancora fermo al commit di conoscenza della nightly del 25/12.
🔴🔑 **Il divario quindi si allarga**: il foglio dichiara ora **dieci** righe `In UAT` a fronte
di un branch di integrazione a cui non viene aggiunto nulla dalla vigilia di Natale. Vedi
**#425**.

**🟢🔑 La produzione tace da cinque giorni consecutivi.** **Zero** notifiche di eccezione
Salesforce di qualunque tipo tra il 24 e il 28 dicembre, confermato da due query di forma
diversa: nessun errore di `LeadConversionTrigger` (**#447**), nessuno di
`Update_Lead_Consent` (**#423**), nessuno di `OrderItemTrigger` (**#459**). **Registrato come
assenza, non come risoluzione** — nulla e stato modificato in nessuno dei tre, e le due utenze
che il **#447** richiede sono dovute da **dodici giorni**.

**🔑 Una divergenza di registro e stata trovata e lasciata deliberatamente.** Sotto
`not_built` per `INT-01` il registro riporta ancora _"no agent, zona or provvigione field on
User, Account, Lead or Order in the org or in force-app"_. **Il sorgente contiene ora dieci
campi di quel tipo** piu l'handler che ne mantiene due, quindi la parte su `force-app` e
falsa. ⚠ La voce afferma anche _"in the org"_, cosa che solo `org-status-check` puo
verificare, e riscrivere meta affermazione lascerebbe in piedi l'altra — e stata quindi
segnalata sul **#169** per quella procedura. Il registro resta **v1.6**, **diciottesima** run
consecutiva.

**🔴 Cosa altro non hanno prodotto i tre giorni.** `#tproj-pienissimo` in silenzio da un
**settimo** giorno consecutivo, senza lo status settimanale del lunedi; il gruppo marketing in
silenzio dalle 13:16 CET del 23/12, quindi la mail Academy del **#467** continua a non
esistere a **22 giorni dall'edizione del 19 gennaio**; nulla sull'esenzione San Marino a
**quattro giorni dall'obbligo del 1 gennaio** (**#448**) — mentre un'altra mail della stessa
persona ha avuto risposta in quattro ore; Fathom vuoto alla **sessantanovesima** run; la
canvas Slack invariata da **130 giorni**; nessuna risposta ad alcun report notturno, ormai
quindici.

## Aggiornamento 31/12/2026 - tre ordini non arrivano a Mexal, e l'impostazione che blocca il primo e errata per ogni Paese estero

Tre giorni analizzati — martedi 29, mercoledi 30 e giovedi 31 dicembre — a partire dal
watermark del 28/12. 🔴 **Due di questi giorni sono stati rianalizzati**: i run del 29 e
del 30 dicembre hanno entrambi prodotto il loro aggiornamento, entrambi non sono riusciti
a fare push, ed entrambi sono andati persi su ogni ramo. I loro risultati sopravvivono
solo nei report inviati al gruppo di sviluppo, e sono riportati qui sotto. ROMI non ha
lavorato il 30 e il 31 dicembre; l'attivita della finestra e **una merge il martedi e uno
scambio di mail il giovedi**.

**🔴🔑 Un ordine di produzione non si e potuto fatturare, e la causa e un valore che Mexal
non accetta — vedi #470.** La casella amministrazione, **31/12 09:56:10Z**, a Elena Spini
e Aurel Mrruku, cc Fabrizio Paganelli, oggetto _"Errore su Ordini"_:

> _"dovremmo fatturare questo ordine, ma non è passato su mexal / potreste verificare il
> motivo ?"_

Aurel Mrruku ha risposto alle **11:54:03Z — un'ora e cinquantotto minuti dopo**:

> _"l'ordine 00009387 (COSENZA GASTRO GMBH) non è passato perché **Mexal ha rifiutato
> l'aggiornamento dell'anagrafica del cliente, che avviene subito prima dell'invio
> dell'ordine**. Per i clienti tedeschi Salesforce invia il campo "Fatturazione
> elettronica" con valore N, mentre **Mexal accetta solo P (PDF) o S (B2B)**. La stessa
> impostazione vale per tutti i Paesi esteri tranne San Marino, quindi da capire se va
> corretta anche per i prossimi ordini."_

🔑 **L'aggiornamento dell'anagrafica e una precondizione dell'invio dell'ordine**, quindi
se viene rifiutato l'ordine non esce mai da Salesforce. E un blocco sugli ordini, non un
problema di qualita del dato.

🔑 **Il sorgente chiarisce cio che la mail lasciava aperto.** La tabella e
`Residenza_Fiscale__mdt`, letta da `FiscalResidenceResolver` e inviata da
`MexalCustomerCreateService` (`MexalCustomerCreateService.cls:174-217`). Tutti i **29**
record sono stati letti su `DevMain` a `38ff03b`:

| `Fatturazione_Elettronica__c` | Righe |
| --- | --- |
| `S` | solo `IT` |
| `P` | solo `SM` |
| **`N`** | **le altre 27** — ogni Paese UE ed extra UE, piu il default `Altri_Paesi` |

🔴 **Quindi non e un problema tedesco.** Ogni cliente estero ha un valore che Mexal
rifiuta; la Germania e semplicemente il primo ad essere stato fatturato. ⚠ L'org non e
stata aperta, e **il punto #404 registra che questa stessa tabella e stata modificata
direttamente in produzione il 9 dicembre e mai riportata nel repository**, quindi sorgente
e produzione sono gia noti per divergere sulla riga di San Marino. Quale valore usare e la
domanda posta al cliente, e **non ha avuto risposta**.

**🔴 Sono stati trovati altri due ordini fermi, per un motivo diverso — vedi #471.** Nella
stessa mail: `00009366` del **15/12** e `00009423` del **22/12**, entrambi rifiutati con
_"Codice di pagamento errato o non codificato"_. Salesforce non invia quel campo con
l'anagrafica, quindi ROMI ritiene — _"pensiamo"_, dichiaratamente non verificato — che il
codice da correggere sia nella scheda del cliente su Mexal, e ha chiesto al cliente di
controllarlo. 🔴 **Entrambi hanno fallito in silenzio e sono rimasti cosi per sedici e
nove giorni**, trovati solo perche e stato sollecitato un terzo ordine non collegato.
**Nulla rileva la condizione**, quindi tre e il numero che qualcuno ha cercato, non quello
che esiste. Il report anomalie che li intercetterebbe (#446) e atteso da **quindici
giorni**.

**🔴 Nessuno ha detto se l'anno contabile 2027 sia aperto su Mexal — vedi #472.** La
seconda delle due conferme chieste da Aurel Mrruku:

> _"**L'anno contabile 2027 è già aperto su Mexal?** Da domani gli invii da Salesforce
> useranno il 2027: se non è ancora aperto, l'ordine potrebbe essere rifiutato di nuovo."_

🔑 Mexal tiene i documenti in **una tabella separata per anno solare** — fatto stabilito
dal cliente stesso il 16 novembre — e la **lettura** delle fatture e stata progettata
attorno al passaggio d'anno interrogando entrambi gli anni. **Nulla in questo record copre
il lato invio ordini.** Chiesto con meno di dodici ore di anticipo, senza risposta, e
**blocca il rinvio di tutti e tre gli ordini fermi**.

**🟢🔑 La PR #141 e stata mergiata al quinto giorno — vedi #425.** `38ff03b`,
**29/12 14:05:18Z**, da `aureliii`, 32 file, **+885/-79**. Porta le righe del foglio
richieste **10** (#443), **12** (#440), **15** (#437), **19** (#436) e **20** (#458) su
`DevMain`, piu la modifica sul Contatto di #435. **La lettura del 28 dicembre — il foglio
che corre avanti rispetto al branch — e superata.** 🔴 Ma e la **quarta merge consecutiva
senza revisione**: #138, #139, #140 (mergiata in 86 secondi) e #141, tutte aperte da Anita
Aga, tutte mergiate da Aurel Mrruku, **0 revisioni, 0 commenti e nessuna descrizione su
nessuna di esse**. 🔴 E **merge non significa deploy** — nessun run ha mai verificato che
`DevMain` sia arrivato a un'org UAT. **Nessun commit e arrivato su alcun ramo il 30 o il
31 dicembre** e non esiste alcuna nuova pull request.

**🔴 Al cliente l'UAT non e ancora stato mostrato, e nessuno ha fissato una data — vedi
#469.** Elena Spini ad Aurel Mrruku, DM Slack, **29/12 17:05:20 CET**, tre ore dopo la
merge: _"mi dici solo quando vogliamo far vedere a Fabrizio il tutto in UAT?"_ Tutte e sei
le repliche dei quattro minuti successivi riguardano il meeting e non la data, e lo
scambio si chiude con _"appena torniamo dalle vacanze abbiamo detto"_. Lo slot
`[PIENISSIMO] - Follow-up Interno` previsto quel pomeriggio **non si e tenuto** e non ha
prodotto ne invito, ne appunti, ne cartella, ne registrazione — mentre le call LIFE365 e
VISION dello stesso giorno hanno prodotto tutti e tre. ⚠ L'attribuzione a Fabrizio
Paganelli e **dedotta, non dichiarata**.

**🟢🔑 La produzione e silenziosa da otto giorni consecutivi.** Zero notifiche di
eccezione Salesforce di qualsiasi tipo dal 24 al 31 dicembre, verificato ogni notte con
due interrogazioni di forma diversa. **Registrato come assenza, non come risoluzione**:
#447, #423 e #459 sono invariati, e i due id utente che servono a #447 sono attesi da
quindici giorni.

**⚠ Sono arrivati tre screenshot di rendicontazione senza alcun testo.** Anita Aga ad
Aurel Mrruku, 31/12 16:18–16:22 CET: viste settimanali Clockify dal 1 al 9 dicembre su tre
codici progetto, uno dei quali e quello di Pienissimo. Il lavoro descritto nella voce del
9 dicembre imputata a Pienissimo non corrisponde a nulla del vocabolario di questo
progetto. **Non e stato aperto alcun punto e non si trae alcuna conclusione** — i messaggi
non contengono testo, e solo le due persone di quella conversazione possono dire di cosa
si tratti.

Il foglio delle richieste e **invariato dal 28/12 14:30:09Z**, la riga 16 resta senza
spiegazione al terzo sollecito, `#tproj-pienissimo` e silenzioso da dieci giorni, il
canvas e fermo da 133 giorni, e il registro dei requisiti resta a **v1.6** per il
ventunesimo run consecutivo.
