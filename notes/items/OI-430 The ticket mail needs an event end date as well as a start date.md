---
id: OI-430
type: open-item
status: in-progress
owner: Fabrizio Mastracci
with: Rebecca Marmo, Elena Spini
org: both
raised: 2026-12-14
updated: 2026-12-17
depends_on: [OI-411]
blocks: []
severity: medium
uncertain: whether an event end date field already exists on the Campaign is not established - Elena Spini said the date is "sulla campagna" but the question was about the merge field in the mail, and the two were not separated in the room. No org inspection was made by this sweep. No date was agreed for the change beyond Fabrizio Mastracci saying "va bene"
source: meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md 00:40-00:42
---

# OI-430 - The ticket mail needs an event end date as well as a start date

**The ticket emails carry one `data evento` merge field, which resolves to the first day
of a multi-day event. Customers read it as a one-day event and say so. Marketing asked
for a start and an end date; ROMI agreed on the call to change the template.**

## The request

Rebecca Marmo, **00:40**, while duplicating the eleven mails she has already built:

> _"quando ho come campo content **data evento**, data evento sarebbe il primo giorno o
> tutti e tre? Perché a me sarebbe utile lì avere **dall'inizio alla fine**, perché
> molto spesso i clienti, se metto soltanto, esempio, 19 gennaio dicono **'Ah, ma
> l'evento da un giorno invece vorrei 19 20 21'**"_

🟢 **It is a real, observed failure, not a preference** — the client is reporting what
customers already come back with.

Fabrizio Mastracci restated it as the change, **00:41**: _"quindi sarebbe **data inizio
evento e data fine evento** … ti serve che ti aggiungo questi due campi"_, and agreed to
do it: _"Ok, va bene."_

### How the work is split

Rebecca Marmo asked him to change the first mail only, **00:42**:

> _"Io le ho già create 11. … **Magari mi modifichi la prima**, quella che avevi creato
> tu e io poi me lo riporto nelle altre."_

🟢 **So ROMI changes one template and the client propagates it to the other ten.** That
is the first explicitly agreed division of labour on the mail templates in this record.

## ⚠ What is unresolved

1. ⚠ **Whether an end-date field exists to merge.** Elena Spini answered _"È sulla
   campagna"_ (**00:41**) about the date generally; the question was about the merge
   field. 🔴 **If the Campaign carries only `Inizio evento`, this is a schema change, not
   a template change**, and nobody in the room said which it is.
2. 🔴 **The underlying dates are themselves wrong.** All four 2027 editions were left
   with no event dates by the client's own instruction on 11 December →
   [OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md).
   **A mail that prints a start and an end date will print two blanks.**
3. ⚠ **The eleven mails are the Academy send due within the month**, and Rebecca Marmo
   is aiming to test it on herself this week.

## What is owed

- **Confirmation that `data fine evento` exists on the Campaign**, or a field request.
- **The event dates for the four 2027 editions**, a fourth run of asking.
- **The modified first template**, from Fabrizio Mastracci.

---

## 16 December: it is on ROMI's own tracker, with a different owner and a different surface

[The 16 December request tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md),
row 6: _"**Pagina community** "Data inizio evento" e "Data fine evento""_, owner
**Aurel**, status blank.

Two things differ from what this note records:

1. 🔑 **The surface is the community page**, not only the ticket email template. The
   14 December call produced this as a mail-template change that Fabrizio Mastracci would
   make on the first template and Rebecca Marmo would propagate to the other ten; the
   tracker places the two fields on the **community page** instead. ⚠ **Whether that is
   an additional surface or a correction of the record is not stated.**
2. ⚠ **The owner is given as Aurel Mrruku**, where this note carries Fabrizio Mastracci
   from the call. **Nothing says the owner changed**; two surfaces may simply have two
   owners. The owner here is left unchanged pending a statement.

🔴 **Nothing was built.** Row 6 has no status, against rows 1, 2, 3 and 5 marked
`Deployed` — so it is one of the two items Elena Spini assigned to Aurel Mrruku and
neither moved on 16 December. 🔴 **And `data fine evento` still has not been confirmed to
exist on the Campaign**, which was the open question on 14 December and remains it.

## 2026-12-17 - it is the only prioritised row on ROMI's own tracker

[The tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md) now carries it
twice — row 6 and row **18**, and row 18 is the **only row in nineteen with a `Priorita`
value**: `High`, with the note _"Questa se riusciamo come prioritat almeno lato Marketing
non piangono piu, grazie :)"_, owner Aurel, no status.

🔑 Elena Spini confirmed as much on the internal DM at 18:38:10 CET: _"le priorita **a
parte quella della community** non le so"_ — so of nineteen requests, this is the one ROMI
has ranked. 🔴 **And it is still unstarted**, and the client has not been told.
