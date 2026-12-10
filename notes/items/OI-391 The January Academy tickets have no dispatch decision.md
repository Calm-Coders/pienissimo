---
id: OI-391
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Rebecca Marmo, Aurel Mrruku, Angelo Pastorelli
org: both
raised: 2026-11-30
updated: 2026-12-10
depends_on: [OI-387, OI-392]
blocks: [go-live]
severity: high
uncertain: the Academy dates are given twice and differently in the same call - Daniela Morgese says 18, 19 and 20 January, Fabrizio Paganelli says the 19th, and Elena Spini and Rebecca Marmo settle on 19 to 21. Nothing states who decides, or by when
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: Slack C0B5T3RB4FM 2026-12-07 12:00 CET
---

# OI-391 - The January Academy tickets have no dispatch decision

**The client's next real event is the Academy in January, and nobody has decided
whether its tickets go out from Salesforce or from Zoho. The decision cannot be
deferred much further: tickets normally go out 60 days ahead, that window has
already closed, and sending from Zoho means checking in on Zoho — carrying the
whole problem into the new year.**

## What was said

Fabrizio Paganelli raised it in the closing minutes of the
[30/11 call](../meetings/2026-11-30%20Next%20step%20-%20scadenziario%20e%20note%20di%20credito.md):

> **"noi abbiamo anche un altro tema: il 19 di gennaio abbiamo l'Academy e i
> biglietti li inviamo di nuovo con Zoho o li inviamo con Salesforce, perche di
> solito noi li mandiamo 60 giorni prima. Ovviamente se li mandiamo adesso non
> siamo a 60 giorni prima, ma non e un problema."** · _"volevamo capire con Rebecca
> dove ci conviene inviarli"_

Rebecca Marmo named the consequence:

> **"se le inviamo con Zoho, dopo facciamo il checkin con Zoho."**

Elena Spini parked it, explicitly behind the start date:

> **"facciamo noi una pensata prima su nuovo go live, nuova data e tutto."**

and stated the preference without committing to it: _"Se riusciamo a mandare
direttamente i biglietti da Salesforce sarebbe fantastico, cosi almeno non abbiamo
piu il problema."_

## Why this is an item

1. 🔑 **It is the first operational consequence of there being no start date.** The
   choice is a function of the new go-live, which the 30 November call did not fix
   ([OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)).
2. 🔴 **It is self-reinforcing.** Dispatch from Zoho means check-in on Zoho, so one
   deferral keeps the client on the old system through its own next event — the
   exact pattern [OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)
   records, where the client has gone on working in Zoho rather than adopt the
   platform.
3. ⚠ **It is the same problem as Pienissimo Live**, which Fabrizio Paganelli said
   outright — _"per lo stesso problema dell'altra, quello che avevamo parlato per
   Live"_ — and Pienissimo Live is the event whose attendance data cannot be
   migrated ([OI-361](OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md)).
4. 🔑 **It bears on the release date.** Elena Spini used the Academy against Aurel
   Mrruku's 10 January estimate in the internal call: _"questa Academy, cioe glieli
   dobbiamo, quindi avremo lo stesso problema se non riusciamo prima"_, and again
   _"abbiamo comunque il problema di gestire questi cavolo di biglietti
   dell'Academy"_. **An event on 19-21 January and a release "entro il 10 di
   gennaio" leave about a week.**
5. 🔴 The Academy is also a migration constraint — Daniela Morgese flagged it as a
   window where _"sicuramente si potrebbe rimuovere l'ordine"_
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

## 🔴 What is owed

- **The decision: Salesforce or Zoho**, with an owner and a date. Neither exists.
- **The Academy's actual dates** — 18-20 or 19-21 January, stated both ways in the
  same call.
- **Whether the 60-day dispatch rule is being waived**, which Fabrizio Paganelli
  asserted is _"non e un problema"_ but nobody confirmed.
- **If Salesforce: what must be live by then**, set against the 10 January estimate
  and the unfixed start date.
- **If Zoho: who records the check-ins**, and whether that data can ever reach
  Salesforce — [OI-361](OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md)
  says identifiers differ between the systems, so probably not.

