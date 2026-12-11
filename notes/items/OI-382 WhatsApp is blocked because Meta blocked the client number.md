---
id: OI-382
type: open-item
status: resolved
owner: Fabrizio Mastracci
with: Elena Spini, Fabrizio Paganelli
org: Pienissimo
raised: 2026-11-20
updated: 2026-12-11
depends_on: []
blocks: [fase-1-closure]
severity: high
uncertain: which number, when it was blocked, and on what grounds - the source is one line in a status post and names no number, no date and no Meta case reference
source: Slack C0B5T3RB4FM 2026-11-20 19:00 CET
also_source: Gmail thread 1a251837bca62ecf 2026-12-07 17:18:05Z; Slack C0B5T3RB4FM 2026-12-07 12:00 CET
---

# OI-382 - WhatsApp is blocked because Meta blocked the client number

**The WhatsApp channel cannot be delivered. Meta has blocked the number, and the
number is the client's. ROMI names it as one of three things outstanding for Fase
1 closure, and as one of the two that do not depend on ROMI.**

## The evidence

Elena Spini's weekly status post in `#tproj-pienissimo`, **2026-11-20 19:00 CET**,
one line:

> _"**WhatsApp resta fermo: il numero e bloccato da Meta, lato cliente.**"_

And in the same post's red flags, grouped with the marketing training:

> _"Chiusura che dipende anche dal cliente: formazione e test finale del marketing
> e **WhatsApp (Meta)** non dipendono da noi."_

🔑 **It is listed as a Fase 1 closure item** — _"Chiusura della Fase 1 (report e
dashboard, formazione marketing, **WhatsApp**)"_ — which makes this the first
time in this repository that WhatsApp is recorded as owed under Fase 1 rather
than scoped in the offer documents.

## What is not known

⚠ **Almost everything.** The single line is the whole of the evidence:

- 🔴 **Which number**, and whether it is the sending number for the marketing
  flows or a separate business number.
- 🔴 **When it was blocked**, and whether anything ROMI built triggered it. The
  marketing flows were completed and the final test was held on 19/11
  ([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md));
  nothing connects the two, and nothing excludes it either.
- 🔴 **On what grounds**, and whether an appeal or a WhatsApp Business API
  re-verification is open.
- ⚠ **Who at Pienissimo owns it.** _"Lato cliente"_ names no person.

## Where it sits in the record

WhatsApp appears in
[the Fase 2 offer](../The%20Fase%202%20offer.md) and in
[the Business Blueprint delivered to the client](../The%20Business%20Blueprint%20delivered%20to%20the%20client.md),
but ⚠ **[the requirement register](../../requirements/pienissimo-requirements.yaml)
holds no WhatsApp requirement** and stays at v1.6. So a channel ROMI now counts
towards Fase 1 closure has never been written as a requirement, which is the same
defect as [OI-377](OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md)
on reports, and it is being surfaced in the same week and for the same reason.

⚠ **Pienissimo Live is 24-26 November.** If WhatsApp was meant to carry any part
of the event communication, it will not.

## What is owed

- 🔴 **The number, the block date and Meta's stated reason**, from Pienissimo.
- 🔴 **Whether anything is being done about it**, by whom, and whether ROMI has
  any part in the remedy or merely records the blocker.
- **Whether WhatsApp is contractually Fase 1 at all** — it is asserted as a
  closure item in a status post and nowhere else.

## 2026-11-26 - ROMI puts the responsibility in writing

🆕 **The block is now stated as a Fase 1 residual activity in a client-facing
document**, item `03` of the `CRONOPROGRAMMA` slide added to the Fase 2 offer deck
on **26/11 11:43:11Z**
([OI-386](OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)):

> _"**Configurazione WhatsApp** — Non dipende da ROMI: realizzabile non appena si
> sblocca il numero. **Lo sblocco e in carico a Pienissimo**"_

🔑 **This is the first written allocation of the remedy.** Until now the block was
asserted in an internal status post only; the deck assigns the unblocking to the
client and disclaims ROMI dependency. ⚠ **It is ROMI's own assertion in its own
sales document, not an agreed position** — nothing records the client accepting
it, and the deck may not have been sent.

🔴 **The underlying facts are still unknown**: the number, the block date, Meta's
stated reason, who at Pienissimo is handling it, and whether WhatsApp is
contractually Fase 1 at all.

## 🟡 2026-12-07 - restated as a verification, not a block, and it has an owner

**Later evidence revises this item in two ways: the obstacle is described
differently, and for the first time somebody owns clearing it.**

Fabrizio Mastracci's recap mail to Pienissimo, **7/12 17:18:05Z**, third of the
_"Punti da completare lato ROMI"_:

> _"Configurazione di WhatsApp: dopo un confronto con il team marketing di
> Pienissimo, **l'attivazione resta subordinata alla verifica del numero da parte di
> Meta sul Business Manager**; **Matteo Distaso si è preso in carico il recupero di
> un nuovo numero**."_

Elena Spini's weekly status, **7/12 12:00 CET**, says the same:
_"WhatsApp resta fermo: **il numero non è ancora verificato da Meta** e **Matteo D.
deve recuperarne un altro**."_

### What changed in the record

| | 20/11 | 07/12 |
| --- | --- | --- |
| Obstacle | _"il numero è **bloccato** da Meta"_ | _"il numero **non è ancora verificato** da Meta sul Business Manager"_ |
| Remedy | none stated | **a new number** |
| Owner | nobody | **Matteo Distaso** (Pienissimo) |
| Where | unstated | **Meta Business Manager** |

🔑 **"Not yet verified" and "blocked" are not the same claim**, and nothing
reconciles them — the second may be a restatement, a correction, or a different
number. ⚠ **Both are one line in a status report; neither names the number, a date
or a Meta case reference.** Later evidence wins, so this note now reads as a
pending Business Manager verification with a new number being sourced, and the
November wording is kept above as what was said then.

🟢 **It is a real step forward**: a named person on the client side, a concrete
action, and a stated venue. 🔴 **With no date**, and the discussion that produced
it — _"un confronto con il team marketing di Pienissimo"_ — left no other record.

⚠ **It also undercuts the reason given for the marketing admin grant.** Admin
rights were justified as needed _"per fare anche le cose di WhatsApp"_
([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)) —
and WhatsApp cannot be configured until Meta verifies a number nobody has yet.

🔴 Still a **Fase 1 closure** item, still client-side, and now carried past a
**14 December go-live** with no completion date.

## 🟢 2026-12-11 - unblocked, and a template is with Meta

ROMI's weekly status of 11 December, under positive news: _"**WhatsApp si e
sbloccato**, grazie Fabrizio M."_, and in the body: _"WhatsApp configurato, **template
inviato a Meta il 10/12 e in attesa di approvazione**"_.

🟢 **First movement since this item was raised on 20 November.** ⚠ **How the block was
cleared is not stated** — a lifted block, a different number or a different sender
identity are all consistent with the sentence — and the number in use is not named.
Tracked onward as
[OI-426](OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md),
which is now a gate on the project's own closure date.

**Status moves to `resolved`** on the block itself; the approval and the templates are
OI-426's.
