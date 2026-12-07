---
id: risk-ticket-lifecycle-unproven
type: risk
status: open
severity: medium
owner: ROMI
org: ROMI
raised: 2026-08-03
updated: 2026-12-07
source: meetings/open-items.md org verification 2026-08-03
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a251837bca62ecf 2026-12-07 17:18:05Z
---

# Risk - the ticket lifecycle has never run end to end

The ticket warehouse is the **top-priority phase 1 deliverable** — the thing
Pienissimo named first at kickoff — and no ticket has ever completed its
lifecycle.

In UAT on 2026-08-03: **29 `Biglietto__c` records**, 28 of them _In attesa
firma_ and one _Caricato_. **17 DocuSign envelopes sent. Zero signatures
recorded. Zero QR codes generated.**

The stage that turns a signature into a usable ticket has therefore never
executed, in any environment. Everything downstream of it — the QR document,
the participant email, the scan at the door, the attendance and no-show
analytics the whole project is justified by — is untested code.

Two things changed under it since that snapshot and make the numbers harder to
read, not easier:

- the 2026-08-06 session **removed digital signature from the ticket flow
  entirely** (participants sign on paper at check-in), so the 28 records
  waiting on a signature are waiting for a step that no longer exists;
- the [state machine was redefined](../flows/The%20ticket%20lifecycle.md) to
  `Ordinato → Disponibile → Assegnato → Utilizzato / Non utilizzato`, which
  none of the existing records use.

The tour runs 7–19 September and the Food Marketing Festival on 29 September —
both before go-live, both ticketed. A dry run on real event data is worth more
than any further design session, and
[the flow itself is still not fully specified](../items/OI-82%20Asset%20flow%20needs%20a%20dedicated%20review.md).

## 2026-08-25 - org check: measured, and no closer to running

Verified read-only against **Pienissimo UAT**. The register's
`lifecycle_evidence` block, written 2026-08-03, recorded 29 tickets, 28 awaiting
signature, 17 DocuSign envelopes sent, **0 signatures, 0 QR codes**. Three weeks
later:

- **37 tickets**, up 8
- **30 awaiting signature**, up 2
- **0 have reached `Disponibile`**, 0 issued, 0 used

The stall is at the same place, and the queue behind it has grown. The two
things that would let a ticket move — a fully paid tranche
([OI-75](../items/OI-75%20Ticket%20availability%20rule.md)) and the four agreed
states ([OI-74](../items/OI-74%20Asset%20state%20machine.md)) — are still
unbuilt: all six `Tranche__c` records are `Aperta`, and
`Biglietto__c.Status__c` still carries the pre-06-August signature vocabulary.

The risk stays **high**. With development due to end **10 September**, no
end-to-end run has been possible on any day of this project so far.


## 🔴 2026-12-02 - said out loud, by the person who has to present it

Four months on, with e2e tests run in production on 3-4 November behind them, the
consultant delivering the 3 December client session put it in one sentence on
[the internal pre-flow call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md):

> _**Fabrizio Mastracci:**_ **"noi stiamo di fatto andando a far vedere un giro
> completo che sappiamo che funziona, ma non l'abbiamo mai visto."**

⚠ **Read it narrowly.** It is not a claim that nothing has been tested — the
3-4 November production e2e sessions exist and are recorded. It is a claim about
the **marketing leg joined to the sales leg in one unbroken run**: order → asset →
event invitation → the staged emails. Nobody in the room had watched that happen.

