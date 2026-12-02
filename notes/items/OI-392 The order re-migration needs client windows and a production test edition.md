---
id: OI-392
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Daniela Morgese, Fabrizio Paganelli, Anita Aga
org: both
raised: 2026-11-30
updated: 2026-12-02
depends_on: [OI-353, OI-387, OI-390]
blocks: [go-live, fase-1-closure]
severity: gating
uncertain: the client has still supplied no slots. ROMI now has its own proposed window (8-11 December), agreed internally on 2 December and due to be put to Fabrizio Paganelli on 3 December - it is a ROMI proposal, not an agreed date, and the client has not seen it in writing. Whether the re-migration replaces or supplements the 13 November load, and how existing Salesforce records reconcile against it, is still not stated anywhere - the gap OI-387 opened
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: Slack D0B5QHS2T7H 2026-12-02 16:12:59-16:17:10 CET; meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md; Slack D0B5QHS2T7H 2026-11-30 12:58:18 CET
---

# OI-392 - The order re-migration needs client windows and a production test edition

**Fabrizio Paganelli's request of 25 November finally has a shape: it is a repeat
of the ORDER migration, run so that tickets for already-held events get created
as a side effect. ROMI told the client so in writing on 30 November and asked for
the dates on which it may run. Elena Spini's own summary of where the project now
stands is "adesso dobbiamo solo gestire il tema migrazione" — and it is waiting on
the client.**

## What it is

From Elena Spini's recap mail to the client, **30/11 17:03:12Z**:

> _"**Migrazione**: ricreeremo i biglietti degli eventi passati con la stessa
> modalita usata per gli altri eventi, ripetendo la migrazione degli ordini. Per
> pianificarla vi chiediamo di indicarci le date in cui possiamo farla senza
> interferire con le vostre attivita."_

🔑 **It is ticket creation, not ticket migration**, and Aurel Mrruku insisted that
distinction reach the client: _"Ma non mettere la parola migrazione dei biglietti,
**creazione dei biglietti**"_. Tickets generate automatically when the orders
load, which is how the earlier events were handled.

## What the client was told cannot come across

> _"Precisiamo che non potremo migrare i dati su partecipanti e/o check-in perche
> hanno identificativi diversi fra i sistemi."_

⚠ **Fabrizio Paganelli had assumed the opposite** — _"io l'avevo dato per assodato,
se fosse possibile farlo direttamente con la migrazione"_ — so this is a
correction delivered in writing the same day, and it is the one point in the recap
most likely to be contested. See
[OI-361](OI-361%20Pienissimo%20Live%20attendance%20cannot%20be%20recorded%20in%20Salesforce.md).

Technical reason, from the internal call: no ticket identifier and no participants
exist in the source, only the order id and the account id — and _"sui contatti ne
abbiamo una valanga di contatti che non sono corretti"_.

## The client's calendar, as given on the call

Daniela Morgese undertook to supply the windows — _"vi do degli slot che sono
momenti in cui non dovrebbero succedere casistiche di questo tipo"_ — and sketched
them:

| When | What |
| --- | --- |
| **now → 15 December** | _"abbiamo un attimo di respiro"_ — no events |
| **15 December** | a _diretta_; a promo is likely from Giuliano Lanzetti — _"non so se Giuliano si inventa qualcosa in termini di promo, ma si inventa sicuro"_ |
| **16 Dec → mid January** | no events |
| **18-20 or 19-21 January** | the **Academy** — _"sicuramente si potrebbe rimuovere l'ordine"_. ⚠ Dates stated both ways → [OI-391](OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md) |

🔴 **No slot had actually been supplied when this sweep ran.** Elena Spini, in the
DM at 12:58:18 CET: _"adesso dobbiamo solo gestire il tema migrazione (ovviamente
quando ci daranno l'ok)"_.

## 🟢 ROMI may create a test edition and bundle in production

Elena Spini needed real products to run the marketing flow test in production, and
got explicit permission:

