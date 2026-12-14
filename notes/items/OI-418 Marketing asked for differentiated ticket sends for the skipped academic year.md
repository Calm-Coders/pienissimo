---
id: OI-418
type: open-item
status: open
owner: Rebecca Marmo
with: Daniela Morgese, Elena Spini, Fabrizio Mastracci
org: Pienissimo
raised: 2026-12-11
updated: 2026-12-14
depends_on: [OI-400, OI-405, OI-382]
blocks: []
severity: high
uncertain: the requirement reaches this record through Rebecca Marmo in writing and through Fabrizio Paganelli on the call, both of whom attribute the wish to Daniela Morgese. Daniela Morgese has not stated it herself in any source read in this sweep. Whether ROMI treats it as in scope or as a change request is explicitly undecided
source: Gmail 1a265f577f13bfe9 2026-12-11 16:35:03Z, forwarding Rebecca Marmo 2026-12-11 16:49 CET
also_source: Gmail 1a265fc8150fa063 2026-12-11 16:42:56Z (the meeting ODG); meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:56-00:59; Slack C0B5T3RB4FM 2026-12-11 18:15:00 CET; meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md 00:13-00:36
---

# OI-418 - Marketing asked for differentiated ticket sends for the skipped academic year

**Ninety minutes after ROMI declared the migration closed, the client's marketing
team asked in writing for a second, parallel dispatch funnel with its own email and
WhatsApp copy, and for a new asset tag to drive it. It is the first new requirement
to arrive after go-live was announced.**

## The request, as written

Rebecca Marmo to Elena Spini, `amministrazione` and Fabrizio Paganelli, **11
December 16:49 CET**, forwarded to Aurel Mrruku at 16:35:03Z under
`PIENISSIMO - Richiesta appuntamento per invii e gestione biglietti`. It opens
_"come anticipato all'inizio della riunione"_ — so it was raised verbally on
[the form session](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md)
first. Two points:

### 1. A parallel funnel for the previous academic year

> _"Per i biglietti acquistati nell'anno accademico precedente, che quindi non
> saranno inclusi nella campagna 2027, vorremmo prevedere **un flusso dedicato, con
> messaggi e-mail e WhatsApp differenti** rispetto a quelli della campagna 2027,
> specificando che si tratta dell'**ultima possibilita per partecipare**."_
>
> _"Per gestire questa casistica, utilizzeremmo quindi **un funnel parallelo**.
> Questo comporterebbe pero la necessita di assegnare, al termine dell'evento, **un
> apposito tag (ad esempio, EDIZIONE SALTATA)** agli asset che non risultano nello
> stato PARTECIPATO."_
>
> _"In questo modo, potrei recuperare successivamente tali asset tramite un segmento
> dedicato … Qualora anche in quell'occasione non partecipassero, lo stato verrebbe
> aggiornato a **NON PARTECIPATO**."_

### 2. Editing Campagna and Stato together on the asset

> _"Cosa succede se, accedendo all'asset tramite l'icona della matita, modifico
> contemporaneamente sia il campo **Campagna** sia il campo **Stato**?"_
>
> _"Se questa operazione non comporta effetti collaterali … potremmo gestire i
> biglietti delle edizioni precedenti in questo modo: assegnando un tag per
> identificarli, **senza dover necessariamente creare un preventivo a zero**."_

🔑 **Point 2 is an attempt to route around
[OI-405](OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)** —
the seven-step manual procedure the client was given on 9 December because DocuSign
gates the order and a zero invoice is impossible. ⚠ **They have already tried it in
production** →
[OI-424](OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md).

## Where it comes from

Fabrizio Paganelli, on the call at 00:57, naming the origin:

> _"il tema e che e venuto fuori che sostanzialmente **la Daniela vuole mandare via
> le mail e i WhatsApp per la nomina dei biglietti in modo differenziato** tra quelli
> che hanno acquistato l'Academy quest'anno per venire alla prossima e quelli che
> avevano acquistato l'Academy magari un anno e mezzo fa e che non sono venuti
> all'Academy dell'anno scorso"_

and disclaiming competence on it: _"sulla parte dei biglietti io non sono competente
a rispondere … e bene che parliate con la Rebecca che e molto piu titolata di me"_.
He asked ROMI to say whether their own reasoning is _"delle fesserie oppure se e una
strada percorribile"_.

## 🔴 Why this is not a small ask

