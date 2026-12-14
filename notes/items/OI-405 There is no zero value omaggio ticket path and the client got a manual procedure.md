---
id: OI-405
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Rebecca Marmo, Fabrizio Paganelli, Daniela Morgese
org: both
raised: 2026-12-09
depends_on: [OI-400, OI-389]
blocks: [fase-1-closure]
severity: high
updated: 2026-12-14
uncertain: the seven-step procedure in the client mail is ROMI's design, written the same afternoon the shortcut was tested and failed; step 7 depends on the edition being configured correctly, which nobody verified. Whether Pienissimo accepts running it by hand for around fifty customers is unanswered - the mail went out at 18:20:15Z and has no reply. Whether the Fase 2 proposal is a commitment or an offer is not stated
source: Drive 1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc, 2026-12-09 meeting transcript 00:27:22-00:52:56
also_source: Slack D0B5QHS2T7H 2026-12-09 11:36:14-14:44:54 CET; Gmail thread 1a25c090ead784d1 2026-12-09 18:20:15Z
---

# OI-405 - There is no zero value omaggio ticket path and the client got a manual procedure

**A complimentary ticket has no route through this system. The shortcut everyone
assumed existed — draft the quote, mark it signed by hand, let the order appear —
was tried on 9 December and does not work, because DocuSign is the trigger. So the
answer sent to the client is a seven-step manual procedure, and the automation is
proposed as the first item of Fase 2.**

## The gap, stated plainly

Aurel Mrruku, 9 December, in the ROMI DM:

> _"ovvio che non si crea l'ordine"_ · _"l'ordine si crea quando docusign trigera"_
> · _"per il momento l'ordine viene generato quando docusign in modo asincrono
> triggera lo stato"_

Elena Spini had just tested it:

> _"ho provato a fare un nuovo test pulito … e obiettivamente non si crea sto cavolo
> di ordine"_

and had framed the client's ask exactly:

> _"La richiesta del cliente è quella di generare biglietti omaggio senza però fare
> tutti i passaggi. Loro sono disposti a partire da un'opportunità nuova, creare
> l'opportunità nuova, creare la quote, ma vorrebbero bypassare tutti i passaggi di
> DocuSign. Quindi la nostra idea sarebbe quella di creare un preventivo in bozza,
> portarlo in firmato manualmente e generare l'ordine. **Ma provando, questa cosa
> non si può fare.**"_

🔑 **Two independent walls, not one.** DocuSign gates the order, and **a zero-value
invoice cannot be issued at all** — Fabrizio Paganelli on the call, and Elena Spini:
the zero invoice _"non è contemplata nei sistemi contabili come Mexal"_. So even
past the signature there is nothing to pay, and the asset never reaches
`Disponibile` on its own.

## The procedure sent to the client

Elena Spini to Pienissimo, **9 December 18:20:15Z**, subject
_[ROMI-PIENISSIMO] - Biglietti pagati e non utilizzati: come gestirli_, to Fabrizio
Paganelli, the amministrazione mailbox and Rebecca Marmo, cc Daniela Morgese,
Sabatino Rinaldi and Aurel Mrruku. Her own words: _"la procedura da seguire è la
seguente (manuale)"_.

1. From the Account, create the opportunity, then the quote, standard flow.
2. Put a **prodotto omaggio** on the quote.
3. **DocuSign cannot be bypassed** — _"al momento non è possibile bypassarlo"_. The
   customer must be told they will receive a zero-cost quote. _"La firma del
   documento DocuSign è il trigger del flusso."_
4. On signature the order is generated.
5. Because quote and order are zero, **no invoice can be issued**; the order lines
   for the omaggio products must be set to **pagato** by hand.
6. The paid order line moves the ticket from `ordinato` to `disponibile`.
7. Ticket dispatch is then automatic _"a patto che l'edizione sia configurata
   correttamente (in particolare la data di invio biglietto)"_.

🔴 **Step 5 is the client's administrative team forcing a financial state by hand**,
on live records, for roughly fifty customers
([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)).
Aurel Mrruku's own caution on the call was explicit — the action _"lo farà un
amministratore di sistema, quindi qualcuno che se ne intende"_, and _"devi stare
attenta perché se sbagli per caso lo stato…"_. The mail gives the instruction to the
amministrazione mailbox without that caveat.

## 🟢 What ROMI got right, and 🔴 what it cost

