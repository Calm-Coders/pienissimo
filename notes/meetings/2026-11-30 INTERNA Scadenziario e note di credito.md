---
id: meeting-2026-11-30-interna-scadenziario
type: meeting
status: resolved
owner: Elena Spini
with: Aurel Mrruku
org: ROMI
raised: 2026-11-30
updated: 2026-11-30
depends_on: [OI-384, OI-387, OI-388, OI-389]
blocks: []
source: meetings/2026-11-30-interna-scadenziario-e-note-di-credito-transcript.it.md
also_source: Drive transcript 1p1peY2i4_L37WTcyxYsN-m_QItDHaPnUWDTdT44O3kw; Slack D0B5QHS2T7H 2026-11-30 11:31-16:48 CET
---

# 2026-11-30 INTERNA Scadenziario e note di credito

**The hour after the client call. Two people, 27m57s, and it produced the two
things the client call did not: a technical design and an estimate. 🔑 The number
is 15 days and the date is 10 January. 🔴 It also produced, on the record, the
resourcing collision the project has been circling for a week — the only
developer named for the work starts on another project tomorrow, and the technical
lead has four others.**

| | |
| --- | --- |
| Invitation | `PINEISSIMO - Interna`, **30/11 11:30-12:15 CET** (Europe/Rome), Google Meet, link posted to the DM at 11:31:25 CET |
| Duration | **00:27:57** |
| Record | Google Meet transcript, Drive `1p1peY2i4_L37WTcyxYsN-m_QItDHaPnUWDTdT44O3kw`, created 30/11 11:08:46Z, owned by Elena Spini |
| 🔴 Fathom | **nothing** |
| 🔴 Gemini notes | **none mailed** |

## Attendees

- [Elena Spini](../people/Elena%20Spini%20-%20project%20manager%20ROMI.md) (ROMI) — project manager
- [Aurel Mrruku](../people/Aurel%20Mrruku%20-%20technical%20lead%20ROMI.md) (ROMI) — technical lead, **on leave that day** (Albanian public holiday) and working anyway

⚠ Speaker labels in this transcript are clean — two participants, no shared
connections. The opening line _"Ciao Leon"_ is a mis-transcription.

## 🔑 The estimate, and the date

> _Aurel Mrruku:_ **"di sicuro due settimane di lavoro solo per
> l'implementazione, di sicuro, e fai anche 3 giorni, 2-3 giorni migrazione, test
> con loro, eccetera, stiamo parlando di 15 giorni di lavoro con la migrazione e
> deploy"**
>
> _Elena Spini:_ _"Come l'avevamo gia detto, in realta noi avevamo detto 13-15
> giorni"_
>
> _Aurel Mrruku:_ **"facciamo entro il 10 di gennaio finiamo tutto... diciamo il
> 10 di gennaio"**

- **15 working days**, implementation plus migration, testing with the client and
  deploy — consistent with the 13-15 days ROMI had already estimated.
- 🔴 **Elena Spini pushed for before Christmas and was refused:** _"Io speravo prima
  di Natale, sinceramente"_ → _"Ma come faccio prima di Natale? Ti sto dicendo che
  ho altri quattro progetti in cui sto lavorando."_
