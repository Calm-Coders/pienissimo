---
id: OI-388
type: open-item
status: in-progress
owner: Aurel Mrruku
with: Anita Aga, Elena Spini, Fabrizio Paganelli, Daniela Morgese
org: both
raised: 2026-11-30
updated: 2026-12-10
depends_on: [OI-380, OI-387]
blocks: [fase-1-closure]
severity: high
uncertain: the 10 January completion date and the 15-day estimate are Aurel Mrruku's own figures given in a two-person internal call and are not confirmed by Angelo Pastorelli, who was to be told a number the same afternoon; what that number was is not recorded. The distinction between fatturato and incassato was asked of the client twice and never answered. No requirement id exists for any of this
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md; Slack C0B5T3RB4FM 2026-12-07 12:00 CET
---

# OI-388 - The scadenziario reverse flow is agreed and unbuilt

**The forward path is live: Mexal marks an invoice paid, the asset goes from
Ordinato to Disponibile, the ticket flow runs. The reverse path does not exist.
On 30 November the client validated what it should do, ROMI confirmed it in
writing the same evening, and it is now the first half of a release estimated at
15 days and promised "entro il 10 di gennaio".**

## What was agreed

Validated on the [30/11 client call](../meetings/2026-11-30%20Next%20step%20-%20scadenziario%20e%20note%20di%20credito.md)
and put to the client in writing in Elena Spini's recap mail of **30/11
17:03:12Z**.

| # | Rule | Source |
| --- | --- | --- |
| 1 | When an invoice payment state moves **from paid to any earlier state, blank included**, the asset returns from **Disponibile** to **Ordinato** | recap mail; call |
| 2 | **The opportunity does not move.** It stays Chiusa Vinta, which it becomes on the **first** paid instalment | [the decision](../decisions/Decision%20-%20the%20opportunity%20does%20not%20roll%20back%20when%20a%20payment%20reverses.md) |
| 3 | Instead, every such change raises **a notification and a task to the commercial who handled the opportunity** | call; recap mail |
| 4 | The order carries an **"in sospeso" indicator visible in the header**, which clears when the correct payment arrives | recap mail |
| 5 | **No control on tickets already named or sent.** The QR code stays valid and check-in does not verify asset state | recap mail; call |

## How it is to be built

From the [internal call](../meetings/2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md)
an hour later — detail that is **not** in the client mail:

- **A trigger on the invoice/scadenza**, not on the instalment. The condition is
  deliberately coarse: previous state paid, new state anything else.
