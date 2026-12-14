---
id: OI-397
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Mastracci
org: both
raised: 2026-12-03
updated: 2026-12-14
depends_on: [OI-356, OI-363]
blocks: [OI-378]
severity: high
uncertain: who the account belongs to, which org it was created in, when, and by whom. Elena Spini's "gli abbiamo dato l'admin" is past tense and first person plural, and names nobody. No user record, no profile name and no email address appears in any source this account can reach. Whether "admin" means the System Administrator profile or a cloned admin-like profile is also unstated
source: Slack C0C38JJ9D1T 2026-12-03 13:06:50-16:14:12 CET
also_source: Slack C0C38JJ9D1T 2026-12-04 09:18:21-16:12:34 CET; Gmail thread 1a251837bca62ecf 2026-12-07 17:18:05Z
---

# OI-397 - The client marketing team had no Salesforce user and was given admin

**Three days before the marketing training, it emerged that the client's marketing
people have no Salesforce user at all. Two days later one had been given admin —
over the technical lead's written objection, and without answering either of the
two questions he asked in order to size it properly.**

## How it surfaced

Elena Spini opened it in the marketing group DM on **3 December 13:06:50 CET**:

> _"per i ns amici, avevamo già pensato ad un utenza marketing?"_

🔴 **Nobody had.** Aurel Mrruku, **15:01:34**: _"a me non e stato chiesto"_, then
**15:02:10**: _"poi cosa intendi con un utenza marketing ? che ha di diverso ?"_

Elena Spini, **16:05:40**: _"aaa boh l hanno chiesto a Fabrizio Mastracci"_ — so the
request reached ROMI through the person running the training, not through the
project's own channels.

Fabrizio Mastracci confirmed the gap, **16:13:44**:

> **_"Che loro del marketing non hanno una utenza"_**

and **16:14:12**, which is the governance problem in one line:

> _"Quale è il loro user o quello che avete creato per Matteo Sabatino etc?
> **Io non posso saperlo**"_

⚠ This is the direct consequence of
[OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md):
there is no written production user list by role, so the person delivering the
training cannot find out who already has access.

## 🔴 The grant, and the objection it overrode

Elena Spini, **4 December 09:18:21 CET**, proposing it:

> _"oggi capiamo a chi serve sta cavolo di utenza e **io sarei per far un utenza
> admin** tipo quella di Pienissimo Amministratore (ma sarà Pienissimo Marketing)"_

Aurel Mrruku pushed back in writing, **15:43:22**:

> **_"mi servono più detagli sullo user, che app deve vedere e che entità può
> aggiornare creare, admin ha i superpoteri ed è rischioso"_**

and **15:43:28**: _"poi mi serve anche l a mail"_.

🔴 **Both questions were overtaken rather than answered.** Elena Spini,
**16:12:26**:

> **_"gli abbiamo dato l'admin perchè deve fare anche le cose di WhatsApp tanto
> comunque hanno anche quello dell'amministrazione"_**

and **16:12:34**: _"non ha comunque tutti i ps"_.

So, as the record stands:

| | |
| --- | --- |
| **What was asked for** | a marketing user, scope undefined |
| **What the technical lead asked for** | the apps it must see, the objects it may create and update, and the email address |
| **What was given** | **admin**, justified by WhatsApp work and by the client already holding the amministrazione account |
| **Mitigation stated** | _"non ha comunque tutti i ps"_ — not all permission sets |

⚠ **`non ha comunque tutti i ps` is not a scope.** Permission sets add rights; they
do not subtract what an admin profile already carries. Nothing in the record says
which profile was used or what it can reach.

## Why it matters beyond this one account

1. 🔴 **It is a production access decision taken in a DM**, against the written
   advice of the person responsible for the org, with no record of who approved it.
2. 🔴 **The marketing profile that should have absorbed this does not exist** —
   [OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md).
   Admin was reached for because the correct container was never built.
3. ⚠ **It lands days before the 14 December go-live**
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
   when the same org takes a full order re-migration.
4. ⚠ **WhatsApp is a new justification.** No note in this vault records a WhatsApp
   capability in scope for Pienissimo; this is the first mention found in any swept
   source.

## 🔴 What is owed