🔴 **And it is being demonstrated live, in production, to the client**, in a 60-minute
slot, by two people of whom one leaves before the second half and with the
technical lead unavailable throughout
([OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

🟡 **Fabrizio Mastracci asked for a fallback and could not have one.** He wanted
pre-built test records so that a stall mid-demo would not end the session empty:

> _"se puoi creare veramente qualche record di test perché almeno alle brutte … gli
> faccio arriva comunque la mail, almeno ci portiamo qualcosa a casa"_

**Aurel Mrruku refused, on mechanism rather than principle** — the chain is
mandatory and cannot be short-circuited in production:

> **"per creare gli event io per forza devo avere l'asset. Per avere l'asset devo
> per forza avere l'ordine. Per avere l'ordine devo per forza avere il censimento
> dell'ordine … Per avere il censimento dell'ordine deve per forza avere
> l'account."**
>
> _Fabrizio Mastracci:_ _"quindi ormai è troppo tardi, dici?"_ — _"Va bene dai. Ho
> capito. È una rottura di palle."_

🔑 **That rigidity is itself the finding.** The flow has no test seam: there is no
way to stand up a demonstrable ticket without walking the entire production chain,
which is also why the lifecycle has never been observed end to end and why a
rehearsal costs a full production round every time.

🟢 **One mitigation is real:** email dispatch in production is gated by an
allow-list of named addresses, so a failure cannot reach the client's customers.

🔴 **The 40 minutes before this exchange are the same risk in miniature** — the
rehearsal that was supposed to prove the flow instead discovered an edition-mapping
constraint nobody had documented
([OI-393](../items/OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md))
and left a live product unmapped in production
([OI-394](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)).

## 🔴 2026-12-04 - the rehearsal is unaccounted for, and go-live is 14 December

**The 3 December 10:30-11:30 CET session was to be the first time anyone watched the
full lifecycle run. There is no record that it happened.** No invitation, no Meet
records mail, no Gemini notes, no Drive artefact, no message in the project channel
and nothing in Fabrizio Mastracci's own DM
([OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).
⚠ **Absence of evidence, not a cancellation** — and he had said he would record it.

🔴 **The risk is therefore unchanged while its deadline has moved forward.** Adoption
is now **Monday 14 December**, with the order re-migration on **10-11 December**
([OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
So the chain account → order census → order → asset → event — which Aurel Mrruku
confirmed has **no test seam**, because every step is mandatory — goes into
production use **still unobserved**.

🔴 **Two new production defects now sit on the same path:**

- a live product **unmapped from its edition** and unrestored
  ([OI-394](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)),
  against a load that resolves editions by product and date;
- both **public lead-capture flows failing** on Lead creation
  ([OI-399](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)).

🟢 Email dispatch remains allow-listed in production, so a failure still cannot
reach the client's customers by mail. ⚠ **That protection does not extend to the new
public landing pages**, which are reachable without a Salesforce login.

## 🟢 2026-12-07 - it ran, in production, and ROMI says it passed

**The finding this risk is named for is superseded. The lifecycle has now run end
to end.** Fabrizio Mastracci's recap mail to Pienissimo, **7 December 17:18:05Z**,
reporting the session of 3 December:

> _"Sessione "Flusso Finale MKT": **test end-to-end in produzione del flusso
> biglietti** (opportunità, preventivo firmato con DocuSign, ordine, pagamento
> della fattura, asset da "Ordinato" a "Disponibile", invio email di registrazione
> all'evento), **con esito positivo**."_

🔑 **That is the exact chain this risk has tracked since 3 August** — and it is the
specific thing Fabrizio Mastracci said on 2 December had never been watched: the
marketing leg joined to the sales leg in one unbroken run. It was watched, by the
client, in production, and it worked.

🟢 Elena Spini's weekly status, **7/12 12:00 CET**, corroborates it independently
and from the other side of the room: _"il 3/12 abbiamo rivisto il flusso biglietti
in PROD con il team del cliente: test dall'opportunità al biglietto, reminder
configurabili (fino a 15) e template."_

🟢 **The reminder contract held up under demonstration.** The cadence rules this
record already carried from 9 November —
[the ticket confirmation request flow](../flows/The%20ticket%20confirmation%20request%20flow.md):
up to **15** mails, an empty next Wait Interval drops the contact, **Rinuncia**
stops the chase — were shown working rather than described. **First time the
documented design has been confirmed by observation rather than by its author.**

## 🟡 Severity drops to medium. Why it is not closed

- 🔴 **No artefact this account can open proves it.** The recording link in the
  mail (`1Z-6f81AO_8cm3yqgDQI7--oDx-GNIaec`) returns **_"Requested entity was not
  found"_** from Drive; the two *training* recordings are shared, the
  **end-to-end one is not**. There is no transcript and no Gemini notes for any of
  the three sessions. **The evidence is ROMI's own written account to the client —
  strong, but single-sourced and unverifiable from here.**
- ⚠ **It was one run, with one ticket.** Nothing states the volume, the edition,
  the product or the account, and nothing was verified in the org — this session
  is read-only on it.
- 🔴 **The run left records in production that nobody owns**, three days before a
  full data load →
  [OI-403](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md).
- 🔴 **The two defects on the same path are unchanged.** A live product is still
  unmapped from its edition
  ([OI-394](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md),
  now five days overdue) and both public lead flows still fail
  ([OI-399](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)).
- ⚠ **The scan at the door is still untested.** The chain demonstrated ends at the
  registration mail; check-in, QR validation and the no-show analytics the project
  is justified by were not part of it and remain unobserved.
- 🟢 Email dispatch is still allow-listed in production, and that gate comes off at
  adoption on **14 December**.

**What would close this risk:** an accessible recording or an org verification of
the 3 December run, plus one observed check-in.