- The indicator is **a new value on the existing order status field** (_"stato
  mexal"_), not a new field.
- **Three records update, not two** — **asset → order line → order**. Elena Spini
  tried to drop the order line; Aurel Mrruku held that one invoice spans several
  lines and several assets.
- 🔴 **No ticket may ever be Disponibile on a credit-noted order line** — credit
  notes arrive from Mexal carrying a paid flag, so this path must be bypassed for
  them. See [OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md).

## The two realities that trigger it

Both from Fabrizio Paganelli, on the call:

1. **A mis-registered collection**, noticed a day or two later. _"e soggetta
   all'errore umano, pero e capitato veramente poco"_ — and reconciliation is
   continuous.
2. **The monthly RID/RiBa run on the 20th**, which sets instalments to `E`;
   a bounce at month end then removes `E`/`P`, or the state returns to blank where
   payment was due by transfer.

## 🔴 Why the hard case was ruled out, and by whom

The scenario ROMI raised — asset reverted after the QR code has gone out and been
named — was refused as a non-event by **Daniela Morgese**:

> **"non e che una casistica succede raramente, non succede proprio, cioe non
> diciamo cose che non hanno senso... e inutile che noi mettiamo 1 2 3 4 e vari
> eventuali a investire tempo ed energia"**

Her reasons: under-date payments are transfers or cards, and RiBa blocks carry at
least 10-15 days of margin before the event, so reconciliation always catches it
first. Angelo Pastorelli agreed on cost grounds — _"sono cose che capitano tre
volte all'anno"_. Fabrizio Paganelli: _"fare le regole sulle eccezioni fai
fatica"_.

⚠ **This is a deliberate, client-owned acceptance of residual risk**, not an
oversight. If check-in is ever to verify asset state, the check-in app must call
Salesforce, and the recap mail says so: _"oggi e fuori perimetro"_.

## Timing

- **15 working days** for both this and [OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)
  together, including migration, client testing and deploy.
- **"entro il 10 di gennaio"** (Aurel Mrruku). ⚠ The 10th is a Sunday; the working
  day is the 11th.
- Work to start **1-2 December**. 🔴 Aurel Mrruku is on leave around **20-26
  December** (exact dates uncertain).
- 🔑 **It does not gate adoption.** Daniela Morgese: _"per questi due casi non e
  bloccante... io andrei avanti"_. The sequence is go live after the migration,
  then this as the first release.

## 🔴 What is owed

- **A build owner who is actually available.** Aurel Mrruku assigned _"la maggior
  parte del lavoro"_ to Anita Aga on the morning before she starts on another
  project ([OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)).
  **The two plans are incompatible.**
- **The number Elena Spini gave Angelo Pastorelli** on the ~12:57 call, and whether
  he accepted 10 January.
- **An answer on `fatturato` versus `incassato`** — asked twice, never given.
- **A requirement id.** This is a client-agreed scenario confirmed in writing with
  **no entry in the register, which stays v1.6**, and no acceptance criteria.
- **Confirmation that the client accepts the recap mail.** It invites corrections
  — _"se qualcosa non vi torna, rispondete a questa mail"_ — and no reply existed
  when this sweep ran.


## 🟢 2026-12-02 - the client side accepted a date, and it is "meta gennaio"

**The question this item carried as uncertain — whether Angelo Pastorelli accepted
the estimate at all — is answered, second-hand, in the last six minutes of
[the 2 December internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md).**

> _Elena Spini:_ _"mi ha scritto **Angelo**, ha parlato con **Daniela** Aurel.
> **Abbiamo l'ok per fare quello che abbiamo detto**, quindi scadenziario, bla bla
> bla bla, per **metà gennaio**, idealmente."_
>
> _Aurel Mrruku:_ _"è fattibile per metà gennaio."_
>
> _Elena Spini:_ _"Sì, è **confermato anche da Daniela**, gli va bene averlo per
> metà di gennaio."_

### What it changes

1. 🟢 **Two client-side names are now attached to the schedule** — Angelo Pastorelli
   and Daniela Morgese — where before there was only ROMI's own 15-day figure.
2. 🟡 **The date loosened.** The 30 November internal call said _"entro il **10** di
   gennaio"_; what came back is _"**metà** gennaio, idealmente"_. Both readings now
   exist in the record, four days apart, and ⚠ **nothing says whether ROMI offered
   the looser date or the client granted it.** Later evidence wins, so **mid-January
   is the current date** — but the 10 January figure is what the estimate was built
   on and what the Fase 2 deck is inconsistent with.
3. 🔴 **"Quello che abbiamo detto" is not defined in writing anywhere the client has
   seen.** The acceptance refers back to Elena Spini's recap mail of 30/11, which
   the client has still not answered, and to a design that exists only in notes.

⚠ **The whole finding is Elena Spini's account of a message and a telephone
conversation.** Angelo Pastorelli's message is in no source this account can reach;
no mail or Slack message in the window carries either confirmation. The word
_"idealmente"_ is hers.

## 🟡 Development is cleared to start, and has not started

> _Aurel Mrruku:_ **"E posso iniziare con Anita a fare quello che … ci serve da
> portare per metà gennaio."**

He asked twice earlier in the same call (_"Io devo posso iniziare con gli
sviluppi?"_) and was deferred both times. ⚠ Elena Spini's assent is in overlapping
speech and cannot be read cleanly off the transcript. See
[OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).

🔴 **What he asked for first does not exist yet** — an internal planning pass to
fix dates, then dates agreed with the client:

> _"dobbiamo mettere delle date anche con loro perché **se io sviluppo e finisco il
> 24 e loro non ci sono fino al 7 di gennaio**"_ · _"entro questa data c'ho questa
> cosa, lo testiamo insieme a loro e poi parto in produzione perché **non voglio
> fare i test direttamente in produzione**"_ · _"Così io ti posso dire entro 10
> giorni hai la prima parte, dopo a inizio gennaio c'è la seconda parte"_

Elena Spini's plan: fold the proposal into the 3 December migration conversation
with Fabrizio Paganelli and then _"lo scriviamo per mail"_. 🔴 **Neither the
internal planning call nor the mail is scheduled**, and 🔴 **Aurel Mrruku is away
15-18 December**, inside the two-part plan he described.

🔴 **Still no requirement id, no acceptance criteria and no entry in either prose
document** — now with a client-confirmed delivery date attached. The register stays
**v1.6**.

## 🟢 2026-12-04 - mid-January is now in writing to the client

**The commitment moved from second-hand report to client-facing text.** Elena
Spini's mail of **4 December 09:02:41Z**, under _SCADENZIARIO E NOTE DI CREDITO_:

> _"Iniziamo a lavorare su quanto concordato (vedi recap del 30/11); per eventuali
> dubbi ci sentiamo. **Idealmente avrete questa parte da metà gennaio come
> condiviso.**"_

🟢 **Two things change.** The date no longer rests on Elena Spini relaying Angelo
Pastorelli relaying Daniela Morgese — it is in a mail the client can hold ROMI to.
And _"iniziamo a lavorare"_ is the first statement that the build has started.

⚠ **"Idealmente" survives into the client-facing text**, so what the client has is
still a soft date. And it continues to loosen the 30 November internal position of
_"entro il 10 di gennaio"_, which nothing has formally superseded — the Fase 2 deck
and the fifteen-day estimate are still built on the 10th
([OI-386](OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)).

🔴 **Still no requirement id, no acceptance criteria and no entry in either prose
document** — now for a **fourth** consecutive sweep, against a date the client has
in writing. 🔴 **And no code**: this window produced one human commit, on the
Campaign record type, not on this.

⚠ **The fifteen days land in a calendar that has lost most of December**: the
migration takes 10-11 December, go-live is the 14th, and Aurel Mrruku is on leave
15-18 December
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

## 🟡 2026-12-07 - the estimate rose from 15 days to 20, and still no code

Elena Spini's weekly status in `#tproj-pienissimo`, **7 December 12:00 CET**:

> _":spiral_calendar_pad: **Stima giornate a finire: 20 gg** (con migrazione e
> scadenziario e note di credito)"_

🔑 **The first upward revision of the remaining estimate since the PEC** — 15 days
on 30 November, **20 days** on 7 December. ⚠ **It is not a like-for-like
comparison**: the 15 days were Aurel Mrruku's figure for the agreed scadenziario and
credit-note work, while the 20 explicitly bundle **the migration** in. So part of
the increase is scope relabelling rather than slippage, and **nothing states the
split.**

🟡 **The commitment to the client did not move with it.** The 4 December mail says
_"idealmente avrete questa parte da metà gennaio"_ and the status repeats
_"idealmente da metà gennaio"_ — so a 20-day estimate is being reported against an
unchanged mid-January date, with the migration and go-live consuming the days
between.

🔴 **Still no code and no requirement id, a fifth consecutive run.** The status
confirms the design is settled and client-validated (the reverse flow, the manual
credit notes, the task to the commercial, _"in sospeso"_ on the order) — all of it
already in this note from 30 November — and repeats that neither blocks adoption:
_"non bloccano l'uso della piattaforma, il cliente può partire anche prima che lo
sviluppo sia finito"_.

⚠ **And the calendar lost more of December.** Go-live is **14/12**, the import is
**10-11/12**, Aurel Mrruku is on leave **15-18/12**, and he is the named owner of
both the import and this build. Nothing has been scheduled against the 20 days.

## 2026-12-10 - 🟢 it is built, and it is unmerged

Anita Aga committed `fe45c67` at **16:37:24Z** on branch `ReversePaymentAutomation`
— _"Payment reverse automation logic"_, 14 files, the first code this item has ever
had. Full inventory in
[OI-415](OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md).

**What the design turned out to be**, read from source:

- `OrderItem.Pagamento_Stornato__c` is set when a line leaves `Paid`; it **survives
  further non-paid transitions** and clears only when payment returns, so an ordinary
  unpaid instalment never counts as a reversal;
- `Order.Pagamento_In_Sospeso__c` is a roll-up of all unresolved lines, written under
  a `FOR UPDATE` lock on the Order before the siblings are aggregated;
- **tickets go backwards** — `Disponibile`, and `Ordinato` with `Fattura_Pagata__c`
  true, return to `Ordinato` with `Fattura_Pagata__c` false — **across the whole
  tranche**, because a tranche releases its tickets together. Used and cancelled
  tickets are left alone;
- a `Payment Reversal` custom notification (_"Pagamento stornato"_), desktop and
  mobile, via `PaymentReversalAlertService`;
- grants added to the `Agente` and `Full_Permission` permission sets.

🔑 **This is the first code in the project that moves a ticket backwards**, which
[OI-331](OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md)
has recorded as impossible since 16 November.

🔴 **Nothing is merged, nothing is reviewed, and no requirement id covers it** — so a
new financial state machine has no acceptance criteria, four days before go-live, in
the same PR as the marketing metadata the client is waiting for. ⚠ The R1 date for
this work was **14 December**.