1. 🔴 **It adds asset states and a tag the state machine does not have.**
   `EDIZIONE SALTATA`, `PARTECIPATO` and `NON PARTECIPATO` are the client's words.
   [The ticket lifecycle](../flows/The%20ticket%20lifecycle.md) has `Ordinato`,
   `Disponibile`, `Inviato`, `Utilizzato`, `Non utilizzato` and `Rinunciato`. ⚠ The
   mapping between the two vocabularies has never been written down.
2. 🔴 **It collides with what was done to the data hours earlier.** All 18,582
   past-edition tickets were closed to `Utilizzato` on 11/12
   ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)),
   including the ~50 Academy 2026 tickets of
   [OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md).
   **A tag that is meant to be applied "al termine dell'evento" to assets not in
   `PARTECIPATO` has, for every historic edition, nothing left to distinguish.**
3. 🔴 **The WhatsApp leg does not exist yet.** The template was sent to Meta on 10
   December and is unapproved →
   [OI-426](OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md).
4. ⚠ **Whether it is in scope is openly undecided.** The weekly status of 11/12
   lists it first under _Richieste che continuano ad arrivare_ and sets the goal of
   the 14/12 call as _"capire se la richiesta di invii differenziati e un extra"_.

## The meeting

Booked as `[ROMI-PIENISSIMO] - Invii e gestione biglietti`, with the request text as
the ODG verbatim. Invited **16:27:41Z for Tuesday 15 December 10:00-11:00 CET**, then
**moved at 16:42:56Z to Monday 14 December 11:00-12:00 CET** with the note
_"Scusate devo anticipare il meeting a lunedi"_. 🔑 **That is go-live day, and the
only day next week Aurel Mrruku is available** →
[OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md).
Guests: Elena Spini (organiser), `amministrazione`, Fabrizio Mastracci, Rebecca
Marmo, Aurel Mrruku and Fabrizio Paganelli (both optional).

---

## 🟢 14 December: withdrawn by the requester

**The meeting happened, and the request did not survive it.** Elena Spini argued the
timing rather than the merit — _"c'e veramente cosi tanta urgenza a neanche un mese da
questo invio? … per questa volta gli date il biglietto … la comunicazione la sistemiamo
la prossima volta"_ (**00:34**) — and offered to explain it to Daniela Morgese herself.

Rebecca Marmo accepted, **00:36**:

> _"devo dire che **Elena hai ragione** … lasciamo per l'Academy **facciamo un invio
> unico. Amen.** E poi dopo sistemeremo la cosa … sistemo la cosa per i prossimi
> eventi."_

🟢 **So: a single send for the ~50 Academy tickets now; the parallel funnel deferred to
"the next events".** ⚠ **It was still not ruled Fase 1 or change request in contract
terms** — it was deferred by agreement, which is a different thing, and Rebecca Marmo
attached a deadline to the revisit on the spot: _"io ho gia **febbraio** un altro invio
da programmare per i primi di febbraio"_ (**00:44**).

### What ROMI conceded in exchange

- 🔑 **A skipped-edition boolean on the ticket** →
  [OI-429](OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md).
  Unnamed, untriggered, undated.
- 🔑 **Start and end event dates in the ticket mail** →
  [OI-430](OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md).

### 🔴 What the meeting did not resolve

1. 🔴 **Point 2 was argued down, not answered.** Elena Spini's reply to editing
   `Campagna` and `Stato` together was _"se tu mi modifichi un record esistente **perdi
   lo storico**"_ (**00:07**) — a reason not to, not a statement of what the triggers do.
2. 🔴 **Fabrizio Mastracci's objection stands unanswered.** He argued twice that an
   automated second send requires the asset and campaign to be re-pointed to a new year,
   and asked whether marketing wanted a hand-campaigned list or real automation —
   _"**mi cambia tutto**"_ (**00:18**). Nobody chose.
3. 🔴 **No state mapping was made.** `EDIZIONE SALTATA`, `PARTECIPATO` and `NON
   PARTECIPATO` still have no correspondence to
   [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md).

## What is owed

- **A ruling in contract terms: Fase 1 or change request.** 🔴 **Still nobody has given
  one** — the 14/12 meeting deferred the work without classifying it, and the Fase 2
  perimeter is being revised this week.
- **An answer to the February date** Rebecca Marmo set for the revisit.
- **An answer to point 2** — what editing `Campagna` and `Stato` together on an
  asset actually does, which is a question about triggers and is answerable from the
  repository.
- **The mapping** between the client's state words and the asset state machine.
- **The ~50 Academy list**, still owed, now for a sixth run
  ([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)).
