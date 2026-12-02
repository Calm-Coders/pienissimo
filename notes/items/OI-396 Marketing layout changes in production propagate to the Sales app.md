---
id: OI-396
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku
org: ROMI
raised: 2026-12-02
updated: 2026-12-02
depends_on: []
blocks: []
severity: medium
uncertain: the propagation is attested only by Aurel Mrruku's statement of it on the call and Fabrizio Mastracci's acceptance - the shared page layout, the two apps and the record type it is assigned to were not named, and no org inspection was performed in this sweep. Which app "l'altra app" is, is inferred from context (the Sales app, the other of the two Pienissimo apps discussed) and not stated. It is also not established that these changes are the ones raised on 13 November
source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md
---

# OI-396 - Marketing layout changes in production propagate to the Sales app

**The marketing consultant edits page layouts directly in Pienissimo Production,
and those edits change what the Sales users see, because the layout is shared.
The technical lead raised it on the 2 December call as a recurring annoyance, not
as an incident — which is the part worth recording.**

## What was said

[The 2 December internal pre-flow call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md),
Aurel Mrruku to Fabrizio Mastracci, mid-sentence and unprompted:

> **"Fabrizio, un'altra cosa: ogni volta che mi cambi il layout in produzione, sai
> che mi cambi il layout anche su l'altra app. Quindi o mi devi dire quali sono i
> tuoi cambiamenti e mi devo adattare io, oppure devi prendere quello che c'era, o
> non cambiarmi, o farti un tuo layout, tipo layout marketing."**

Fabrizio Mastracci accepted (_"Ok. Ok."_) and explained what he needed the layout
for: the **weight-interval fields** and a **campi dinamici** section whose values
populate the newsletter — _"i campi che poi compaiono sulla newsletter"_. He had
not found them on the layout he was shown, which is why he had built his own view.

🔑 **The option Aurel Mrruku prefers is a dedicated marketing layout.** Nothing
records a decision to create one.

## 🔴 Two defects on the layout he built

Found on the call, while Elena Spini was creating the test campaign:

1. **`data evento` and `data invio biglietto` are not mandatory**, and Aurel Mrruku
   says they must be:
   > _"vedi data invio biglietto, devono essere obbligatorio per forza"_ ·
   > _"Questi devono essere obbligatori per forza"_
   >
   > _Fabrizio Mastracci:_ _"quei campi li non li ho messi obbligatori perché
   > magari tipo il parcheggio non ce l'hanno"_ — ⚠ Aurel Mrruku rejected the
   > parallel: _"Non è obbligatorio il parcheggio"_, the event dates are.

   🔑 **`data invio biglietto` is the field the whole dispatch hangs off** —
   _"questa è la data dove parte tutto"_. A layout that lets it be saved empty is
   a silent failure mode for the marketing flow.

2. **The layout does not carry all the fields** — _"molto probabilmente Fabrizio
   non ha pulito tutti i campi"_, and a product field appears where it is not
   needed. Elena Spini was told to use Aurel Mrruku's layout for the test instead:
   _"fallo usare quello mio per il momento, poi lo attivo prima di tutto"_.

## ⚠ What this does and does not establish about 13 November

The record has carried an unanswered question since **13 November**: who created
fields and changed a layout in Pienissimo Production without telling anyone.

- 🟢 **It establishes that unannounced production layout edits are current
  practice**, by whom, and that they have a blast radius beyond the editing app.
- 🔴 **It does not establish that these are the 13 November changes.** No date was
  given on the call, Aurel Mrruku described a repeating pattern (_"ogni volta"_)
  rather than one event, and the 13 November question also covered **field
  creation**, which was not discussed. **The 13 November question stays open.**

## 🔴 What is owed

- **A named marketing layout**, or a written rule that Fabrizio Mastracci notifies
  layout changes before making them. Aurel Mrruku offered four options and none
  was chosen.
- **`data evento` and `data invio biglietto` made mandatory** on whichever layout
  the client ends up using, before the training teaches people to create editions.
- **The layout brought into source control.** ⚠ These are production-only changes
  and no commit in this window touches `force-app/`; the org and the repository
  disagree by at least this much.
- **An answer to the 13 November question**, separately.