> _Fabrizio Paganelli:_ **"Createla voi. Createla voi. Un'edizione test, un bundle
> test. Fate tutto quello che vi serve, pero tutti i prodotti [esistono]."**
>
> _Aurel Mrruku:_ _"se volete fare un test in produzione, vi conviene creare
> un'edizione fasula che cade in questi giorni"_

⚠ Elena Spini noted the test products she had asked for by mail were never created
— _"l'avevo messo anche nella mail, pero ho visto che non sono stati creati"_.
Fabrizio Paganelli maintains everything was loaded for the previous go-live and
_"forse mancava creare un bundle"_. **Not reconciled.**

## Prerequisites nobody has scheduled

1. 🔴 **Event dates must be backdated again** for past events, or the flows fire
   during the load — Aurel Mrruku: _"tutti gli eventi passati dobbiamo cambiare
   anche la data dell'evento praticamente per non far partire i flussi"_. This is
   [OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md),
   whose restore is **still unscheduled** — now for a second reason.
2. 🔴 **The Disponibile defect will be reproduced at scale** unless it is fixed
   first — [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
3. **The fake-campaign technique is to be reused** — delete the Pienissimo Live
   campaign if it is in the way and recreate a fake one, as was done before.
4. ⚠ **The data has moved since 16 November** — Fabrizio Paganelli: _"dal 16 che
   dovevamo andare in live fino a oggi preventivi... aumentato, cambiato un po'
   tutto"_. Whatever was reconciled for the 13 November load no longer matches.

## Why this is gating

🔑 **Adoption now runs through it.** The sequence Elena Spini reported after the
call is **go live after the migration → then the scadenziario and credit notes as
the first release → then Fase 2** (_"ancora da capire cosa"_). The two scenarios
were declared non-blocking
([OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md),
[OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)), which
leaves **the migration as the one thing between the client and using the
platform** — and it is the client who has to name the date.

## 🔴 What is owed

- **The migration windows**, from Pienissimo. Promised on the call, requested in
  writing, not yet given.
- **A scope statement** — which objects and files, replace or supplement the 13
  November load, how existing Salesforce records reconcile. 🔴 **Open since 25
  November** ([OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)).
- **A new start date**, which by ROMI's own sequence comes after this.
- **The test edition and bundle**, created in production by ROMI, and confirmation
  that the product registry is complete.
- **Whether the client accepts that participants and check-ins cannot be migrated.**
- **An owner for the load itself**, given [OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).

## 🔴 2026-12-01 - no windows, and no reply to the mail that asked for them

**The migration windows have not arrived.** Elena Spini's recap mail of 30/11
17:03:12Z asked the client for them in writing; **no `@pienissimo.com` mail reached
this mailbox in the window** and the thread still holds **one message** — so the
request is unanswered an **eleventh** day of client silence, and a first day for
this specific ask.

🔴 **Nothing was built or prepared against it either**: no commit, no pull request,
no Drive document, and no mention in `#tproj-pienissimo`. The **test edition and
bundle** Fabrizio Paganelli authorised ROMI to create in production
(_"Createla voi. Un'edizione test, un bundle test."_) has **no record of being
created**, and the production defect the load will reproduce
([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md))
is **still unanswered**. ⚠ Since adoption runs through this migration, every day
without a window is a day added to the start date that does not exist
([OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)).


## 🔑 2026-12-02 - ROMI has a window at last, and the client asked for the meeting

**The client moved first.** Elena Spini, ROMI DM `D0B5QHS2T7H` **16:12:59 CET**:

> _"**Fabrizio mi ha chiesto meeting domani per il tema migrazione**, vuoi
> partecipare / dirgli qualcosa in particolare? perchè se no me la vedo io"_

🔑 So the 3 December agenda now carries a **migration meeting requested by Fabrizio
Paganelli** — the first client-initiated movement on this item since the 25
November request itself.

### The proposal, written and agreed internally

Elena Spini, **16:13:35 CET**:

| | |
| --- | --- |
| **Dati pronti** | **8 December** |
| **Fermo** (client freeze) | **9-10 December** |
| **Attivi** | **from 11 December** |

> _Elena Spini 16:13:59:_ _"**se fosse in grado di fare il delta meglio**
> altrimenti come l'ultima volta"_
>
> _Aurel Mrruku 16:14:44:_ _"se non vuoi spendere altre ore su pienissimo fai te"_ ·
> _16:14:50:_ _"altrimenti posso partecipare"_
>
> _Elena Spini 16:16:17:_ _"se ti torna la proposta vado anche solo io"_
>
> _Aurel Mrruku 16:17:10:_ **"si mi torna"**

→ **Elena Spini goes to the client meeting alone, with Aurel Mrruku's agreement.**

### What [the 2 December internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md) added

- 🔑 **The sequence is fixed:** _"Facciamo i test di marketing. **Dopo i test di
  marketing definiamo queste date.**"_ The 3 December marketing demo comes first,
  the migration dates after it.
- **Duration:** _"Due massimo massimo tre giorni. Se non abbiamo problemi sui dati
  che ci passano"_; with a delta, _"posso finire anche in un giorno"_.
- **The data deadline is the binding constraint:** _"Secondo te in quanto tempo mi
  danno i dati? Perché **se io non ho i dati pronti l'otto non posso partire il
  9**. Sentiti con lui se riescono a darmi i dati entro 8"_.
- ⚠ **Delta is doubted.** Elena Spini: _"la cosa del Delta anche tu mi avevi detto
  sì e poi se ha modificato qualcosa dell'account… non penso, però vediamo"_. Aurel
  Mrruku: _"sugli ordini più che sugli account, perché account lo prendono di
  notte, gli ordini un po' più…"_. The fallback is a full reload, _"come l'ultima
  volta"_.
- 🔴 **It is the third run.** Aurel Mrruku: _"**È la terza volta che spendo 2-3
  giorni sulla migrazione.**"_
- 🔴 **Preparation is owed by ROMI too:** _"Va benissimo, però **mi devo preparare i
  dati**, Elena."_

### 🔴 The calendar around it is tight and partly closed

| Date | Constraint |
| --- | --- |
| **Mon 7 Dec** | both Aurel Mrruku and Elena Spini working |
| 🔴 **Tue 8 Dec** | **public holiday on both sides** (Immacolata) — established on the call — and it is the day the client data is due |
| **9-11 Dec** | the proposed window |
| **12-14 Dec** | Aurel Mrruku's buffer — _"io c'ho 12, 13 e 14. Se qualcosa va male il 14"_ |
| 🔴 **15-18 Dec** | **Aurel Mrruku on leave** (corrected on this call from "the week before Christmas"; the 18th uncertain, company party) |

⚠ Elena Spini's first instinct was **9-10-11** so the client would be live sooner;
Aurel Mrruku countered with **10-11** to keep a weekend in front of him. The
proposal sent to the DM is the **8 / 9-10 / 11** version.

## 🟢 The test edition exists now - and it cost 40 minutes

The test edition Fabrizio Paganelli authorised (_"Createla voi"_) was **built on 2
December**, in production, on the call. 🔴 It took most of the hour, because the
edition mapping refuses a product already on an active edition in the same dates
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)),
and it required unmapping a live product that **still has to be put back**
([OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)).
⚠ **A test bundle was not created** and was not discussed.

⚠ **Nobody asked whether the same overlap rule will block the re-migration**, which
loads orders that resolve their edition by product and date.

## 🔴 Still owed, after this window

- **The client's acceptance of 8-11 December.** It is a ROMI proposal, agreed
  between two ROMI people in a DM. The client has not seen it.
- **A commitment that the data arrives by 8 December** — a public holiday.
- **The scope statement**, still open since 25 November
  ([OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)).
- 🔴 **[OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)
  fixed before the load, not after.** Its remedy is now known — a script setting
  past-edition assets to `Utilizzato` — and it is explicitly a *post-event*
  cleanup, so a load on 9 December creates more of them with the cleanup still
  unwritten.
- 🔴 **[OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)
  backdating re-applied** before the load. Unscheduled.
- **A new start date**, which by ROMI's own sequence follows this.
