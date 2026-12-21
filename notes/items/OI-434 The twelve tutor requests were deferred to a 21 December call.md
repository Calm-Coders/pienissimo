---
id: OI-434
type: open-item
status: resolved
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-16
updated: 2026-12-21
depends_on: [OI-417]
blocks: [OI-386]
severity: high
uncertain: Elena Spini's "ne parliamo lunedi" was written on an internal DM at 15:32 CET and the booked slot is Monday 21 December; that the two refer to the same occasion is inferred from the date and the subject, not stated. Which of the twelve requests ROMI considers Fase 1, maintenance or chargeable change was not stated anywhere. Whether the client has been told that eleven of the twelve are deferred is not established - the invitation is the only thing they received
source: Gmail 1a27ea2e474d0ba2 2026-12-16 11:35:32Z, Gmail 1a27eb1c1f4c0cc5 2026-12-16 11:51:48Z, Slack D0B5QHS2T7H 2026-12-16 15:32:51 CET
---

# OI-434 - The twelve tutor requests were deferred to a 21 December call

**On the third working day the client sent twelve separate requests in three and a half
hours, asked for a call to work through them, and got one booked for Monday 21 December.
Internally ROMI decided to answer none of them in the meantime.**

## The ask

Fabrizio Paganelli, **16 December 11:35:32Z**, subject `Richiesta Call`:

> _"in questi primi giorni di utilizzo di Salesforce, stiamo raccogliendo da parte dei
> Tutor **varie segnalazioni**. Vi chiedo se possiamo pianificare una call per i
> chiarimenti che ci sono necessari."_

🟢 Elena Spini booked it **sixteen minutes later**: `[ROMI-PIENISSIMO] - Richieste
Tutor/Fabrizio`, **Monday 21 December 12:00-13:00 CET**, inviting
`amministrazione@pienissimo.com` and Fabrizio Paganelli.

## 🔑 Then twelve mails arrived anyway

Between **13:13:30Z and 16:48:57Z** the client sent twelve further mails, each its own
subject, each its own request — [OI-435](OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)
to [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md).
Two of them say the call is where the answer is expected: _"Anche in questo caso, ci
aggiorniamo in call"_ and _"Poi magari ne parliamo meglio"_. One is explicitly filed
rather than asked: _"Come memo"_.

🔑 **This is what adoption looks like in this record for the first time.** Every one of
the twelve comes from tutors using the system on real work, several _"stando di fianco
ai tutor"_ — a named person sitting beside them.

## 🔴 The internal decision

Elena Spini to Aurel Mrruku, **Slack, 15:32:51 CET**:

> _"allora per ora per le cose di Fabrizio **prendiamo tempo** gli ho detto che le
> vediamo e **ne parliamo lunedi**"_

and, a few seconds later, _"per ora le uniche cose da fare sono **quelle 4** che ho detto
ad Ana"_ — the four items on
[the 16 December request tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md)
that were built and deployed the same afternoon. Aurel Mrruku's own reading, 15:21:24
CET: _"la maggior parte delle cose che chiedono sono **piccole evolutive o
mantainance**"_.

⚠ **"Ana" is Anita Aga** — inferred from the tracker's `Owner` column, from Elena Spini
naming her, and from Anita Aga being the author of all five of the day's commits. The
same question was raised in
[OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)
and this is the strongest evidence yet, still not a confirmation.

## 🔴 Why it is an item

1. **No triage exists.** Nothing classifies the twelve as Fase 1, maintenance or
   chargeable change, and the Fase 1 perimeter
   ([OI-386](OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md))
   was closed on 14 December around scadenziario and credit notes. **Twelve requests
   arriving after the perimeter closed is itself the finding.**
2. **Nobody told the client.** The only thing Pienissimo received is a calendar
   invitation. _"le vediamo"_ was said on an internal DM.
3. **Five working days pass first** — 17, 18 December and the weekend — with the tutors
   live and no interim answer on any of the twelve.

## 🟢🔑 2026-12-17 - the client was told, the tracker trebled, and the triage turns out to be elsewhere

