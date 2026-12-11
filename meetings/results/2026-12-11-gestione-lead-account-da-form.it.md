# [ROMI-PIENISSIMO] - Gestione Lead/Account da form — 2026-12-11

**Fonti:** [meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md](../2026-12-11-gestione-lead-account-da-form-transcript.it.md) (trascrizione originale in italiano, 01:07:17, ~64 KB, letta integralmente) · documento di trascrizione Google Meet, Drive `1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk`, proprietaria Elena Spini, condiviso il 2026-12-11 alle 16:29:52Z, mail dei record Gmail `1a265f17446ab5e5` · la catena degli inviti, Gmail `1a260f40f91f7f95`, `1a2659baa8a71a81`, `1a2659f20d71f6c0` · la richiesta di Rebecca Marmo dello stesso pomeriggio, Gmail `1a265f577f13bfe9` · la DM interna ROMI, Slack `D0B5QHS2T7H` 08:49–17:43 CET

**Partecipanti:** ROMI — Elena Spini, Aurel Mrruku. Pienissimo — Fabrizio Paganelli, Matteo Distaso, Rebecca Marmo, Elisa Migliano, Roberto Cevoli, Christian Catalini. ⚠ **Sabatino Rinaldi, che aveva sollecitato questa sessione, non ha partecipato.** ⚠ **Per questa sessione non esistono né appunti di Gemini né registrazione** — solo la trascrizione.

> **⚠ Avvertenza sull'attribuzione.** Gli interlocutori si sovrappongono molto e singole frasi sono spezzate su più turni; l'attribuzione è ricostruita dal contenuto. ⚠ Le ultime ~20 righe della trascrizione sono una telefonata privata di Fabrizio Paganelli registrata dopo i saluti finali; è un record grezzo conservato, non viene modificato, e non ne viene ripreso nulla.

> **Contesto:** tenuta nel pomeriggio in cui la migrazione è stata dichiarata conclusa e il go-live per i tutor è stato fissato per lunedì 14 dicembre. È stata convocata perché la formazione marketing del 3–4 dicembre non aveva chiarito dove finiscono i record compilati dai form.

---

## Il titolo

🟢 **Ha fatto quello per cui era stata convocata.** Il percorso di riconoscimento dell'Azienda è stato dimostrato dal vivo in produzione davanti a sei persone del cliente: una compilazione la cui partita IVA corrisponde a un'azienda nota viene agganciata a quell'azienda — con il contatto creato se manca e le informazioni sotto una nuova opportunità — mentre una partita IVA sconosciuta genera un lead. La chiave del match è la **partita IVA**, perché è la chiave che usa Mexal.

🔴 **E ha prodotto tre risultanze per cui nessuno l'aveva convocata.**

1. 🔴 **ROMI ha indicato al cliente come aggirare la chiave del match.** Per consentire form brevi, l'indicazione è di nascondere `Azienda` e `Partita IVA` e precompilarli — la partita IVA con un valore **dinamico**, a causa di un controllo antiduplicato **che il rilascio di ROMI stesso aveva rimosso dalla produzione venticinque minuti prima**. Una partita IVA generata garantisce che il match non avvenga mai, cioè l'opposto del requisito per cui il disegno esiste.
2. 🔴 **Un test del form fatto dal cliente è scomparso.** Matteo Distaso ha ricostruito e pubblicato il form `Diretta` e lo ha inviato: nessun record è stato creato, e una compilazione rifiutata non lascia traccia da nessuna parte. Rinviato a un confronto di lunedì con Fabrizio Mastracci — il giorno del go-live.
3. 🔴 **Il marketing ha modificato a mano in produzione l'edizione di un biglietto pagato** con l'utenza amministratore, e lo ha dichiarato.

🟢 **Due nomi che il record non riusciva a collocare sono risolti:** Christian Catalini e Roberto Cevoli.

---

## Decisioni

### Il contratto dei campi del form → [OI-419](../../notes/items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md)

Obbligatori su ogni form Pienissimo: **nome, cognome, email, telefono, `Azienda`, `Partita IVA`, `Tipo opportunità`, `Tipo lead`**. Gli ultimi quattro possono essere nascosti e precompilati — la partita IVA solo con valore dinamico. `Categoria` e `Sottocategoria` sono facoltativi. I campi UTM sono nascosti e autocompilati dal link.

Tipi di record del lead: `Standard` di norma, `Diretta` per le dirette. Tipi di opportunità: tre oggi, _"molto probabilmente più in avanti diventano quattro"_, e il tipo determina quali prodotti possono entrare nell'ordine; tutto tranne i prodotti Plus può essere venduto come `Vendita da tutor`.

