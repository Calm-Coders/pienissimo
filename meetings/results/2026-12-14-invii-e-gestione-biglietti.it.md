# [ROMI-PIENISSIMO] - Invii e gestione biglietti — 2026-12-14

**Fonti:** [meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md](../2026-12-14-invii-e-gestione-biglietti-transcript.it.md) (trascrizione originale italiana, 00:46:05, ~31 KB, letta integralmente) · documento di trascrizione Google Meet, Drive `1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE`, proprietaria Elena Spini, condiviso il 2026-12-14 alle 10:53:14Z · catena degli inviti, Gmail `1a265ee8ca5efde4` (mar 15 dic) e `1a265fc8150fa063` (spostato a lun 14 dic) · la richiesta che ha fissato l'ordine del giorno, Gmail `1a265f577f13bfe9` · DM interno ROMI, Slack `D0B5QHS2T7H` 09:11–09:35 CET

**Partecipanti:** ROMI — Elena Spini, Fabrizio Mastracci. Pienissimo — Rebecca Marmo, Fabrizio Paganelli (entrato ~00:05). 🔴 **Aurel Mrruku ha rifiutato l'invito quella mattina e non era presente.** ⚠ **Elisa Migliano non era in ufficio.** ⚠ **Non esistono appunti Gemini ne registrazione** — solo la trascrizione, per la terza sessione consecutiva.

> **⚠ Avvertenza sull'attribuzione.** I turni si sovrappongono molto; in piu punti la trascrizione riporta la stessa frase due volte, una sotto Rebecca Marmo e una sotto Fabrizio Paganelli. L'attribuzione e ricostruita dal contenuto. La voce `Presentazione di Elena Spini` nella lista partecipanti e la sua condivisione schermo, non una persona.

> **Contesto:** tenuto alle 11:01 del **primo giorno lavorativo della piattaforma**, anticipato da martedi 15 dicembre su richiesta del cliente. Era stato convocato per ottenere un secondo funnel di invio biglietti per chi ha saltato un'edizione. Il go-live, i tutor e gli errori di produzione aperti non sono mai stati nominati.

---

## In sintesi

🟢 **Il cliente ha ritirato la propria richiesta.** Elena Spini ha contestato la tempistica, non il merito — a un mese dall'invio, contro un flusso marketing gia costruito — e Rebecca Marmo ha accettato: _"lasciamo per l'Academy **facciamo un invio unico. Amen.** E poi dopo sistemeremo la cosa."_ **E la decisione che il registro chiedeva dall'11 dicembre.**

🔑 **ROMI ha concesso due cose in cambio**: un flag booleano sul biglietto per l'edizione saltata, e data inizio/fine evento nella mail dei biglietti.

🔴 **E tre cose sono emerse che non erano all'ordine del giorno.** L'utenza marketing puo modificare stato, edizione **e** campagna dell'asset, perche e admin. I template WhatsApp dei biglietti sono **undici**, non uno, e nessuno dei presenti sapeva se Meta ne abbia approvato qualcuno. E il giro manuale con aggiramento di DocuSign per i ~50 biglietti Academy e stato riconfermato e programmato **per questa settimana**.

🟢 **Una riga risponde a una domanda aperta da quindici giorni**: il cliente ha iniziato a usare Salesforce.

---

## Decisioni

### 1. L'invio differenziato e rinviato → [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)

**Un invio unico** per i ~50 biglietti Academy adesso; il funnel parallelo rivisto "per i prossimi eventi".

> _Elena Spini (00:34):_ **"c'e veramente cosi tanta urgenza a neanche un mese da questo invio? … per questa volta gli date il biglietto, piu che darglielo in piu … la comunicazione la sistemiamo la prossima volta"**
>
> _Rebecca Marmo (00:36):_ **"devo dire che Elena hai ragione … facciamo un invio unico. Amen."**

⚠ **Rinviato di comune accordo, non classificato.** Nessuno ha detto Fase 1 o change request. Rebecca Marmo ha fissato da se la scadenza del rinvio: un ulteriore invio e gia previsto per **i primi di febbraio**.

### 2. Un flag edizione saltata sul biglietto → [OI-429](../../notes/items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md)

> _Elena Spini (00:22):_ **"lato nostro sara semplicemente vi aggiungiamo un flag true e poi voi fate tutte le regole che volete"**

Il biglietto viene **riemesso, mai modificato** — _"non dite biglietto vecchio perche **il biglietto e sempre nuovo**"_ — attraverso il giro ordinario preventivo → ordine → pagamento → biglietto, con il flag impostato. ⚠ Sono stati proposti quattro nomi e **nessuno scelto**; quando il flag va alzato e stato rinviato; chi salta due edizioni non ha rappresentazione.

### 3. Data inizio e fine evento nella mail → [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)

L'unico campo `data evento` restituisce il primo giorno, e i clienti rispondono chiedendo degli altri. Fabrizio Mastracci modifica il primo template; Rebecca Marmo lo riporta sulle altre dieci mail gia create.

### 4. Il giro omaggio resta, e parte questa settimana → [il rischio](../../notes/risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md)

> _Elena Spini (00:10):_ **"dato che sono 50, ve li dividete una decina di ordini a testa"** · **"il trucco … quello dei contatti per evitare di andare verso DocuSign"**

