# [ROMI-PIENISSIMO] Temi aperti biglietti — 2026-12-09

**Fonti:** [meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md](../2026-12-09-temi-aperti-biglietti-transcript.it.md) (trascrizione originale in italiano, 01:10:26, ~58 KB, letta integralmente) · gli Appunti di Gemini della stessa call, Drive `1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc`, condivisi alle 11:17:51Z, mail degli appunti Gmail `1a25a87152145af8` · la mail di recap al cliente di Elena Spini, thread Gmail `1a25c090ead784d1`, inviata il **2026-12-09 alle 18:20:15Z** · la DM interna ROMI del pomeriggio, Slack `D0B5QHS2T7H` 11:36–19:01 CET

**Partecipanti:** ROMI — Elena Spini (ha condotto, condiviso lo schermo ed eseguito le modifiche in produzione), Aurel Mrruku (**opzionale sull'invito**, presente per tutta la call). Pienissimo — Fabrizio Paganelli (entrato in ritardo), Rebecca Marmo (**non sull'invito** — che riportava la casella `amministrazione`).

> **⚠ Avvertenza sull'attribuzione.** Le etichette in questa trascrizione sono insolitamente pulite: tutti e quattro i partecipanti vengono chiamati per nome e le spiegazioni tecniche restano ad Aurel Mrruku. **Il problema qui è il riassunto automatico, non le etichette:** Gemini colloca tutta la call a **gennaio** (_"lunedì 14 o martedì 15 gennaio"_, _"assenza dal 15 al 18 gennaio"_, _"il go-live è stato fissato per metà gennaio"_). La trascrizione **non nomina alcun mese**; il 14 dicembre 2026 è un lunedì e l'assenza del 15–18 dicembre è già a record. **Vale la trascrizione; il mese è un'inferenza di Gemini.**

> **Contesto:** il meeting dedicato ai biglietti promesso nella mail di migrazione del 4 dicembre e fissato lo stesso giorno ([OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)), tenuto il giorno prima della scadenza dell'export completo del cliente e cinque giorni prima del go-live. È la **prima sessione Pienissimo dal 2 dicembre a lasciare un qualsiasi artefatto testuale**, e la prima sessione con il cliente dal 19 novembre.

---

## Il punto principale

🟢🔑 **La data di go-live è arrivata per la prima volta dalla voce del cliente dopo la PEC.**

> _Fabrizio Paganelli:_ **"Poi dopo se riusciamo lunedì 14 siamo live, sennò martedì 15."**
>
> _Elena Spini:_ _"Esatto. Ci sentiamo comunque prima venerdì per aggiornamenti della situazione."_

Diciannove giorni di silenzio in entrata non si sono interrotti — da Pienissimo non arriva nulla di scritto — ma una frase registrata del loro project lead vale più delle mail senza risposta che sostituisce. Vedi [OI-392](../../notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).

🔴 **Il secondo punto è l'opposto.** Il rimedio scelto dal cliente — il biglietto omaggio — **non ha un percorso nel sistema**: DocuSign è il trigger dell'ordine e una fattura a zero non è emettibile, quindi quella sera Pienissimo ha ricevuto una **procedura manuale in sette passaggi** → [OI-405](../../notes/items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md).

---

## Decisioni

### Go-live → [OI-392](../../notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)

**Lunedì 14 dicembre, con ripiego martedì 15**, preceduto da un allineamento di gruppo **venerdì 11 dicembre**. 🔴 Aurel Mrruku ha dichiarato in call di essere assente dal **15 al 18**; il gruppo ha ritenuto sufficiente la copertura fino al 14.

### Biglietti di eventi passati → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

**Aggiornamento massivo a `Utilizzato` dopo la migrazione**, invariato rispetto al 4 dicembre — e ora con la modalità di guasto esplicitata:

> _Aurel Mrruku:_ _"Quando sarà il primo di gennaio, la Rebecca farà invio biglietti e **manderà via tutti i biglietti relativi ai clienti che hanno comprato l'Academy nel 2026** … ma anche quelli che l'avevano comprata negli anni precedenti"_

🔴 Registrato come **`[Non assegnato]`**.

### I ~50 biglietti Academy → [OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)

🟢 **Biglietti omaggio per l'Academy 2027**, decisione del cliente. 🟢 **La derivazione di _"circa 50"_ è finalmente a record**: una sola edizione, l'**Academy 2026**, clienti che hanno pagato e non hanno partecipato. 🔴 Nessuna query né elenco a supporto del numero.

### La procedura → [OI-405](../../notes/items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md) · [OI-406](../../notes/items/OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md)

Opportunità → preventivo con **prodotto omaggio** → **DocuSign non è bypassabile** → ordine → **righe d'ordine portate a `pagato` a mano** (nessuna fattura a zero è possibile) → asset a `disponibile` → invio automatico. L'automazione è proposta come _"primo passaggio della Fase 2"_. 🔴 Nella stessa mail è stata inviata al cliente un'**alternativa tampone che sostituisce temporaneamente il referente principale** per sopprimere la mail del preventivo, con il rischio di _"database sporco"_ dichiarato e nessun presidio associato.