> _Aurel Mrruku:_ **"lato sales force ci interessa un valore … A noi basta che ci mandate il valore, tutto qui."**

### Dove sta la responsabilità

> _Aurel Mrruku:_ **"il nostro dovere e di dire 'per creare un lead deve per forza compilare questi campi'. Poi noi non sappiamo se i valori su questi campi sono i valori corretti. E un lavoro che si deve fare dalla parte di chi gestisce frontend."**

Nascondere i campi, precompilarli e gestire le picklist dipendenti è compito del cliente, nel costruttore di form o nell'HTML.

### Niente viene rimosso dai form senza una richiesta scritta

> _Elena Spini:_ **"se volete questa cosa me la dovete scrivere … mi fate una mail univoca con una richiesta con anche Daniela in copia"**

Perché azienda e partita IVA obbligatorie erano il primo requisito di Daniela Morgese → [OI-072](../../notes/items/OI-72%20Partita%20IVA%20mandatory%20on%20lead%20forms.md).

### L'etichetta `Società`

Il cliente la rinominerà `Azienda` nel form. Il cambio dell'etichetta a livello CRM è rimasto da verificare e la cambierebbe in ogni punto.

---

## Correzioni emerse in call

### I biglietti delle edizioni passate sono `Utilizzato`, non `non utilizzato` → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

Fabrizio Paganelli ha affermato che i biglietti 2025 migrati sarebbero stati `non utilizzato`; Elena Spini lo ha corretto. 🔑 La comprensione del cliente della chiusura eseguita quel pomeriggio era errata.

### La data tranche 01/01/2021 è deliberata → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

> _Fabrizio Paganelli, su `OC 1/77571`:_ **"erano quelli che noi avevamo messo … per gli ordini che devono essere ancora fatturati abbiamo messo a 1121"**

🔑 Quindi la data segnaposto su 645 righe Mexal è una convenzione del cliente, non un dato sporco — e **questa call è il canale della conferma** sui quattro ordini senza fattura che la mail delle 16:29Z ringrazia.

---

## Punti aperti sollevati

| Punto | Dove è finito |
| --- | --- |
| 🔴 Una compilazione rifiutata viene scartata senza alcun percorso di errore | [OI-420](../../notes/items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md) |
| 🔴 Il test del form `Diretta` è fallito e non è spiegato | [OI-421](../../notes/items/OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md) |
| 🔴 I valori di `Categoria` / `Sottocategoria` sono incompleti, e due valori proposti non esistono in nessuna org | [OI-422](../../notes/items/OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md) |
| 🔴 Il marketing ha modificato a mano l'edizione di un asset Academy in produzione | [OI-424](../../notes/items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md) |
| 🔑 Invii differenziati dei biglietti per l'anno accademico saltato | [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md) |
| 🟢 La comunicazione di fine importazione e il go-live per i tutor | [OI-417](../../notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md) |
| 🟡 Roberto Cevoli ha bisogno di supporto sui flussi marketing da Fabrizio Mastracci — **non calendarizzato** | — |

---

## Il caso a cui il disegno non risponde

> _Roberto Cevoli:_ **"un cliente potrebbe non avere ancora un locale, quindi non ha partita IVA … potrebbe essere una persona che vuole informarsi … non lo possiamo gestire in nessun tipo di stato, non esiste uno stato intermedio."**

Risolto con una partita IVA generata invece che con una decisione di disegno → [OI-419](../../notes/items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md).

## Che cosa è stato mostrato funzionante, con le parole di ROMI

> _Aurel Mrruku:_ **"quello che viene su lead non vince su quello che c'e gia sull'account … vince sempre l'account perche l'account e gia stato consolidato."**

> _Aurel Mrruku, sulla rete di sicurezza lato ordine per una partita IVA errata:_ **"quando ti da picche qualcuno deve entrare a mano sul sistema a mettere i dati a posto … c'e un controllo manuale, quindi siamo coperti."** ⚠ È a valle del lead e non serve a nulla per la segmentazione marketing.

## 🟢 Il marketing è sbloccato

> _Elena Spini:_ **"avevate chiesto anche di aggiungere questo campo nome form origine a livello di lead … ed e stato fatto anche per il record type a livello di campagne, e quindi adesso finalmente avete marketing e vi potete divertire con questo."**

→ [OI-401](../../notes/items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md), [OI-395](../../notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)
