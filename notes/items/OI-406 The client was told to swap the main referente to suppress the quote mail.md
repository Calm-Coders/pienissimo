---
id: OI-406
type: open-item
status: open
owner: Elena Spini
with: Rebecca Marmo, Aurel Mrruku
org: both
raised: 2026-12-09
depends_on: [OI-405]
blocks: []
severity: high
updated: 2026-12-09
uncertain: the workaround was invented by Elena Spini while writing the mail and discussed in a DM for nine minutes before being sent to the client; Aurel Mrruku's last word in that exchange is "asp forse non ho capito" and a huddle started, so what he actually agreed to is not on record. Which object's referente is swapped - the Account's main contact or the Opportunity/Quote signer - is stated both ways in the DM and the mail. No count, no owner and no checklist exists for putting the contacts back
source: Slack D0B5QHS2T7H 2026-12-09 14:35:54-14:44:54 CET
also_source: Gmail thread 1a25c090ead784d1 2026-12-09 18:20:15Z
---

# OI-406 - The client was told to swap the main referente to suppress the quote mail

**To avoid sending a customer a zero-cost quote to sign, ROMI told Pienissimo in
writing that they may temporarily replace the main referente with one of their own
contacts, then put the original back afterwards. The mail states the risk in the
same breath — and assigns nobody to manage it.**

## How it was arrived at

Elena Spini, ROMI DM, 9 December 14:35:54 CET, while drafting the client mail:

> _"stavo scrivendo la mail e mi è venuto in mente un modo per bypassare docusign"_
>
> _"non cambio il referente principale ma cambio chi firma >> cosi non arriva nulla
> al cliente no?"_

Aurel Mrruku: _"e come va in firmata?"_ — the signature still has to happen. Elena
Spini: _"deve firmare sempre il referente principale ve?"_, then:

> _"va beh allora **opzione 2 cambiano il referente principale con l'utente che fa
> l'opty** e cosi non vanno verso il cliente"_ · _"fine delle opzioni ahaha"_

⚠ Aurel Mrruku's reply is _"asp forse non ho capito"_, and a huddle starts twenty
seconds later. **Nothing records what was concluded in the huddle**, and four hours
later the workaround was in a client-facing mail.

## What the client was told to do

From the mail of **9 December 18:20:15Z**, under _Alternativa tampone (sostituzione
del referente principale)_:

> _"si può sostituire temporaneamente il referente principale con un contatto
> inserito da voi, con una vostra email. In questo modo il cliente non riceve nulla:
> preventivo ed eventuale firma li gestite direttamente voi."_
>
> _"**Il rischio è lasciare il database sporco.** Subito dopo bisogna rimettere il
> contatto principale originario, perché è lui che dovrà ricevere le email di
> marketing, tra cui quella di nomina biglietti, e andrà eliminato il vostro
> contatto. Va quindi presidiato con attenzione."_

## 🔴 Why this is an item

1. 🔴 **It mutates live customer data to defeat a control.** The DocuSign signature
   is the order trigger for the whole ticket chain
   ([the ticket lifecycle](../flows/The%20ticket%20lifecycle.md)); this instruction
   has the client sign in the customer's place under a Pienissimo address.
2. 🔴 **The thing it breaks is the thing the project depends on.** The mail itself
   says the main referente is who receives marketing mail _"tra cui quella di nomina
   biglietti"_ — the nomination mail is how participants are ever named
   ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)).
   A referente left swapped silently breaks ticket dispatch for that account.
3. 🔴 **_"Va presidiato con attenzione"_ is not a control.** No owner, no list of
   which accounts were touched, no check that the original contact came back, no
   deadline. For ~50 customers
   ([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md))
   this is ~50 reversible edits tracked by memory.
4. ⚠ **It lands four days before the client's own data goes in.** The full export
   loads 10-11 December and go-live is 14-15 December
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
   so swapped contacts and a fresh import would overlap.
5. ⚠ **Which referente is unclear.** The DM moves from _"chi firma"_ to _"il
   referente principale"_; the mail says _"il referente principale"_. These are not
   the same field, and the instruction as written does not say which.

## 🔴 What is owed

- **A decision on whether this stopgap is withdrawn or kept.** If kept, it needs a
  tracked list and a named owner for restoring every contact.
- **The exact field** the client is being told to change.
- **Confirmation that marketing consent and the nomination mail still resolve** for
  an account whose main contact was swapped and swapped back.
- ⚠ **Whether anyone has used it yet.** The mail is three hours old at the close of
  this window and unanswered.
