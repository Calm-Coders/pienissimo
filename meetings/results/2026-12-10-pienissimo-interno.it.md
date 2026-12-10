# PIENISSIMO - Interno — 2026-12-10

**Fonti:** [meetings/2026-12-10-pienissimo-interno-transcript.it.md](../2026-12-10-pienissimo-interno-transcript.it.md) (trascrizione originale in italiano, 01:00:14, ~34 KB, letta integralmente) · documento di trascrizione Google Meet, Drive `1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4`, proprietaria Elena Spini, condiviso il 2026-12-10 alle 17:16:06Z, mail dei record Gmail `1a260f569312f907` · i thread di posta col cliente della giornata, Gmail `1a25f0b0e65c5ef6` (ACCOUNT), `1a25f80d948d1692` (ORDINI), `1a25f187a71a2ad1` (REFERENTI), `1a25f2b30c951fb1` (LOCALI) · la DM interna ROMI dello stesso giorno, Slack `D0B5QHS2T7H` 10:40–18:03 CET

**Partecipanti:** ROMI — Elena Spini, Aurel Mrruku. **Nessun partecipante Pienissimo.** ⚠ **Per questa sessione non esistono né appunti di Gemini né registrazione** — solo la trascrizione, a differenza del 9 dicembre.

> **⚠ Avvertenza sull'attribuzione.** I due interlocutori si sovrappongono quasi continuamente e singole frasi sono spezzate su tre turni; la trascrizione è utilizzabile, ma l'attribuzione qui sotto è ricostruita dal contenuto. Mexal compare come _"mexile"_, _"Maxale"_, _"maxal"_. **Rexhina Hysi compare come _"Regina"_** e **Anita Aga come _"Anna"_** — quest'ultimo è dedotto da una DM che Aurel Mrruku le ha inviato alle 17:51 CET con la stessa istruzione, **non detto in call**.

> **Contesto:** tenuta a fine della giornata in cui l'export completo del cliente è finalmente arrivato e sia il caricamento degli account sia quello degli ordini sono andati in produzione. È la prima sessione interna dal 2 dicembre a lasciare una trascrizione.

---

## Il titolo

🟢🔑 **I dati sono arrivati e sono entrati.** 48 nuove aziende, 10 aggiornate, **177 ordini** con righe, tranche e biglietti — nessun invio a Mexal, nessuna mail ai clienti → [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md). Quattro mail in ingresso dal cliente e cinque risposte per iscritto chiudono **diciannove giorni di silenzio**.

🔴 **Il secondo titolo è il prezzo pagato.** Per rendere possibile il caricamento, in produzione sono stati **spenti i flussi di creazione di Account, Lead e Contatti** e si è ordinato di **abbassare le duplication rule standard** — senza alcun responsabile del ripristino, a quattro giorni dal go-live → [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md).

🔴 **Il terzo è che nessuno in ROMI sapeva dire come si comportano i form pubblici.**

> _Elena Spini:_ **"L'abbiamo fatto, non lo sappiamo, non lo sapevamo neanche noi, ma lo scopriremo domani insieme e glielo facciamo vedere."**

Una demo al cliente proprio su questo è fissata per l'**11 dicembre alle 16:00 CET** → [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md).

---

## Decisioni

### Il disegno form → Lead → [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md), [OI-163](../../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)

Far entrare ogni Lead da form; un **trigger su Lead** verifica l'esistenza di un Account con quella Partita IVA e di un Contatto con quella email su di esso; se entrambi corrispondono, **converte in sola Opportunità**:

> _Aurel Mrruku:_ _"non ti fa una conversione a tre, quindi contatto, account, opportunity, ma **solo opportunity**"_ — _Elena Spini:_ _"Esatto."_ — _Aurel Mrruku:_ **"Ok, lo facciamo."**

Record type Opportunità **`Standard`**; **owner e agente presi dall'Account**. Senza match sulla Partita IVA resta un Lead. 🔑 Risponde a una domanda aperta dal **22 settembre**.

### Sviluppo e test direttamente in produzione, domani

> _Aurel Mrruku:_ _"Domani faccio un trigger, faccio de opportunity che hanno come agente quello dell'account, poi test, **chi se ne frega che stiano direttamente in produzione se non va**"_

### Abbassare le duplication rule standard → [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md), [OI-307](../../notes/items/OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md)

> _Aurel Mrruku:_ _"ho detto a Anna di **abbassare tutte le duplication rule**, quelli standard"_