### 🟢 The deferral is now in writing to the client

The standing uncertainty _"whether the client has been told that eleven of the twelve are
deferred"_ **is resolved**. Elena Spini, **17 December 15:35:32Z**, closing the
production-release mail:

> _"**Le successive richieste le discuteremo nella call di lunedi 21 dicembre con
> Fabrizio.**"_

🟢 So Pienissimo now holds the deferral in writing, not only an invitation. ⏱ **One day
and four hours** after the batch arrived.

### 🟢 Three of the twelve were answered anyway

The same mail announces three things that overlap the batch: the list views
([OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)), the
calendar events ([OI-427](OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md)),
the CORSI contract ([OI-431](OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md))
and — from the batch itself — _"**Lead, Account e Opportunity: aggiunta la related list
Note nel layout**"_, which is half of
[OI-435](OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md).
Two more got individual replies: the RID mandate
([OI-438](OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md), wrongly)
and the blocked Lead save
([OI-442](OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md), with a question).

### 🔴 The triage exists, and it is not about these twelve

Aurel Mrruku asked outright on the internal DM at **13:02:20 CET**: _"ciao, **io devo
procedere con le implementazioni richieste da pienissimo?**"_ The answer, 13:06:30:

> **Elena Spini:** _"devo ancora vedere tutto e te ne vorrei parlare prima … **per ora
> andiamo avanti con Scadenziario e Nota di credito** se vuoi fare qualcosa di
> Pienissimo"_

🔑 **So the week's build priority is the scadenziario and the credit notes** — both priced
as **Fase 2** in the current offer deck — **and the twelve Fase 1 requests from live
tutors are explicitly not it.** Aurel Mrruku's reply, in thread: _"tho detto che non
finiscono mai"_.

### 🔴 And nobody has prioritised the list

At **18:12:26** Aurel Mrruku asked for it — _"riesci a condividere la lista entro domani
cosi facciamo una pipeline con ana"_ — and Elena Spini shared
[the tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md) at 18:37:29 with
this caveat at 18:38:10:

> 🔴 _"ma e una **lista brutta che dovrei rivedere pre-call** e **le priorita a parte
> quella della community non le so** perche se le vorrei fare con lui"_

🔑 **The project manager states that the only triage artifact is unreviewed and carries no
priorities except one.** That is the clearest statement yet of the gap this item records,
and it is made by the person who owns it. The tracker has grown **6 rows → 19** in
twenty-four hours.

## 🟢 2026-12-21 - the call happened, and it did its job

**Resolved.** `[ROMI-PIENISSIMO] - Richieste Tutor/Fabrizio`, **12:01 CET, 01:33:03** —
Elena Spini, Aurel Mrruku, Fabrizio Paganelli, Elisa Migliano. Full record in
[the meeting note](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md).

What this item asked for, against what it got:

- 🟢 **Priorities exist now.** Four High, five Low, two TBD across a twenty-row sheet,
  against the _"una priorita in diciannove"_ this record carried on 17/12. Elena Spini's
  own _"le priorita a parte quella della community non le so"_ is answered.
- 🟢 **The sheet was shared**, as promised: last modified **17:51:06Z**, after the call.
- 🔴 **The classification gap this item exists for was never closed.** Nothing in 1h33m
  separates Fase 1 from maintenance from chargeable change. No row carries a cost, a
  phase or a contract position, and the words did not come up. The client was not told
  that anything is extra.
- 🔴 **The `Owner` column was deleted.** The 17/12 sheet named an owner per row; the 21/12
  sheet replaced that column with `Priorita`. Fifteen rows that were explicitly Aurel
  Mrruku's are now unowned on the only triage surface the project has.
- ⚠ **Two of the twenty rows were never spoken about**: row 20
  ([OI-458](OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md),
  marked High) and row 17 `Note e Tag`, which the call confirmed as already in production.

The request flood itself has not stopped: the 21/12 weekly status still carries
_"Richieste che continuano ad arrivare"_ as a red flag.