Si sostituisce un contatto interno come contatto principale del preventivo perche la busta arrivi al dipendente, si firma, poi si rimuove il contatto. Rebecca Marmo esegue _"oggi e domani"_. 🟢 Dichiaratamente un ripiego, con un flusso proprio offerto per la Fase 2.

### 5. Cosa chiude la Fase 1 → [OI-386](../../notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)

> _Elena Spini (00:38):_ **"il nostro obiettivo adesso e lavorare su scadenziario e nota di credito. Questi, detti da Daniela, sono i punti che mancavano per chiudere la fase uno."**

Indicati come **Fase 2** nello stesso passaggio: il tema infopoint / check-in, _"multiedizione, multiingresso"_, e il funnel di invio differenziato. Il perimetro di Fase 2 e in revisione interna lo stesso giorno e poi va portato a Daniela Morgese con Angelo Pastorelli.

---

## Azioni

| # | Azione | Responsabile | Scadenza | Stato |
| --- | --- | --- | --- | --- |
| [OI-429](../../notes/items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md) | Nominare, costruire e far scattare il flag edizione saltata | Elena Spini / ROMI | 🔴 nessuna indicata | aperto |
| [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md) | Aggiungere `data inizio evento` / `data fine evento` alla prima mail | Fabrizio Mastracci | questa settimana, implicita | in corso |
| [OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md) | Creare a mano i ~50 ordini Academy, dieci a testa | Rebecca Marmo, Pienissimo | **oggi e domani** | aperto |
| [OI-426](../../notes/items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md) | Verificare se gli 11 template WhatsApp sono approvati | Rebecca Marmo → Matteo Distaso | prima dell'invio | aperto |
| [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md) | Spiegare il rinvio a Daniela Morgese | Elena Spini | — | aperto |
| [OI-386](../../notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md) | Definire il perimetro di Fase 2 e tornare dal cliente | Elena Spini | "in settimana" | aperto |

---

## Domande aperte / Rischi

1. 🔴 **La seconda domanda dell'ODG non ha avuto risposta.** Cosa scatena la modifica contemporanea di `Campagna` e `Stato` sull'asset e stato liquidato come cattiva pratica — _"se tu mi modifichi un record esistente **perdi lo storico**"_ — che e una ragione, non una risposta.
2. 🔴 **L'obiezione di Fabrizio Mastracci resta in piedi.** Ha sostenuto due volte che un secondo invio automatico impone di ripuntare asset e campagna su un nuovo anno, e ha chiesto se al marketing serva una lista da campagnare a mano o una vera automazione: _"**mi cambia tutto**"_. Nessuno ha scelto.
3. 🔴 **L'utenza marketing puo modificare gli asset** → [OI-397](../../notes/items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md), [OI-424](../../notes/items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md). _"si puo fare sia con marketing che con amministrazione"_ — la concessione era condizionata a requisiti di profilazione mai arrivati, e il product owner del cliente si era opposto all'epoca.
4. 🔴 **Undici template WhatsApp, approvazione ignota** → [OI-426](../../notes/items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md). Nessuno dei due ROMI presenti sapeva rispondere; il responsabile, Matteo Distaso, non c'era.
5. ⚠ **Il disegno del prodotto omaggio e irrisolto.** Quattro proposte, tutte contestate; Elena Spini ha chiuso su **entrambe** — prodotto duplicato e campagna duplicata — _"per estrema sicurezza"_, con il prodotto visibile alla sola amministrazione, contro l'obiezione di Rebecca Marmo: _"se gli mettiamo davanti in grassetto non usare, **lo usano**"_. Nulla e stato messo per iscritto, assegnato o datato.
6. ⚠ **Nessuna mappatura degli stati.** `EDIZIONE SALTATA`, `PARTECIPATO`, `NON PARTECIPATO` non hanno ancora corrispondenza con [il ciclo di vita del biglietto](../../notes/flows/The%20ticket%20lifecycle.md).
7. 🔴 **La lista dei ~50 Academy e dovuta per la settima volta**, e il giro parte questa settimana su una popolazione che la produzione non sa piu distinguere.

---

## Note

🟢 **L'adozione, finalmente dichiarata** (00:44) → [OI-417](../../notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md):

> _Elena Spini:_ "E oggi quindi state usando Salesforce, tutto confermato?"
> _Rebecca Marmo:_ **"la domanda e pericolosa, non ti rispondo neanche si per scaramanzia, pero si, hanno iniziato a utilizzarlo."**
> _Elena Spini:_ **"Mi devo aspettare un'altra PEC?"**

🔴 **E il presidio e una persona sola** → [OI-428](../../notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md). Rebecca Marmo ha chiesto chi chiamare; Elena Spini ha indicato se stessa, perche Aurel Mrruku era indisponibile da quella mattina. 🔴 **Cinque ore dopo la call e arrivata la prima segnalazione del cliente** — un'utente che non riesce a creare un evento a calendario → [OI-427](../../notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md).

⚠ **Nota di costo:** Elena Spini ha osservato che il cliente paga a messaggio WhatsApp — _"considerate che comunque li pagate pure i WhatsApp"_ — prima affermazione sul costo di questo canale nel registro.