- **The user's identity and email**, and which org holds it. Aurel Mrruku asked and
  was not answered.
- **A scope**: which apps, which objects, create vs update. Still the open question
  from 15:43:22.
- **The marketing profile** ([OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)),
  so the grant can be narrowed from admin to something defensible.
- **The written production user list by role**
  ([OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md)),
  without which this recurs.
- ⚠ **Verification in the org.** This note is built entirely from a Slack
  conversation; **no org inspection has confirmed that any such user exists**, what
  profile it carries, or what it can see.

## 🟡 2026-12-07 - the creation is in writing at last, and the scope still is not

Fabrizio Mastracci's recap mail to Pienissimo, **7/12 17:18:05Z**, first item under
04/12:

> _"**Creazione dell'utenza Marketing per il team Pienissimo**, richiesta al termine
> del Modulo 1, e **invio del link di accesso**."_

🟢 **Three things this adds to the record:**

1. **It is a single user for the team**, not one per person — _"l'utenza Marketing
   per il team"_, singular. ⚠ That is a shared account, which is the arrangement
   ROMI refused in substance for the tutors on 3 November
   (_"Anche gli altri tutor avranno un'utenza dedicata e profilata"_,
   [OI-300](OI-300%20Tutor%20training%20and%20tutor%20test%20access%20are%20unplanned.md)).
   **The same objection applies and nobody has made it.**
2. **It was requested by the client**, at the end of Modulo 1 on 3 December — which
   matches Fabrizio Mastracci's _"Che loro del marketing non hanno una utenza"_ of
   the same afternoon and dates the request precisely.
3. **An access link was sent.** So the account was provisioned and delivered, not
   merely created.

🔴 **What the mail does not say is everything Aurel Mrruku asked for.** His two
written questions — the scope, and the email address — are **still unanswered a
fourth day**, and the recap, which is the client-facing record of the whole week,
**does not mention the admin profile at all**. The only statement that it is admin
remains Elena Spini's DM of 4/12 16:12:26, _"gli abbiamo dato l'admin perchè deve
fare anche le cose di WhatsApp"_.

⚠ **And the WhatsApp justification is now contradicted by the same mail.** The
recap says WhatsApp activation _"resta subordinata alla verifica del numero da
parte di Meta"_ and that the client is still sourcing a number
([OI-382](OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md)) —
**so the work the admin rights were granted for cannot be done yet.** The grant is
live; its stated reason is not.

🔴 **Unchanged and now four working days from adoption**: who the account belongs
to, which org holds it, when it was created, by whom, and whether "admin" means the
System Administrator profile. Still no written production user list
([OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md))
and still no marketing profile
([OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)).

## 🔑 2026-12-09 - the grant is described out loud, and the client objected to it

**The 9 December call is the first first-hand source on this account, and it is worse
than the second-hand record.** Elena Spini, asked by Rebecca Marmo who does not have
the credentials (_"l'account marketing, gli accessi marketing sono stati fatti dati
perché io non li ho"_):

> _"abbiamo creato un'utenza marketing **con gli stessi permessi di Fabrizio**,
> quindi attenzione, e c'è l'accesso, diciamo, **da amministratore** per la parte di
> marketing. **Così non avete limiti.**"_

🔑 **Three things are now established that the `uncertain:` field above listed as
unknown.**

1. 🔴 **The scope is "the same permissions as Fabrizio Paganelli"** — the client's own
   administrator. Not a marketing profile, not a scoped clone: a copy of the broadest
   client-side access in the org. Elena Spini confirmed it reaches tickets and assets
   too: _"vedi tutto comunque in ogni caso"_.
2. 🔴 **It is one shared account for the team, confirmed by its users.** Rebecca
   Marmo: _"siccome anch'io sarò con l'account marketing"_. This is the arrangement
   ROMI refused in substance for the tutors on 3 November, and **nobody made that
   objection here either.**
3. 🔴 **The credentials have not reached the people who need them.** Rebecca Marmo was
   told to request the account _"direttamente a Matteo"_, with Proton named as the
   mechanism for sharing the passkey. ⚠ So a day before go-live the client's marketing
   lead still has no access.

### 🔑 The client raised the risk, not ROMI

Fabrizio Paganelli, unprompted:

> _"quindi qualsiasi persona del reparto marketing che utilizza quell'account per
> accedere a Salesforce può entrare dentro…"_

and per the Gemini notes he _"ha espresso preoccupazione riguardo al fatto che più
persone del reparto marketing possano accedere con le stesse credenziali e
**modificare accidentalmente tabelle di mappatura o codici prodotto critici per
l'azienda**"_.

🔑 **That is the client identifying, correctly, the exact blast radius** — the
edition-mapping and product-code tables, which this project has already broken by
hand twice this month
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md),
[OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)).
🔴 **ROMI's answer was that restriction is hard and the client must specify it
first**: Aurel Mrruku and Elena Spini explained that _"la gestione dei permessi in
Salesforce non è banale e richiede competenze specifiche"_, so the marketing team is
asked to define its operational requirements before anything is narrowed. 🔴 **The
admin grant therefore persists by default**, and _"definire i permessi dell'utenza
marketing"_ went into the action list as **`[Unassigned]`**.