🔴 Il rischio che OI-307 porta dal 30 ottobre — _"solo per l'import"_ senza alcun passo di riattivazione — è ora reale, e il nuovo disegno **dipende dal fatto che restino spente**.

### Disattivare la campagna dell'edizione di test → [OI-411](../../notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)

> _Elena Spini:_ _"disattivo la campagna di test per sicurezza … **Spero ci sia un controllo sulla disattivazione.**"_

### Record type marketing e campo in produzione stasera → [OI-395](../../notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md), [OI-401](../../notes/items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)

> _Aurel Mrruku:_ _"Comunque entro stasera porto anche quello in produzione."_ ⚠ Non confermato.

---

## Cosa ha stabilito la call

🟢 **Cosa ha detto Fabrizio Paganelli al telefono** — domanda lasciata aperta dallo sweep del 9 dicembre: _"Guarda, **non iniziare con gli ordini** perché sto facendo una bonifica"_. Per questo sono partiti gli account.

🟢🔑 **La condizione di invio dei biglietti.** L'invio parte solo mentre `Data invio biglietto` è **anteriore a `Inizio evento`**:

> _Aurel Mrruku:_ _"lui controlla che la data invio biglietto sia minore della start date"_ — _Elena Spini:_ _"Campagna Academy 2027 data invio biglietto 31/12/2027, **quindi siamo a posto**."_

🔴 **I sei codici Mexal duplicati sono un evento sui dati lato cliente.** Il codice è generato dal sistema, quindi una modifica non può crearne uno nuovo: _"è come se … hanno cancellato gli account che avevamo caricato e hanno aggiunti gli stessi account"_. Le anagrafiche Salesforce col vecchio codice portano fatture e scadenziario, quindi tenere il nuovo codice _"devo per forza poi fare una bonifica"_ → [OI-408](../../notes/items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md).

🔴 **Il file degli ordini è stato respinto con numeri alla mano**: **188 righe senza data tranche**, e sul resto _"ha preso l'importo e l'ha messa sulla data della tranche"_.

🔑 **L'impegno nel Blueprint esiste.** Dopo che Aurel Mrruku ha detto _"Ma trovamelo, Elena … **Non ce l'hai per scritto**"_, Elena Spini ha letto il §6.1.1:

> _"Se invece un cliente già esistente manifesta una nuova richiesta, questa **entra direttamente come opportunità senza passare da nuovo lead**"_ · _"i duplicati del cliente si prevengono con il matching su **email + partita IVA**"_ · §5.10 _"Per il lead il controllo è su email, telefono; la partita IVA si controlla alla conversione"_

🔴 **Il form `Diretta` di produzione non è mai stato realizzato** — _"Non c'è perché noi l'abbiamo fatto solo simulato"_ — e solo uno dei due record type Lead ha mai generato form; nessuno dei due sapeva quale → [OI-176](../../notes/items/OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md).

---

## Domande aperte e rischi

| Cosa | Dove |
| ---- | ---- |
| Chi riaccende i flussi di creazione e le duplication rule, e quando | [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md) |
| Il vero blocco all'ingresso del form è l'Apex di ROMI, non una duplication rule | [OI-412](../../notes/items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md) |
| La regola di match sul Contatto — email, oppure email **e** telefono come richiede il codice | [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md), [OI-100](../../notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md) |
| L'analisi degli ordini pagati prima della sincronizzazione Mexal delle 05:00 — sollevata, non decisa | [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md), [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) |
| Quattro edizioni 2027 con date mancanti o impossibili | [OI-411](../../notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md) |
| Quale codice Mexal è valido per i sei clienti duplicati | [OI-408](../../notes/items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md) |
| Il file dei referenti, e il caricamento dei locali | [OI-416](../../notes/items/OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md) |
| Quattro ordini del 2024 i cui clienti non sono in Salesforce | [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md) |

---

## Note

🟡 **Entrambi i partecipanti hanno dichiarato a verbale che il progetto è diventato sgradevole da seguire** — _"iniziato a odiare sto progetto"_ (Aurel Mrruku), _"guarda da mo che lo odio"_ (Elena Spini) — e sono stati entrambi apertamente critici sulla preparazione del team marketing del cliente. Registrato perché incide su [OI-348](../../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md) e [OI-349](../../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md), a quattro giorni dal go-live e a cinque dall'assenza del referente tecnico.

⚠ **Due file HTML `lead-web-to-lead` sono stati condivisi nella DM ROMI alle 18:00:32 e 18:03:33 CET**, seconda e terza copia di un file che il record non ha mai identificato. Sono l'HTML dei form Web-to-Lead, uno per record type Lead.