- ⚠ Elena Spini floated **20 January** (_"se sono 15 giorni... 20 di gennaio cosi e
  solo due mesi"_); Aurel Mrruku held at the 10th. ⚠ She also noted the 10th is a
  Sunday (_"il 10 che sarebbe la domenica 11"_). **The agreed date is "entro il 10
  di gennaio"; the working day is the 11th.**
- 🔴 **Aurel Mrruku is on leave 20-26 December** — he says _"dal 20 al 26"_ then
  corrects to _"dal 21 che lunedi"_. ⚠ **The exact dates are uncertain.**
- 🔑 Three hours later Elena Spini put the consequence in the DM: _"questa storia di
  scadenziario e note di credito andranno live dopo (quindi **potra anche essere
  Gennaio**)"_, after a phone call with Angelo Pastorelli.

## 🔴 The resourcing collision, stated plainly

> _Aurel Mrruku:_ _"lascio a Anna, se vi va bene, a fare la maggior parte del
> lavoro, **ma io ho anche altri progetti**"_ · _"**anche Ana e su un altro
> progetto** e non c'e altro perche si e licenziato una persona anche da parte mia,
> m'ha messo un po' in difficolta"_

🔑 **"Ana" is [Anita Aga](../people/Anita%20Aga%20-%20Salesforce%20developer%20ROMI.md)**,
and Aurel Mrruku is assigning her the bulk of the scadenziario and credit-note
build — **on the morning of the day before she starts on another project**
([OI-384](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md):
_"poi dal 1 inizia lei"_). The two plans are incompatible and nothing reconciles
them.

- Aurel Mrruku names his own escalation path: _"se volete che mi dedico solo a
  questo, basta che parlate con gli altri PM, con Alessandro e con Davide Losco"_,
  and doubts it will be welcome — _"non penso che Davide sara contento"_.
- His other commitments, as he lists them: VISION, _via Fratelli Lombardi_ (where
  Anita Aga is), IUAD and Life365. ⚠ Other projects, named here only to establish
  the load; **not** this project's business.
- ⚠ A departing colleague on another project is named in the transcript.
  **Deliberately not recorded here** — other-project staffing, personal to them.
- 🔑 Aurel Mrruku's own statement of when work starts: _"Siamo l'1 di dicembre,
  domani, dopodomani iniziamo noi."_

## Technical design — beyond what the client was told

### Scadenziario → [OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)

- 🔑 **Implemented as a trigger on the invoice/scadenza, not per instalment.** _"Io
  per me non ha importanza se e una rata o e un pagamento... scadenza della
  fattura, per essere preciso."_ The condition is deliberately coarse: **previous
  state was paid, new state is anything else** — _"basta che sia diverso da pagata,
  io gli mando una notifica"_.
- 🔑 **The "in sospeso" indicator is a new VALUE on the existing order status field,
  not a new flag.** _"che flag? ce l'ho gia lo stato dell'ordine, stato mexal lo
  chiamo. Aggiungo un altro valore la."_ Elena Spini's label for it: _"Stato ordine
  mexal — in sospeso"_.
- 🔑 **Three levels update, not two.** Elena Spini tried to reduce it to asset and
  order; Aurel Mrruku held that the **order line** must change too, because one
  invoice spans several lines and several assets — _"devi per forza cambiare lo
  stato della riga, perche non e piu pagato"_. **Asset → order line → order.**
- 🔴 _"non mi hanno dato risposta riguardo a fatturato e incassato"_ — the
  distinction Aurel Mrruku raised twice with the client is **still unanswered**.

### Note di credito → [OI-389](../items/OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)

- **A credit-note object linked to the order**, with order lines assignable to it,
  probably via an **LWC** that turns selected order lines into credit-note lines
  carrying quantity, product and price.
- ⚠ **One credit note per order** — _"dobbiamo dare la possibilita di creare solo
  una nota di credito per ordine"_. 🔴 **This constraint appears nowhere in the
  recap mail sent to the client**, and the client asserted that partial reversals
  exist. **It needs checking before it is built.**
- **Irreversibility and the pop-up:** once lines are on the credit note they cannot
  be changed — _"poi non li puoi cambiare piu quei record"_ — so a confirmation
  pop-up precedes the commit. Elena Spini: _"Sei sicuro di annullare"_.
- 🔑 **The `ordine incassato` rule gains an exception:** _"quando almeno una riga
  dell'ordine e incassato e tutte le righe dell'ordine sono incassato **o** nota di
  credito"_. Aurel Mrruku's assessment: _"di sicuro ci scappa qualche bug qua...
  sono 100 condizioni dietro, quindi devo stare molto attento"_.
- ⚠ **The flag loses the word "upgrade".** Aurel Mrruku objected that it is not
  always an upgrade; Elena Spini reported the client insisting it always is, then
  settled it herself: _"facciamo solo flag Nota di credito senza upgrade e togliamo
  la testa al toro"_. 🔴 **This contradicts the recap mail sent to the client five
  hours later**, which names the flag _"Upgrade/da nota di credito (nome da
  definire)"_, and both contradict Daniela Morgese's request for a
  categoria/sottocategoria.
- ⚠ **Who issues credit notes was undefined in the client call** — _"Non abbiamo
  definito chi deve fare queste note di credito"_ — and Elena Spini filled it in
  herself: _"ne fai a Fabrizio perche e lui che fa sta roba"_
  ([Fabrizio Paganelli](../people/Fabrizio%20Paganelli%20-%20Pienissimo%20product%20and%20registry.md)).
  🔴 **An attribution by inference, not a client decision.** The recap mail says
  only _"in carico all'amministrazione"_.

### Past events and the migration → [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)

- 🔑 **It is ticket CREATION, not ticket migration**, and Aurel Mrruku insisted the
  distinction reach the client mail: _"Ma non mettere la parola migrazione dei
  biglietti, **creazione dei biglietti**"_. Tickets generate automatically when the
  orders are loaded.
- 🔑 **Event dates must be changed again for past events** _"per non far partire i
  flussi"_ → [OI-353](../items/OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md).
- **The fake-campaign technique is reused:** delete the Pienissimo Live campaign if
  it is in the way and recreate a fake one, as was done before with _"quelle
  campagne fake che ha fatto Fabrizio"_.
- 🔴 **Participants and check-ins cannot come across** — no ticket identifier, no
  participants, and _"sui contatti ne abbiamo una valanga di contatti che non sono
  corretti"_. Only the order id and the account id exist. Elena Spini's reaction:
  _"Mamma mia che palle"_, and she undertook to write it into the recap mail — which
  she did.

## 🔴 A production defect raised in the DM the same afternoon

At **16:46:51-16:47:54 CET**, in the same DM, Elena Spini reported a finding from
production that nothing in either call anticipates:

> _"ho un grosso dubbio esistenziale sul tema **asset creati dalla migrazione che
> fanno riferimento ad edizioni passate**"_ · _"tipo questo asset di PROD >> [link]"_
> · _"rimane **"erroneamente" in DISPONIBILE**"_

→ [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
🔴 **Aurel Mrruku did not reply in any source read in this sweep.** She linked one
example Asset record in Pienissimo Prod; the record reference is deliberately not
copied into these notes.

## Next steps, as recorded

- Aurel Mrruku: work starts **1-2 December**; everything finished **by 10 January**.
- Elena Spini, in the DM at 12:58-12:59 CET: _"adesso dobbiamo solo gestire il tema
  migrazione (ovviamente quando ci daranno l'ok)"_ and the sequence **go live after
  the migration → first release is scadenziario and note di credito → then Fase 2
  (ancora da capire cosa)**.
- 🔴 Elena Spini was waiting on a call from Angelo Pastorelli to fix the day count:
  _"sicuramente mi chiamera Angelo, quindi devo uscire con la numerica"_. The call
  happened at ~12:57; **what number she gave him is not recorded anywhere.**
