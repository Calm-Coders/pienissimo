---
id: OI-445
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-21
depends_on: [OI-434]
severity: low
uncertain: the replacement wording is in a WhatsApp photograph the client attached and was not opened, so what they want it changed to is not in this record. Whether "il testo del messaggio di invio per accettazione" means the on-screen confirmation, the customer email or the DocuSign envelope message was not stated
source: Gmail 1a27f521138ee94c 2026-12-16 14:46:51Z
---

# OI-445 - The send for acceptance message text needs changing

**Filed rather than asked: the client wants the wording on the send-for-acceptance screen
changed, and sent a photograph of it as a memo.**

## The request

Fabrizio Paganelli, **16 December 14:46:51Z**, subject `Schermata Invia Per Accettazione`,
attaching `WhatsApp Image 2026-12-15 at 11.56.30.jpeg`:

> _"**Come memo**, vi vogliamo come modificare il testo del messaggio di invio per
> accettazione"_

## 🔴 The content is in an image nobody has read

⚠ **The mail body carries no wording.** What the text should say is only in the attached
photograph, which this sweep did not open, and the sentence itself is garbled
(_"vi vogliamo come modificare"_). 🔑 **The screenshot was taken on 15 December at 11:56**
and sent the next afternoon — so it was captured during the same first-use session that
produced the contract defects of
[OI-431](OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md).

🟢 **It is the cheapest of the twelve** and the only one the client explicitly files
rather than chases. The acceptance path itself is documented —
[How the Quote acceptance email action works](../How%20the%20Quote%20acceptance%20email%20action%20works.md) —
so once the wording is known, where it lives is known.

## What is owed

- **The replacement wording**, which means opening the attachment or asking.
- **Which surface** — screen, customer mail or envelope.

## 🟢 2026-12-21 - the client can do this themselves, and was shown how

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
00:34:44-00:44:39, **row 8**. The narrow request in this note is **answered**.

Aurel Mrruku drew the line at 00:34:44 and 00:36:32:

> _"la parte che sta sul messaggio e la parte dinamica e la potete fare tutti i cambiamenti
> che volete, anche a livello di template. Quella parte sta su un template non a codice …
> **Parte alta c'e destinatario, oggetto e messaggio. Parte bassa c'e contenuto aggiunto
> automaticamente** … invece la parte bassa si puo modificare solo toccando il codice."_

So: **subject, recipient and body are the client's**, the footer block the action appends
is not. Elena Spini then walked Fabrizio Paganelli and Elisa Migliano through it live, in a
sandbox — Setup → **Modelli email Classic** → `Quote Acceptance Request` → _"modifica
versione HTML"_ — and showed how to pull merge fields in, using `Totale listino` as the
example (`Quote Number` is already in the template). Aurel Mrruku's one caution, 00:40:47:
_"fai attenzione alle parentesi e a quello che c'e dentro le parentesi perche quella e la
parte dinamica."_

He also noted a second route nobody took up: the text can be edited **in the preview at
send time**, from the flow — _"quando invii la mail ti apre la preview … e puoi cambiare
anche la direttamente"_.

**Elisa Migliano owns the edit** from here; she said she would make it herself
(_"modificheremo questa intanto"_).

- 🔑 **The larger half of row 8 is not this item.** That Pienissimo needs a *different*
  template per sale type, selected automatically by product macrocode, is split out to
  [OI-460](OI-460%20The%20acceptance%20email%20template%20must%20be%20chosen%20by%20product%20macrocode.md).
  Row 8's Note now reads _"Elisa ci fa sapere il mapping prodotti-tipologia Email
  Templae"_.
- ⚠ **Nothing says the edit was made.** No source after the call shows a changed template.
- ⚠ **The footer stays ROMI's**, so any change to the button or the appended block is still
  a release — the constraint
  [OI-457](OI-457%20ROMI%20committed%20to%20training%20the%20client%20IT%20department%20to%20change%20the%20contract%20templates.md)
  records.
