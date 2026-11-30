---
id: meeting-2026-11-30-next-step
type: meeting
status: resolved
owner: Elena Spini
with: Angelo Pastorelli, Aurel Mrruku, Andrea Galotto, Daniela Morgese, Fabrizio Paganelli, Rebecca Marmo, Sabatino Rinaldi, Elisa Migliano
org: both
raised: 2026-11-30
updated: 2026-11-30
depends_on: [OI-380, OI-385, OI-386, OI-387]
blocks: []
source: meetings/2026-11-30-next-step-transcript.it.md
also_source: Gmail thread 1a22d694d9acad23 - "[ROMI-PIENISSIMO] - Recap call 30/11 - scenari Scadenziario e Note di credito", Elena Spini to the client 2026-11-30 17:03:12Z; Drive transcript 1dHcOp4V2WUu32gqV3Xvm11npJkn28sIY_zJxz7dncXw
---

# 2026-11-30 - Next step - scadenziario e note di credito

**The call the whole record has been waiting for since 20 November happened, ran
1h29m, and settled both scenarios. The client validated a perimeter, ruled two
designs out of scope, and — the headline — stated that neither scenario blocks
using the platform: _"per questi due casi non e bloccante"_. ROMI put the outcome
to the client in writing the same evening. 🔴 No new start date was fixed.**

## Attendees

Transcript participant list: Andrea Galotto, Angelo Pastorelli, Aurel mrruku,
Elena Spini, Elisa Migliano, Fabrizio Mastracci, Rebecca Marmo, Sabatino Rinaldi.