🔴 **Its stated justification is now openly conditional**: Elena Spini — _"per ora è
stato dato questo accesso perché c'è ancora la parte di WhatsApp che Matteo deve
fare, e se serve poi limitiamo"_ — against a WhatsApp activation that is still
waiting on Meta's verification of a number the client does not yet have
([OI-382](OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md)).
**An open-ended grant is being held open by an open-ended blocker.**

🟡 **One new deliverable came out of it**, also `[Unassigned]`: _"includere la matrice
degli accessi utente all'interno della documentazione tecnica di progetto da
rilasciare al cliente"_ — the first time an access matrix has been named as a
contractual artefact. It is still owed alongside
[OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md)
and [OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md).

🔴 **Still unknown:** the user's identity and email, which org holds it, and whether
"admin" is the System Administrator profile. ⚠ The call named no username, and this
sweep does not open the org.

## 🔴 2026-12-11 - the admin access was used to edit a ticket by hand

**The objection recorded here has a consequence now.** On the 11 December client
session Fabrizio Paganelli disclosed that the marketing team had gone into a paid
Academy ticket in production with the `amministrazione` user and found they could move
it to the 2027 edition by hand. Elena Spini named the cause in one sentence —
_"Lo potete fare perche e l'utenza di amministratore, eppure a marketing e stata data
quell'utenza"_ →
[OI-424](OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md).

🟢 **They disclosed it and asked whether it was sound**, rather than proceeding at
scale. 🔴 **But the permission set is unchanged, the user access matrix is still an
unassigned deliverable, and the client now knows a way to change delivery data that
bypasses the design.**

## 🔴 2026-12-14 - stated plainly to the client, and still unscoped

Elena Spini, on the 14/12 call, gave the clearest account of this item in the record
(**00:03**, **00:06**):

> _"marketing in realta **non dovrebbe poter fare queste modifiche** perche abbiamo
> detto che gli davamo i permessi giusti nell'attesa momentaneamente, dato che **non
> sono arrivate i requisiti** per limitare la possibilita di fare modifiche strane, cose
> per le quali **Fabrizio era super scettico** nel dare l'utenza d'amministratore anche
> a loro."_

> _"attualmente l'hanno come admin … tu in qualsiasi punto del CRM puoi fare quello che
> vuoi, quindi spostare a non utilizzato, annullato, **cambiare l'edizione**"_

🔑 **Two things this adds.** First, **the client's own product owner objected to the
grant at the time** — attributed by Elena Spini to Fabrizio Paganelli, who was in the
room and did not contest it. Second, the grant was conditional on requirements that
**still have not arrived**, now eleven days on
([OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)).

🔴 **And it has been exercised.** Rebecca Marmo confirmed she had tested changing an
asset's status and edition, **00:03**: _"si puo fare **sia con marketing che con
amministrazione**"_ →
[OI-424](OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md).
⚠ The same admin users are about to create ~50 orders by hand this week
([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)).

⚠ **Meanwhile the opposite failure appeared on the same day**: named client users who
cannot create a calendar event at all →
[OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md).
**One population has too much access and another has too little, and neither was
specified.**
