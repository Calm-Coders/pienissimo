---
id: decision-opportunity-no-rollback
type: decision
status: active
owner: Daniela Morgese
with: Angelo Pastorelli, Aurel Mrruku, Elena Spini, Andrea Galotto, Fabrizio Paganelli
org: both
raised: 2026-11-30
updated: 2026-11-30
depends_on: [OI-388]
blocks: []
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
---

# Decision - the opportunity does not roll back when a payment reverses

**Taken by the client on the 30 November call, argued at length, and confirmed to
the client in writing the same evening. When an invoice that was paid reverses,
the Opportunity stays Chiusa Vinta. The order, not the opportunity, carries the
problem.**

## The ruling

> _Elena Spini's recap mail to the client, 30/11 17:03:12Z:_ _"**L'opportunita non
> torna indietro: resta Chiusa Vinta** (si chiude alla prima rata pagata, come gia
> modificato). Una volta emessa la fattura il ciclo e quello dell'ordine, non piu
> quello commerciale."_

## Why — Daniela Morgese's argument

She rejected the rollback on principle, not on cost:

> **"l'opportunity e un ciclo commerciale... nel momento in cui l'opportunita e
> chiusa, e diventato un ordine, l'erogazione del servizio, la delivery sta nel
> ciclo della produzione"**
>
> **"non e che mi torni indietro come se ti si riduce il livello di responsabilita.
> Il grado di responsabilita nel ciclo d'azione aumenta perche io ho messo un
> documento contabile amministrativo"**
>
> **"se l'opportunity mi ritorna aperta io devo poter dire al mio commerciale rifai
> delle azioni. Se l'ordine mi risulta sospeso, l'area amministrativa o l'area
> della qualita o della produzione deve fare delle azioni. Sono tutti cicli di
> azioni che stanno in reparti diversi."**

Her worked example: a customer who stops paying Performance Plus mid-service is a
**production** problem, not a sales one — _"io non vado al commerciale, devo
andare da quello che eroga il servizio"_.

Andrea Galotto agreed on the spot — _"il ragionamento non fa una piega"_ — as did
Angelo Pastorelli.

## What replaces it

Every reversal of a previously paid invoice raises **a task and a notification to
the commercial who handled the opportunity**, and the **order** gets an
_"in sospeso"_ indicator in its header, which clears when the correct payment
arrives. Andrea Galotto: _"il task si riferirebbe al commerciale, alla gente che ha
gestito l'opportunita, se ci sono problemi con l'ordine, il che e corretto"_.

⚠ Elena Spini's first proposal was a **new order state** `in sospeso`. It was
**dropped** on the call after Aurel Mrruku objected that an order whose second
invoice is paid is `fatturato`, not suspended: _"quindi non ordine in sospeso, ma
task e notifica"_. See [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md).

## What it confirms

🔑 It **re-affirms** [the opportunity closing at the first collected invoice](Decision%20-%20the%20Opportunity%20is%20won%20at%20the%20first%20collected%20invoice.md),
which Aurel Mrruku mis-stated on the call as closing when all payments are in and
was corrected by both Elena Spini and the client — Daniela Morgese: _"e quella
modifica che vi abbiamo chiesto un paio di settimane fa"_, Elena Spini: _"e la cosa
che abbiamo modificato all'ultimo durante il deploy"_.

⚠ The client went further than the record previously allowed: Daniela Morgese
reasoned that the rollback case **cannot arise at all**, because either the
customer paid, so the opportunity is won, or they did not, so it is still open —
_"la casistica in cui l'opportunity torna indietro non dovrebbe esistere"_. Where
a payment is mis-attached, _"al massimo aggiusteremo noi dal punto di vista
amministrativo"_.

## Scope boundary stated alongside it

⚠ Daniela Morgese noted that the ordinato-versus-evaso production view is **not**
in Salesforce and she will not ask for it — _"non lo chiedero a SF perche SF
questa parte non ce l'ha... non sta nel ciclo di salesforce in questo momento"_.
Recorded because it is a boundary the client drew unprompted, **not** because
anything was requested.