### Fatturazione elettronica San Marino → [OI-404](../../notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)

Fabrizio Paganelli ha portato un obbligo in vigore dal **1° gennaio 2027** che il record ROMI non conteneva, già attivo in Mexal dal 4 dicembre. La riga `Residenza_Fiscale` di San Marino è stata modificata **dal vivo, in produzione**: `Sezionale_IVA__c` **1 → 5**, `Fatturazione_Elettronica__c` **P → S**. L'Italia è stata controllata e lasciata invariata. 🔴 **Il repository contiene ancora i valori precedenti**, quindi il prossimo deploy annullerebbe un'impostazione normativa.

### Storico e accessi

🟢 **Del sistema precedente resta attiva una licenza master** per documenti passati e presenze agli eventi passati — scelta del cliente, senza data di fine né costo dichiarato. 🟡 **I permessi dell'utenza marketing restano da amministratore** fino a quando il cliente non specificherà come restringerli → [OI-397](../../notes/items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md).

---

## Azioni

| Responsabile | Azione |
| --- | --- |
| Rebecca Marmo | Rispondere sulle modifiche ai template dei biglietti Academy · richiedere l'utenza marketing a Matteo Distaso (passkey via Proton) |
| Aurel Mrruku | Ripristinare la mappatura edizione — 🟢 **fatto alle 14:22 CET** ([OI-394](../../notes/items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)) |
| Elena Spini | Cancellare il record di test annotato sull'edizione test ([OI-403](../../notes/items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)) · inviare le istruzioni omaggio — 🟢 **inviate alle 18:20:15Z** |
| Fabrizio Paganelli | **Telefonare** al team tecnico sulle tabelle per la migrazione · leggere la mail sui corsi Cloud ROMI |
| Il gruppo | Allineamento **venerdì 11/12** prima del go-live |
| 🔴 Non assegnato | L'aggiornamento massivo a `Utilizzato` · i ~50 riemessi · un flusso di eccezione per la Fase 2 · la formazione all'amministrazione sul forzare gli stati · la definizione dei permessi marketing · la **matrice degli accessi utente** nella documentazione tecnica |

🔴 **Sei azioni su quattordici non hanno un responsabile, e sono tutte quelle tecniche.**

---

## Domande aperte e rischi

- 🔴 **L'invio di gennaio è un rischio di invii errati verso clienti reali in una data nota**, e il rimedio è non assegnato a quattro giorni dall'assenza dell'unico sviluppatore.
- 🔴 **Rebecca Marmo ha obiettato due volte sul volume** — ~50 preventivi a zero con firma — **e non ha ricevuto risposta.**
- 🔴 **Le date dell'Academy sono diventate più vaghe**: _"metà gennaio"_, contro il 18–20 e il 19–21 già a record ([OI-391](../../notes/items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)).
- 🔴 **Il cliente ha individuato il raggio d'azione dell'utenza admin condivisa che ROMI non aveva segnalato** — tabelle di mappatura e codici prodotto, entrambi già rotti a mano questo mese.
- 🔴 **Nessuno ha chiesto perché il cliente non ha mai adottato la piattaforma**, con entrambi i suoi referenti presenti per settanta minuti — dodicesimo giorno.
- ⚠ **L'export atteso per il 10 dicembre viene sollecitato per telefono**, e una telefonata non lascia traccia.

---

## Note

- 🔑 **I biglietti delle edizioni passate non contengono i partecipanti** — solo l'ordine e il referente aziendale, perché i rappresentanti del cliente non hanno completato l'inserimento dei nominativi. La chiusura massiva è l'unica strada possibile anche in principio.
- 🔑 **Le presenze agli eventi passati si consulteranno nel sistema precedente, non in Salesforce** — il che chiude una questione di perimetro della migrazione invece di lasciarla come omissione.
- 🔑 I contatti che l'estrazione del cliente non ha potuto agganciare a un'azienda stanno in una list view condivisa **`Lead referenti marketing`** che il cliente dovrà lavorare progressivamente, decisione presa con Sabatino Rinaldi → [OI-351](../../notes/items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).
- 🟡 Elena Spini ha eseguito una **simulazione dal vivo** di un preventivo a zero portato a `firmato` con gli strumenti di ispezione, e l'ordine non è stato generato → [il flusso preventivo-ordine](../../notes/flows/The%20quote%20to%20order%20flow.md).
- 🟡 Rebecca Marmo ha verificato in call un'azienda cliente specifica come esempio. ⚠ **L'azienda non viene deliberatamente riportata qui**; il dato rilevante è che casi specifici sono stati controllati.
- 🟡 ROMI ha offerto al cliente posti ai propri corsi Cloud — _"È un regalo che fa Romi"_ — che né Fabrizio Paganelli né Rebecca Marmo avevano ricevuto; la mail era andata a Daniela Morgese.
- 🔴 **Non esiste alcuna registrazione.** La cartella della sessione contiene solo il documento degli appunti, e Fathom ha restituito zero per la cinquantaseiesima volta consecutiva.