🟢 The gap was **disclosed in writing the same day it was found**, with its cause
(_"il sistema è stato costruito facendo riferimento all'edizione corretta e un caso
del genere non era stato previsto"_) rather than being hidden behind a workaround.
🟢 A dedicated solution is named and placed: _"Il suggerimento è di inserirla come
primo passaggio della Fase 2, se per voi è rilevante."_

🔴 **But Fase 2 has no developer committed**
([OI-349](OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md)) and
its premise is contested, so "first item of Fase 2" is not a date.

## 🔑 The internal position: this is a new flow, and it needs a document first

Aurel Mrruku, same DM, before the mail went out — recorded because it is the first
time the scope objection is in writing on this project:

> _"elena è un flusso nuovo"_ · _"lo dobbiamo trattare come un flusso nuovo e si
> deve raggionare, documenare, implementare e fare formazione"_ · _"abbiamo detto
> che per chiudere fase uno ci mancavano 2 cose, adesso abbiamo aggiunto un nuovo
> profilo, una nuova RT su campagna e stiamo parlando di un flusso completamente
> nuovo"_ · _"**altrimenti questo progetto non finisce mai**"_ · _"per me non è un
> problema di fare i cambiamenti, però **prima voglio un documento dove verrà
> definito cosa si deve fare**"_

🟢 Elena Spini agreed the boundary in the same exchange: _"no fine se si tratta di
creare cose nuove no…. ci hanno già detto che le cose che servivano solo
scadenziario + note di credito, il resto sarà fase 2"_ — consistent with
[OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md).
⚠ **No such document exists.** Aurel Mrruku also asked twice whether to start
development — _"io devo iniziare con i sviluppi?"_, _"quelli che dobbiamo finire
entro gennaio?"_ — and the answer was the 30 November recap mail, which covers the
scadenziario and the credit note and **not** this.

## 🔴 What is owed

- **The specification Aurel Mrruku asked for**, before any build.
- **An answer from Pienissimo** on whether they will run the manual procedure.
- **Who executes it**, and against which list of customers.
- **A verification of step 7** — that the edition's ticket-send date is actually set
  for the 2027 Academy edition.
- **A requirement id**, for both the manual rule and the Fase 2 flow.
- ⚠ **Whether a `prodotto omaggio` exists in the catalogue at all**, and whether a
  zero-price line survives the bundle and Mexal paths. Nothing in the records says
  it does.

## 🔑 2026-12-14 - the procedure was reconfirmed, and a product design appeared

🔴 **The DocuSign bypass was restated in full and scheduled for execution this week** →
[the risk](../risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md),
[OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md).
Elena Spini called it _"**il trucchetto per ora**"_ and offered the proper flow for Fase
2: _"come prima cosa, se volete, **per la fase due**, ci concentriamo su quello, pero e
un flusso nuovo perche dobbiamo mettere mano a una cosa che **non si era mai pensata
finora**"_ (**00:10**).

🔑 **The second half of the call is the first real design discussion of the omaggio
path**, and it answers part of what this item asks. Positions, none closed:

| Proposal | Who | Objection raised |
| --- | --- | --- |
| Campaign `Academy 2027 omaggio` with product `Academy omaggio` | Elena Spini, 00:26 | 🔴 **`Academy omaggio` already exists and is already sold** - Fabrizio Paganelli, 00:28: _"quando fanno l'ordine possono mettere due omaggi, un omaggio, uno a pagamento"_ |
| A dedicated product, `Academy edizione passata omaggio` | Elena Spini, 00:29 | Same campaign still sends to everyone _"a meno che non mettiamo un filtro a monte"_ |
| A separate campaign, `Academy 27 Recall` | Rebecca Marmo, 00:32 | - |
| **Both**, product hidden from all but `amministrazione` | Elena Spini, 00:32 | 🔴 Rebecca Marmo: _"se gli mettiamo davanti in grassetto non usare, **lo usano**"_ |

🔑 **This closes one standing unknown of this item: a `prodotto omaggio` does exist in
the catalogue and is in active commercial use** - Fabrizio Paganelli, **00:28**: _"si usa
il codice prodotto omaggio. Certo, c'e"_. ⚠ **Its code and price are catalogue values and
are not recorded here.** What is still missing is a product for the *past-edition* case,
which is what the discussion was trying to invent.

⚠ **Nothing from this discussion was written down, owned or dated.** It happened in a
meeting called for something else, with no developer present.