## 🟡 2026-12-07 - Salesforce, conditionally, and the condition is unexplained

Elena Spini's weekly status in `#tproj-pienissimo`, **7 December 12:00 CET**, one
line under _Biglietti_:

> _"**L'invio dei biglietti dell'Academy può partire da Salesforce se ci confermano
> quanto fatto finora.**"_

🟢 **The first time anyone has said Salesforce.** Since 30 November the answer has
been parked behind the start date; the start date now exists (**14 December**,
[OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
and ROMI's reading is that the Academy send can go from the new platform. **That
avoids the self-reinforcing outcome this item was raised for** — dispatch from Zoho
meaning check-in on Zoho.

🔴 **But it is conditional, and the condition is not defined.** _"se ci confermano
quanto fatto finora"_ names no artefact, no approver and no deadline. ⚠ Candidate
readings — the 3 December end-to-end run, the migration plan, the marketing
training, the ticket flow as built — are **all plausible and none is stated**. It is
also the same shape as the request already sitting unanswered: ROMI has had **no
inbound client mail for seventeen days**, so a confirmation is being waited on from
a party that is not replying.

🔴 **The arithmetic has not improved.** The Academy is **18-20 or 19-21 January**
(still stated both ways), the scadenziario and credit-note work is _"idealmente da
metà gennaio"_ ([OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)),
and ROMI's remaining estimate rose to **20 days** on the same day. The 60-day
dispatch window closed in November and nobody has confirmed it is waived.

🔴 **Still owed:** what _"quanto fatto finora"_ means and who confirms it, by when;
the Academy's actual dates; and the fallback if the confirmation does not arrive
before the tickets must go out.

## 🟡 2026-12-09 - "metà gennaio" from the client's side, and still no date

**The Academy's timing was restated on the 9 December client call and it got vaguer,
not sharper.** Elena Spini, describing the next event in order to explain the ticket
close-out:

> _"per il prossimo evento che è la Academy … **che sarà a metà gennaio**"_

🔴 **So the record now holds three mutually inconsistent versions of the same
event's dates** — 18-20 January (Daniela Morgese), 19-21 January (Elena Spini and
Rebecca Marmo), and _"metà gennaio"_ (this call) — and **nobody in the room asked**,
although the client's own project lead and administrative lead were both present and
the whole agenda was about tickets for that edition.

🔑 **The dispatch question moved, though, and it moved onto this item's critical
path.** The ~50 complimentary tickets decided on this same call
([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md))
are for the **Academy 2027** edition, and they are to be created by a seven-step
manual procedure ([OI-405](OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md))
whose last step works only _"a patto che l'edizione sia configurata correttamente (in
particolare **la data di invio biglietto**)"_. 🔴 **An edition whose dates are stated
three different ways cannot be known to have a correct ticket-send date.**

🟢 **One technical reassurance was given**: Elena Spini and Aurel Mrruku checked the
Academy 2027 product and edition mapping live on the call and _"confermando che i
test preliminari sono stati completati"_. ⚠ Not an org inspection by this sweep, and
not the send date.

🔴 **_"Quanto fatto finora"_ is unchanged, a third run** — no artefact, no approver,
no deadline, and the party that must confirm it has not written in nineteen days.

## 2026-12-10 - the send is gated by a date, not by a decision

The condition is now explicit: the ticket mail fires only while `data invio biglietto`
is earlier than `Inizio evento`, and **Academy 2027 carries 31/12/2027**, read from
production by Elena Spini. 🟢 So the January send **cannot happen by accident**.

🔴 **It equally cannot happen on purpose without someone choosing a date.** The
dispatch decision this item asks for is still absent; what exists is a field the
client is expected to edit, unattended, with the blast radius of
[OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)
behind it.

⚠ **The Academy's real dates are still unknown** — 18-20, 19-21 or _"metà gennaio"_ —
and three sibling 2027 editions now have no dates at all
([OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)).
⚠ `Data invio biglietto` is still missing from the campaign page in production
([OI-319](OI-319%20Data%20invio%20biglietto%20is%20missing%20from%20the%20campaign%20page%20in%20production.md)),
so the field the whole safety argument rests on is not on screen for whoever edits it.
