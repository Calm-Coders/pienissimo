---
id: OI-397
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Mastracci
org: both
raised: 2026-12-03
updated: 2026-12-07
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
