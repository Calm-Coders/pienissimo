---
id: OI-434
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-16
updated: 2026-12-16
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