- **ROMI** — [Angelo Pastorelli](../people/Angelo%20Pastorelli%20-%20ROMI%20legal%20representative.md)
  (chaired the opening, left at ~01:20), [Elena Spini](../people/Elena%20Spini%20-%20project%20manager%20ROMI.md)
  (ran the agenda), [Aurel Mrruku](../people/Aurel%20Mrruku%20-%20technical%20lead%20ROMI.md)
  (attended **on a day he was on leave** — _"era in ferie oggi perche e festa in
  Albania, ma e qui con noi"_), **Andrea Galotto**,
  [Fabrizio Mastracci](../people/Fabrizio%20Mastracci%20-%20marketing%20automation%20ROMI.md)
  (released at the start — _"se parliamo del discorso scadenziario eccetera non ha
  senso"_ — so he contributed nothing)
- **Pienissimo** — [Daniela Morgese](../people/Daniela%20Morgese%20-%20Pienissimo%20direction.md)
  (joined ~00:15, left ~01:18 for a sales meeting),
  [Fabrizio Paganelli](../people/Fabrizio%20Paganelli%20-%20Pienissimo%20product%20and%20registry.md),
  [Elisa Migliano](../people/Elisa%20Migliano%20-%20Pienissimo%20administration.md),
  [Rebecca Marmo](../people/Rebecca%20Marmo%20-%20Pienissimo%20marketing.md),
  [Sabatino Rinaldi](../people/Sabatino%20Rinaldi%20-%20Pienissimo%20project%20lead.md)

## ⚠ The speaker labels are wrong, and systematically so

The project's standing transcript caveat applies harder than usual here, and the
reason is stated **in** the transcript:

> _Elisa Migliano:_ **"Si, si, ma e di fianco a me, Fabri, non semplicemente
> user."**

- The label **`Elisa Migliano`** carries, for most of the call, **Fabrizio
  Paganelli** — he had no account of his own and spoke through her connection. He
  is addressed as _"Fabri"_ and _"Fabrizio"_ throughout, and Elena Spini thanks
  _"Fabrizio"_ immediately after an `Elisa Migliano` line. ⚠ Some lines under that
  label are genuinely Elisa Migliano's; **individual attribution is uncertain** and
  is reconstructed from content below.
- The label **`Sabatino Rinaldi`** carries **Daniela Morgese** from ~00:15, when
  she reached the office and joined — she is addressed as _"Daniela"_ and
  _"Daniele"_ repeatedly, says _"parlo con i miei"_ and _"sennò sarei più carina"_,
  and Andrea Galotto thanks _"Daniela, gentilissima come sempre"_ as she leaves.
  Before her arrival, and again after her departure, the same label is Sabatino
  Rinaldi himself. ⚠ The two evidently shared a room and a connection.

Everything below reconstructs attribution from content. Where it cannot be
settled, it says so.

## Purpose, as stated

Angelo Pastorelli, opening: _"l'obiettivo di oggi e prendere il perimetro ed
evitare che poi nascano delle richieste dopo di cose che non erano inserite nel
perimetro"_ and _"validare un po' il perimetro del discorso scadenziario e del
discorso note di credito... essere sicuri che tutte le cose che abbiamo ragionato
di fare sono corrette, non ce ne sono altre, non e sfuggito nulla"_.

🔑 This is the perimeter-closure exercise [OI-385](../items/OI-385%20A%20scope%20perimeter%20call%20and%20a%20new%20migration%20are%20planned%20for%2030%20November.md)
records — and it was run **only** over the two scenarios, not over the whole
residual list.

## Decisions — scadenziario

See [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md).

1. 🔑 **The reverse flow is in scope and is scoped to the rate.** Elena Spini:
   _"lo scadenziario ragiona solo sulle rate, tutte le logiche solo sulle rate"_ —
   confirmed _"Corretto"_ by Daniela Morgese. When a payment state goes from
   `E`/`P` back to any earlier value, blank included, the asset returns from
   **Disponibile** to **Ordinato**.
2. 🔑 **The two triggering realities, from the client's own mouth** (Fabrizio
   Paganelli): a mis-registered collection noticed a day or two later; and the
   monthly **RID/RiBa run on the 20th**, which sets instalments to `E`, followed by
   a bounce at month end that removes `E`/`P`, or a return to blank where the
   payment was due by transfer.
3. 🔑 **The opportunity does NOT roll back.** It stays **Chiusa Vinta**, closing
   on the **first** paid instalment, which is the change the client asked for a
   fortnight ago and ROMI made during the deploy. Daniela Morgese argued it at
   length: _"l'opportunity e un ciclo commerciale, non e un ciclo d'azione
   economico"_, _"nel momento in cui tu hai ad ordine un documento contabile,
   quello e un ciclo economico"_, _"non e che mi torni indietro come se ti si
   riduce il livello di responsabilita"_. → [the decision note](../decisions/Decision%20-%20the%20opportunity%20does%20not%20roll%20back%20when%20a%20payment%20reverses.md).
4. 🔑 **What replaces the rollback:** a **task plus a notification** to the
   commercial who handled the opportunity, every time an invoice that was paid
   changes state, plus a **flag visible in the order header**. Elena Spini:
   _"quindi non ordine in sospeso, ma task e notifica"_. Aurel Mrruku will reuse
   the existing Mexal-desynchronisation status on the order header rather than add
   a field. Andrea Galotto: _"il task si riferirebbe al commerciale, alla gente che
   ha gestito l'opportunita"_.
   - ⚠ Elena Spini's first proposal — a new **order state** `in sospeso` — was
     **dropped** after Aurel Mrruku's objection that an order whose second invoice
     is paid is `fatturato`, not suspended.
5. 🔴 **Tickets already sent are explicitly out of scope, at the client's
   insistence.** The case Aurel Mrruku and Elena Spini raised — asset reverted
   after the QR code went out — was ruled a non-event by Daniela Morgese: _"non e
   che una casistica succede raramente, **non succede proprio**"_, because
   under-date payments are transfers or cards and RiBa blocks carry 10-15 days of
   margin, so reconciliation always catches it first. Angelo Pastorelli backed her:
   _"sono cose che capitano tre volte all'anno"_. Fabrizio Paganelli: _"fare le
   regole sulle eccezioni fai fatica"_.
6. 🔴 **Check-in does not verify asset state, and will not.** Aurel Mrruku: _"per
   il momento il flusso e monodirezionale... il QR code ha l'ID dell'asset e l'ID
   dell'asset esiste, pero non si fa un check sullo stato dell'asset"_. To change
   it the check-in app would have to call Salesforce. **Out of perimeter today.**
7. ⚠ **`fatturato` versus `incassato` was asked and not answered.** Aurel Mrruku
   raised the distinction twice; the internal call afterwards records _"non mi
   hanno dato risposta riguardo a fatturato e incassato"_.

## Decisions — note di credito

See [OI-389](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md).

1. 🔑 **Issuance stays manual, on both systems, and is not integrated.** Fabrizio
   Paganelli: _"la nota di credito la faccio a mano solo su Mexal"_, and he recalls
   the July/August agreement as manual on Salesforce too. Elena Spini's closing
   recap: _"la creazione di nota di credito sara manuale sia su Sales Force che su
   Mexal"_.
2. 🔑 **The requirement, in Daniela Morgese's words, is the ticket warehouse:**
   _"Noi abbiamo bisogno di fare in modo che quando c'e una nota credito questa
   cosa crea un aggiornamento nel sistema magazzino biglietti... in maniera tale
   che non ci ritroviamo che poi diventa un'attivita manuale che ogni 3x2 e sicuro
   che poi ci perdiamo i pezzi"_. Angelo Pastorelli reduced the whole scenario to
   it: _"basta che gli aggiorni il magazzino, basta"_.
3. 🔑 **The credit note hangs off the order LINES, not the order** — because
   partial reversals exist. Elena Spini: _"relazionata alle righe dell'ordine, non
   a un ordine intero, perche dobbiamo gestire anche i casi di storno parziale"_.
   The lines reversed cancel the tickets already issued against them.
4. 🔑 **The order goes Annullato only on a total reversal.** Daniela Morgese:
   _"l'unica casistica in cui l'ordine e annullato, quello in cui tutto il
   pacchettone lo annulli"_. On a partial reversal the order state does not change
   — _"gli altri casi invece devono rimanere, anche perche tu hai dei biglietti che
   magari e anche evaso"_ — but the reversed lines still realign the warehouse.
   ⚠ **Narrower than it looks:** Daniela Morgese also said the **only** case where
   she would accept an *automatic* cancellation is the upgrade case, because a
   Performance Plus order still being delivered must not be cancelled; Fabrizio
   Paganelli asked to keep manual flexibility — _"lasciare la possibilita di
   lavorare manualmente sugli ordini ci da piu flessibilita"_. **Whether the
   Annullato transition is automatic or manual is therefore not settled**, and the
   recap mail states only the total/partial rule.
5. 🔑 **The new sale comes FIRST, the credit note after — the client rejected
   ROMI's preferred flow.** Aurel Mrruku wanted the opportunity generated from the
   credit-note record. Daniela Morgese refused, for a commercial reason: the credit
   note is often **postuma**, and handing the customer a credit note before closing
   the upgrade weakens the sale — _"prima mi fai l'upgrade, mi chiudi il preventivo,
   io poi te metto nota di credito"_, _"piu diamo opportunita ai clienti di tornare
   indietro piu io devo far fatica per andare avanti"_. Angelo Pastorelli closed
   it: _"devono poter creare una nuova opportunita, non partire direttamente dalla
   nota di credito"_.
6. ⚠ **The tracking field has three different descriptions and no agreed name.**
   Daniela Morgese asked for a **categoria/sottocategoria `upgrade`** at
   opportunity creation plus a reference to the originating order, for statistics
   she does not have today: _"se gli dai una sottocategoria upgrade abbiamo una
   casistica che possiamo far statistica"_. Angelo Pastorelli simplified it to one
   selectable field, _"opportunita da nota di credito"_, manually set. The recap
   mail says a flag _"Upgrade/da nota di credito (nome da definire)"_. The internal
   call an hour later settled on a flag **without** the word upgrade. 🔴 **Needs one
   decision.**
7. 🔑 **The link must live on the order, not only the opportunity** — Aurel
   Mrruku: _"non tutti gli ordini hanno opportunita"_. The new order stays linked to
   the old one; the Order parent-child hierarchy already exists.
8. 🔴 **An integration trap, stated by the client:** credit notes sit in the
   invoice archive and in the scadenziario, and _"la nota di credito avra sempre un
   flag pagato"_. So Salesforce will keep receiving paid-invoice updates on
   credit-noted lines. Aurel Mrruku: _"se io faccio la nota di credito su quella
   riga, devo bypassare tutto questo ciclo"_, concluding **no ticket may ever be
   Disponibile on a credit-noted order line**.
9. 🔑 **Volume:** _"abbiamo fatto 30 note di credito quest'anno"_ (Fabrizio
   Paganelli) — the scenario is rare, which is the stated reason both sides accepted
   a manual, low-automation design.
10. 🔑 **Downgrade is out.** Daniela Morgese handles it commercially and does not
    want it in the system.

## Decisions — migration and past events

See [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).

1. 🔑 **The new migration is a repeat of the ORDER migration** — tickets for
   already-held events are created automatically as a side effect, as before.
   Aurel Mrruku insisted on the wording in the internal call: _"non mettere la
   parola migrazione dei biglietti, **creazione dei biglietti**"_.
2. 🔴 **Participants and check-ins cannot be migrated** — the systems use different
   identifiers, and the contact data is unreliable. Stated to the client in the
   recap mail. ⚠ **Fabrizio Paganelli had assumed the opposite** — _"io l'avevo dato
   per assodato, se fosse possibile farlo direttamente con la migrazione"_ — so this
   is a correction delivered in writing the same day. → [OI-361](../items/OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md)
3. 🔑 **The client will supply the migration windows.** Daniela Morgese: _"vi do
   degli slot che sono momenti in cui non dovrebbero succedere casistiche di questo
   tipo"_, and the recap mail asks for them formally. Her calendar: breathing room
   until **15 December** (a _diretta_ that day, with a promo likely from Giuliano
   Lanzetti), then no events until the **Academy in January**.
4. 🔑 **ROMI is authorised to create a test edition and a test bundle in
   production.** Elena Spini needed real products to run the marketing flow test;
   Fabrizio Paganelli: _"Createla voi. Un'edizione test, un bundle test"_. Aurel
   Mrruku's advice: _"vi conviene creare un'edizione fasula che cade in questi
   giorni"_. ⚠ Elena Spini noted the test products she had asked for by mail were
   never created; Fabrizio Paganelli maintains everything was loaded for the
   previous go-live, _"forse mancava creare un bundle"_.
5. ⚠ **Event dates must be backdated again** for past events, to stop the flows
   firing during the load — Aurel Mrruku, internal call. → [OI-353](../items/OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)
6. ⚠ **The data to migrate has moved since 16 November** — Fabrizio Paganelli:
   _"dal 16 che dovevamo andare in live fino a oggi preventivi... aumentato,
   cambiato un po' tutto"_.

## 🔑 The two scenarios do not block adoption

Angelo Pastorelli asked directly, and Daniela Morgese answered:

> _Angelo Pastorelli:_ _"noi possiamo pure permettervi iniziare a utilizzare lo
> strumento e anche se lo sviluppo finisce di due settimane dopo, per questi due
> casi non e bloccante, giusto?"_
>
> _Daniela Morgese:_ **"assolutamente si, Angelo, cioe io andrei avanti anche
> perche noi cominciamo, dobbiamo riprendere la migrazione, dobbiamo cominciare a
> usare lo strumento"**

The recap mail repeats it to the client in writing: _"i due scenari non bloccano
l'utilizzo della piattaforma nel frattempo"_.

🔑 **This is the first client statement in the record that adoption can start, and
it reframes [OI-380](../items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md)
and [OI-386](../items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)
entirely**: the two items are residual work, not a gate. The sequence Elena Spini
reported afterwards is _"andare live post migrazione e poi come primo rilascio ci
sara il tema scadenziario e note di credito >> poi fase 2"_.

## 🔴 What was not settled

- **A new start date.** Angelo Pastorelli: _"definiamo una nuova data adesso di
  start delle attivita... definiamolo insieme, Elena"_ — and the call ended without
  one. → [OI-387](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)
- 🔴 **How the January Academy's tickets go out** — Salesforce or Zoho. Fabrizio
  Paganelli raised it; Rebecca Marmo noted that sending from Zoho means checking in
  on Zoho. Elena Spini parked it: _"facciamo noi una pensata prima su nuovo go live,
  nuova data e tutto"_. → [OI-391](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)
- **Development timings.** Angelo Pastorelli deferred them to the internal call
  that followed. → [the internal note](2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md)
- **Whether the Annullato transition is automatic** (point 4 above).
- **The tracking field's name and shape** (point 6 above).

## Training and flow calendar — rescheduled again

→ [OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)

The 1 December flow-review call was **moved**. Fabrizio Paganelli objected to
leaving Rebecca Marmo alone on the ticket flow — _"lasciare solo Rebecca
abbandonata cosi su quei biglietti mi sembra un po' un'esagerazione"_ — and asked
for a slot with sales, marketing and administration present. Daniela Morgese:
_"L'unica data disponibile e giovedi, ne prima ne dopo"_.

**As agreed at the end of the call:**

| When | What | Who |
| --- | --- | --- |
| ~~Tue 1/12~~ | ~~flow review incl. reminder timings~~ | **moved to Thursday** |
| **Thu 3/12, morning** | **two calls back to back** — the ticket-flow review first, then the marketing training. Elena Spini proposed _"dalle 10 all'1"_ with a break; Daniela Morgese proposed 9:30. **Full immersion in the morning** because Elena Spini has Fabrizio Mastracci only until midday | Ticket flow: **Matteo Distaso** (confirmed available all day) + **Rebecca Marmo**. Marketing: the whole marketing office, _"si collegheranno da diversi account"_. Daniela Morgese will **not** attend |
| **Fri 4/12, 10:30** | the already-booked marketing call — newsletters, then forms and landing pages | marketing |

- Elena Spini stated the ordering constraint: _"vorrei evitare di fare la
  formazione prima di questo giro del flusso"_.
- ⚠ Her alternative — modulo 1 on Friday, modulo 2 the following week — was
  superseded by Daniela Morgese's Thursday arrangement, which both accepted
  (_"facciamo cosi"_). Elena Spini undertook to send the updated invitations
  (_"mando gli aggiornamenti"_); **no invitation for the new slots was found in this
  sweep**.
- ⚠ A **new ROMI-internal meeting** was booked the same morning: `PIENISSIMO -
  Interna Pre-Flusso MKT`, **Wed 2/12 12:00-13:00 CET**, Elena Spini to Aurel
  Mrruku and Fabrizio Mastracci (Gmail thread `1a22c33b0df0b94b`, 11:25:14Z).
- ⚠ **Cristian** was floated as possibly needed and not resolved. A line
  _"C'e Johnny di giovedi"_ is unexplained and probably garbled.

## Open questions and risks

- 🔴 The January Academy date is given **twice and differently**: Daniela Morgese
  says _"l'Academy 18, 19 e 20 gennaio"_; Fabrizio Paganelli says the 19th, and
  Elena Spini and Rebecca Marmo settle _"dal 19 al 21"_. **Unresolved.**
- 🔴 Tickets are normally sent **60 days before** an event; for a 19 January event
  that window has already passed — _"se li mandiamo adesso non siamo a 60 giorni
  prima, ma non e un problema"_.
- ⚠ Angelo Pastorelli listed what remains as _"manca solo la parte formativa, il
  marketing... e le dashboard"_. **Dashboards have been in production since
  25/11** ([OI-381](../items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)),
  so he most likely means training on them; **not stated**.
- ⚠ Daniela Morgese stated a scope boundary of her own: the ordinato-versus-evaso
  production view is **not** in Salesforce — _"non lo chiedero a SF perche SF questa
  parte non ce l'ha"_.
- ⚠ She also noted a practice not in the records: a customer who cannot attend is
  sometimes allowed to carry the ticket to the **next edition** rather than be
  refunded. **No requirement covers it.**
- 🔴 Aurel Mrruku's own warning on the credit-note build: _"di sicuro ci scappa
  qualche bug qua... sono 100 condizioni dietro"_.

## Action items

| # | What | Owner | Date |
| --- | --- | --- | --- |
| [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md) | Build the scadenziario reverse flow | Aurel Mrruku | by 10/01 per the internal call |
| [OI-389](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md) | Build the credit note object and warehouse realignment | Aurel Mrruku | by 10/01 per the internal call |
| [OI-391](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md) | Decide Salesforce or Zoho for the Academy tickets | Elena Spini | 🔴 **no date** |
| [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md) | Obtain the migration windows; create the test edition and bundle | Elena Spini / Pienissimo | 🔴 **no date** |
| [OI-387](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md) | Fix the new start date | Angelo Pastorelli / Elena Spini | 🔴 **not fixed in the call** |
| [OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md) | Send the updated invitations for 3/12 and 4/12 | Elena Spini | 🔴 **not seen in this sweep** |
