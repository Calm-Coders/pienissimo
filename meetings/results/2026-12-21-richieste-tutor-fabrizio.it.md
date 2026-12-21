# [ROMI-PIENISSIMO] - Richieste Tutor/Fabrizio — 21/12/2026

**Fonti:** [meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md](../2026-12-21-richieste-tutor-fabrizio-transcript.it.md) (trascrizione originale in italiano, 01:33:03, ~85 KB, letta integralmente) · documento con appunti di Gemini e trascrizione, Drive `1RftArjgDa1nuT_Tf15f9zoT1ddBx7Ej3otDIpmUMb-I`, proprietaria Elena Spini, condiviso il 21/12/2026 alle 12:41:17Z · mail con gli appunti di Gemini, Gmail `1a2989fc8874948b` 12:42:16Z · il foglio delle richieste letto prima e dopo, Drive `1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8` (ultima modifica 17:51:06Z) · il thread con Kreosoft sul nome del campo, Gmail `1a299934ae6d62fc` 17:08–17:32Z

**Partecipanti:** ROMI — Elena Spini, Aurel Mrruku. Pienissimo — Fabrizio Paganelli, Elisa Migliano (tramite l'invito a `amministrazione@pienissimo.com`). 🔴 **Rebecca Marmo non era presente**: la richiesta sulle date in community arriva in riunione solo perche Elena Spini la riporta. Mirko Merendi e Daniela Morgese sono citati, non presenti.

> **⚠ Avvertenza sull'attribuzione, qui peggiore del solito.** Lunghi passaggi etichettati **Elisa Migliano** sono con ogni evidenza di Fabrizio Paganelli: a 00:55:39 Aurel Mrruku risponde _"Pardon **Fabrizio**, ma non ho capito cosa intendi per scorrere"_ subito dopo un'etichetta `Elisa Migliano:`, e lo stesso blocco contiene _"sono andato di la, mi sono messo di fianco ai tutor"_. **Il riassunto automatico di Gemini propaga l'errore**, attribuendo a Elisa Migliano le richieste sulla schermata prodotti e sulle tranche Mastery, e colloca inoltre **Rebecca** in riunione. L'attribuzione qui sotto e ricostruita dal contenuto.

> **Contesto:** e la call di smistamento a cui era stata rinviata la valanga di richieste del 16 dicembre — dodici mail del cliente in tre ore e mezza al terzo giorno lavorativo della piattaforma, parcheggiate per una settimana. Prenotata per un'ora alle 12:01; durata **01:33:03**, e alla fine sia Elena Spini sia Fabrizio Paganelli hanno tagliato punti per mancanza di tempo.

---

## In sintesi

🟢 **Il foglio ha finalmente delle priorita.** Contro **una priorita su diciannove righe** del 17 dicembre, il foglio delle richieste porta ora **sette High, tre Low e due TBD** su venti righe, ed Elena Spini lo ha condiviso come promesso (17:51:06Z). Era lo scopo della call, e ha funzionato.

🔑 **La questione dell'autonomia sui contratti ha avuto una risposta definitiva, e il cliente l'ha accettata.** I PDF dei contratti sono generati da Apex e HTML, quindi cambiare una virgola richiede AT/UAT → copertura test al 75% → validazione → rilascio. Fabrizio Paganelli: _"e molto limitante, pero e chiarissimo."_ Elena Spini ha poi impegnato ROMI a **formare l'IT interno del cliente a chiusura progetto**, nonostante l'obiezione esplicita di Aurel Mrruku, ripetuta due volte, che la piattaforma non si insegna in due sessioni.

🔑 **E emerso un dato di progetto che il cliente aveva sbagliato**: i bundle **si possono** vendere in vendita standard. Abilitare due righe di preventivo con lo stesso codice articolo permette quindi anche a un tutor di scegliere due volte lo stesso bundle, ed e stato rilasciato consapevolmente, lasciando la protezione all'attenzione dei tutor.

🟢 **Un punto e stato consegnato la sera stessa.** Mandato RID e categoria statistica Mexal mappati, caricati su tutta l'anagrafica e rilasciati, con i numeri comunicati al cliente per mail alle 17:32:52Z.

🔴 **E quattro righe a priorita High ne sono uscite senza responsabile, stima ne data** — perche la colonna `Owner` del foglio e stata eliminata per fare posto a `Priorita`.

---

## Decisioni

### 1. Le modifiche al testo dei contratti restano a ROMI; l'IT del cliente sara formato → [OI-457](../../notes/items/OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md)

> _Aurel Mrruku (00:09:55):_ **"su Sales Force tu non puoi fare modifiche direttamente in produzione a livello di codice … si applica la modifica su AT, si copre quella modifica tramite dei test … almeno al 75% … poi devi fare una richiesta di portare in produzione"**
>
> _Aurel Mrruku (00:16:53):_ **"se modifichi anche una virgola di questa frase, lo devi per forza fare in un ambiente di testa"**
>
> _Fabrizio Paganelli (00:19:46):_ **"gli scenari sono due … dobbiamo o chiamare a voi oppure se avessimo un IT interno, far fare all'IT interno questo tipo di modifica … e molto limitante, pero e chiarissimo"**
>
> _Elena Spini (00:21:22):_ **"a chiusura del progetto facciamo tutta la parte di passaggio di consegna, cosi che siete totalmente autonomi anche nel fare queste modifiche"**
>
> _Aurel Mrruku (00:22:25):_ **"non si puo fare formazione in due sessioni a qualcuno per spiegare una cosa cosi complessa, Elena?"** → _Elena Spini:_ **"Per me sara cosi, sara cosi, non preoccupatevi."**

⚠ **Un impegno senza data e senza perimetro**: "ore di formazione" a una chiusura progetto che e essa stessa incerta. 🔑 La regola del 75% e ora una **giustificazione esposta al cliente sui tempi di ROMI**, e la suite su cui poggia e quella registrata come rotta ([OI-64](../../notes/items/OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md), [OI-66](../../notes/items/OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md)). ⚠ L'alternativa di Aurel Mrruku — spostare i passaggi piu soggetti a modifica su **campi** del preventivo o dell'opportunita, modificabili in produzione senza rilascio (00:18:02) — e stata spiegata, compresa e mai dimensionata.

### 2. Data inizio **e** data fine sulla sottoedizione in community, High → [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)

Sulla **pagina community della sottoedizione dell'evento**, entrambe le date visibili anche quando coincidono. Elena Spini ha stimato **mezz'ora**; priorita High _"perche incide per l'Academy"_, l'edizione del **19 gennaio**. 🟢 I biglietti gia inviati non sono un problema: la pagina e servita dinamicamente, quindi _"nel momento in cui faccio un rilascio in produzione in automatico, anche se lo stesso link vedra la data inizio data fine"_. Aurel Mrruku ha chiesto di svilupparlo subito. ⚠ Il merge field della **mail biglietto**, oggetto originario di questo punto, non e stato discusso.

### 3. Prezzo netto dei componenti bundle High, totale tranche Low → [OI-444](../../notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)

> _Fabrizio Paganelli (00:30:32):_ **"Io qui vorrei vedere il prezzo netto totale di ogni singolo componente del bundle."** → _Aurel Mrruku:_ **"Corretto, e fattibile"**

Fattibile a livello di riga perche prezzo × quantita e gia disponibile. Il totale di **tranche** richiede un nuovo campo aggregato piu il ricalcolo a ogni salvataggio di riga, quindi Fabrizio Paganelli lo ha rinviato: _"per il momento se mi mettete gia il prezzo netto dei componenti del bundle e gia sufficiente."_ Il foglio ha diviso la riga 7 in **7.1 High** e **7.2 Low**.

### 4. Due righe con lo stesso codice articolo in vendita standard, High → [OI-436](../../notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)

Il caso: una Mastery da €14.000 per due persone, divisa in due tranche da €7.000 con scadenza 28 febbraio e 31 marzo. **Perche il blocco esisteva** — Aurel Mrruku, 01:00:08: _"questa e una cosa voluta … avevamo pensato ai prodotti plus che dovevano essere un prodotto solo e poi si espandeva in cinque tranche"_. **Stima: mezza giornata.**

🔑 **L'effetto collaterale era noto prima dell'approvazione.** Aurel Mrruku (01:02:55): _"vendita standard per la nostra sfortuna include anche i bundle … i tutor devono essere attenti a non selezionare due volte lo stesso bandle."_ Fabrizio Paganelli credeva il contrario (01:06:00): _"io ero convintissimo che nella vendita standard i tutor non potessero selezionare i bundle"_. Elena Spini lo ha corretto: il tipo WooCommerce esiste solo per mandare il link di pagamento, _"ma non l'abbiamo limitato sulla vendita standard"_. Ha rilasciato comunque: _"questa cosa qua facciamola perche per il tutto e importante"_, riservandosi di decidere piu avanti se bloccare del tutto i bundle.

### 5. Checkbox `Iniziativa cliente` al posto di un tipo di record, High → [OI-441](../../notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)

Il requisito reale e **attribuire una vendita standard al marketing o all'iniziativa del cliente**. Elena Spini ha rifiutato il tipo di record — _"se tanto e la vendita e la stessa … piuttosto possiamo fare vendita standard e aggiungere qua un campo"_ — e la call ha definito una **checkbox non obbligatoria sulla schermata di nuova opportunita**, visibile ai tutor, con default false che significa marketing. ⚠ Una picklist e stata proposta sia da Elena Spini sia da Aurel Mrruku e **rifiutata dal cliente**; se comparisse una terza origine, il campo non potrebbe rappresentarla. 🔴 Elena Spini ne ha indicato lei stessa il limite: _"poi pero e la bonta del tutor inserire questa indicazione."_

### 6. Mail di accettazione: il testo e del cliente, la scelta del template e di ROMI → [OI-445](../../notes/items/OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md) + [OI-460](../../notes/items/OI-460%20The%20acceptance%20email%20template%20must%20be%20chosen%20by%20product%20macrocode.md)

> _Aurel Mrruku (00:36:32):_ **"Parte alta c'e destinatario, oggetto e messaggio. Parte bassa c'e contenuto aggiunto automaticamente"**

Elena Spini ha mostrato dal vivo Setup → Modelli email Classic → `Quote Acceptance Request` → _"modifica versione HTML"_, compreso come richiamare i campi dinamici. 🔑 **La mappatura e agganciata al prodotto, non alla tipologia di vendita**, e la ragione l'ha data Elisa Migliano (00:47:53): _"io andrei piu con il **macrocodice del prodotto** perche il servizio performance lo possiamo vendere anche con Wo-Commerce … non e una legge una tipologia di vendita."_ Elena Spini ha indicato la soluzione: **custom metadata piu un flusso**. ⚠ La mappatura non esiste ed e dovuta da Elisa Migliano.

### 7. Filtro utente sulle dashboard dei tutor, Low → [OI-437](../../notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)

Replicare le dashboard con un filtro utente; la direzione mantiene la vista completa. ⚠ Subordinato al fatto che le dashboard siano quelle giuste, cosa che il cliente non ha mai confermato ([OI-377](../../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)).

### 8. Finestra gestione prodotti, Low — _"una cosa estetica"_ → [OI-443](../../notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)

La discussione piu lunga sulla modifica piu piccola. 🔑 **Il layout contestato e quello che il cliente stesso aveva chiesto di cambiare** — Elena Spini: _"Aurel vi sta dicendo era gia cosi, gliel'avete fatto modificare"_, con risposta _"a sto punto rimettiamolo cosi"_. Chiusa dal cliente: _"non ho voglia di dibattere su questa cosa … mi sembra che stiamo soltanto perdendo tempo."_ ROMI alzera la finestra e rimpicciolira i pulsanti.

### 9. Mexal: entrambi i campi mappati, su tutto lo storico, quella notte → [OI-438](../../notes/items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)

**Perche servono ai tutor** — Fabrizio Paganelli (01:15:52, 01:23:57): il mandato _"pilota poi la modalita di pagamento"_, e la categoria statistica e dove sta _"cliente insolvente"_, quindi _"per il tutor e fondamentale sapere se quel cliente e solvente."_

🔑 **Aurel Mrruku ha letto ad alta voce il proprio commento nel codice**: _"campo libero in attesa della sincronizzazione con il gestionale, categoria statistica maxal"_ — il campo era stato lasciato non sincronizzato deliberatamente. Anziche far forzare a Fabrizio Paganelli una modifica fittizia su ogni cliente Mexal per innescare la sync notturna, si e preso l'intero lavoro: _"stanotte li prendo prendo tutti i cambi su tutto il vostro database"_, dal 2024 o dall'inizio dell'anagrafica. Fabrizio Paganelli: _"non devo fare nessuna modifica io."_

🟢 **Fatto in giornata**: 575 Account con mandato RID, 251 con categoria statistica, sync notturna di entrambi rilasciata in produzione e cliente informato per mail alle 17:32:52Z. Mirko Merendi ha indicato il campo Mexal `cod_cat_sta` alle 17:15:29Z, **sette minuti** dopo la richiesta.

---

## Azioni

| # | Azione | Responsabile | Stato |
| --- | --- | --- | --- |
| 1 | Testare il contratto **CORSI** corretto e dare conferma | Fabrizio Paganelli | 🔴 Aperta — _"dopo magari faccio un test e vi do conferma"_, non pervenuta |
| 2 | Inviare le correzioni del contratto **PPLUS** | Fabrizio Paganelli | 🔴 **Dovuta da sei giorni** — promessa il 15/12, ripromessa qui, senza data |
| 3 | Decidere se bloccare i **bundle** in vendita standard | Fabrizio Paganelli | 🔴 Aperta, senza data |
| 4 | Scrivere a ROMI per attivare l'utenza **Performance Plus** | Fabrizio Paganelli | 🔴 Aperta → [OI-461](../../notes/items/OI-461%20The%20Performance%20Plus%20user%20exists%20in%20production%20and%20was%20never%20used.md) |
| 5 | Chiedere a Kreosoft il campo Mexal della **categoria statistica** | Fabrizio Paganelli | 🟢 **Fatta alle 17:08:14Z**, risposta `cod_cat_sta` alle 17:15:29Z |
| 6 | La mappatura **prodotto → template email** | Elisa Migliano | 🔴 Aperta → [OI-460](../../notes/items/OI-460%20The%20acceptance%20email%20template%20must%20be%20chosen%20by%20product%20macrocode.md) |
| 7 | Rivedere le tre mail di esempio e confermarne la validita | Elisa Migliano | 🟡 In corso — _"le riguardo perche sono passati un tot di mesi"_ |
| 8 | Modificare in autonomia il testo di `Quote Acceptance Request` | Elisa Migliano | 🟡 Istruita; nessuna fonte dice che sia stato fatto |
| 9 | Condividere il foglio con le priorita a tutti i partecipanti | Elena Spini | 🟢 **Fatta, 17:51:06Z** |
| 10 | Rinviare a Elisa Migliano l'esempio mail Performance | Elena Spini | ⚠ Non accertata — il PDF sorgente e stato toccato alle 11:49:02Z |
| 11 | Erogare la formazione all'IT a chiusura progetto | Elena Spini | 🔴 Aperta, senza data → [OI-457](../../notes/items/OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md) |
| 12 | Data inizio/fine sulla sottoedizione in community | Aurel Mrruku | 🔴 Aperta, ~30 min, **High** |
| 13 | Prezzo netto dei componenti bundle sulla riga | Aurel Mrruku | 🔴 Aperta, **High** |
| 14 | Totale netto della tranche in list view | Aurel Mrruku | 🔴 Aperta, **Low** |
| 15 | Consentire codici articolo duplicati in vendita standard | Aurel Mrruku | 🔴 Aperta, ~mezza giornata, **High** |
| 16 | Checkbox `Iniziativa cliente` | Aurel Mrruku | 🔴 Aperta, **High** |
| 17 | Mappare e caricare mandato RID + categoria statistica | Aurel Mrruku | 🟢 **Fatta e rilasciata in giornata** |
| 18 | Alzare la finestra prodotti e rimpicciolire i pulsanti | Aurel Mrruku | 🔴 Aperta, **Low** |

---

## Domande aperte e rischi

- 🔴 **Il vuoto di classificazione per cui la call esisteva non e stato colmato.** In 1h33m nulla separa Fase 1, manutenzione e modifica a pagamento. Nessuna riga porta un costo, una fase o una posizione contrattuale, e le parole non sono mai state pronunciate. → [OI-434](../../notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)
- 🔴 **La colonna `Owner` del foglio e stata eliminata.** Quindici righe esplicitamente di Aurel Mrruku il 17/12 sono ora senza responsabile sull'unica superficie di smistamento del progetto.
- 🔴 **Due righe su venti non sono mai state nominate**, tra cui la riga 20 (`Pienissimo Lab` nella picklist sottocategoria sotto Corsi), marcata **High** → [OI-458](../../notes/items/OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md). La riga 17 (`Note e Tag`) non ha stato; se i **tag** siano mai stati consegnati non e accertato.
- 🔴 **`Nome referente` e il difetto a priorita piu alta del lotto e ha avuto 38 secondi.** Elena Spini lo ha circoscritto utilmente — _"mancava la **lookup** sul preventivo del nome referente"_ — poi la frase si e interrotta a meta e la call e andata avanti. Nessuna riproduzione, nessun responsabile, nessuna data. → [OI-440](../../notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)
- 🔴 **Il cambio ragione sociale e stato rinviato per la terza volta, per mancanza di tempo, senza indicare la prossima occasione**, e porta ora `Low` — su una modifica che tocca anagrafica cliente, codice Mexal, contratti firmati e ordini aperti. → [OI-439](../../notes/items/OI-439%20There%20is%20no%20agreed%20handling%20for%20a%20change%20of%20ragione%20sociale.md)
- ⚠ **Una seconda segnalazione sulla schermata prodotti non ha nessuna riga**: la schermata di **modifica** di un preventivo esistente nasconde le righe oltre uno o due codici, segnalata con una causa concreta (_"i tutor … si rendono conto che hanno sbagliato, vanno in modifica"_) e liquidata con _"capiamo anche su questo cosa riusciamo a fare"_.
- ⚠ **Un'utenza condivisa Performance Plus vanifica sia l'attribuzione `Iniziativa cliente` sia qualsiasi filtro utente sulle dashboard.** Nessuno lo ha sollevato.
- 🔴 **ROMI e chiusa il 24, il 30 e il 31 dicembre**, con tutte le righe High non iniziate e l'Academy il **19 gennaio**.
