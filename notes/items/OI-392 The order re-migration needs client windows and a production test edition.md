---
id: OI-392
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Daniela Morgese, Fabrizio Paganelli, Anita Aga
org: both
raised: 2026-11-30
updated: 2026-12-10
depends_on: [OI-353, OI-387, OI-390, OI-394]
blocks: [go-live, fase-1-closure]
severity: gating
uncertain: the client has still supplied no slots. ROMI now has its own proposed window (8-11 December), agreed internally on 2 December and due to be put to Fabrizio Paganelli on 3 December - it is a ROMI proposal, not an agreed date, and the client has not seen it in writing. Whether the re-migration replaces or supplements the 13 November load, and how existing Salesforce records reconcile against it, is still not stated anywhere - the gap OI-387 opened
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: Slack D0B5QHS2T7H 2026-12-02 16:12:59-16:17:10 CET; meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md; Slack D0B5QHS2T7H 2026-11-30 12:58:18 CET; Slack C0B5T3RB4FM 2026-12-07 12:00 CET; Gmail thread 1a2404accb193dd6 2026-12-04 09:02:41Z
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

## 🔑 2026-12-03/04 - the plan was rejected, replaced, and put to the client in writing

**The 8-11 December proposal lasted seventeen hours.** Elena Spini, ROMI DM
`D0B5QHS2T7H`, **3 December 09:46:35 CET**:

> **_"bocciato, il nostro piano di migrazione"_**

⚠ **The message does not say who rejected it or in what forum.** Fabrizio
Paganelli's 3 December migration meeting is the obvious occasion, and the
replacement dates are the client's constraints, but **no invitation, recording,
notes document or mail for that meeting exists in any source this account can
reach** — the only artefact of it is this DM.

🟢 **The reason is given, and it dissolves the public-holiday problem**, 09:47:07:
_"hanno bisogno del 9 per chiudere"_. The client needs 9 December for its own
month-end close, so the data cannot be ready on the 8th — which was both a public
holiday and the old deadline.

### The replacement, as agreed in the DM

Written the same minute, **09:46:51**:

> _"**Entro il 10/12 ore 11-12 export da Fabrizio** · Entro l'11/12 termine la
> migrazione · **Obiettivo 14/12 LIVE**, se dovesse andare qualcosa storto 15/12"_

then pulled earlier at **09:51:39**: _"**Entro il 10/12 ore 10-11 export da
Fabrizio --- anticipiamo**"_.

### 🔑 What the client was actually sent

Elena Spini's mail `[ROMI-PIENISSIMO] - Pianificazione migrazione e next step`,
**4 December 09:02:41Z**, to Daniela Morgese, Sabatino Rinaldi, Fabrizio Paganelli,
Matteo Distaso and the amministrazione mailbox, cc Angelo Pastorelli, Aurel Mrruku
and Fabrizio Mastracci — _"se qualcosa non vi torna, rispondete a questa mail"_:

| Date | Commitment |
| --- | --- |
| **Thu 10/12** | the client sends the exports, _"idealmente entro le 11:00 e al massimo entro le 12:00 (salvo imprevisti)"_, in batches — _"prima account e anagrafiche, per ultimi gli ordini"_ |
| **Fri 11/12** | ROMI completes the import and fixes problems; **in the afternoon ROMI says whether the tutors can work in Salesforce from Monday** |
| **Mon 14/12** | **_"obiettivo go-live, tutti operativi su Salesforce"_** |
| **Piano B** | if something fails, the 14th is used to close and go-live moves to **Tue 15/12** |
| **Invoicing** | **frozen 10 and 11/12**, and the 14th as well under piano B |
| **Data** | the **full** export again, _"come fatto in precedenza"_ — so **not** a delta |

🟢 **This is the first migration plan the client has ever been given in writing**,
and it supersedes the 8 / 9-10 / 11 proposal recorded above entirely. 🟢 It also
settles the delta question against the delta: a full reload.

### 🔴 The fallback is void, and both of them said so before the mail went out

| Time (3/12 CET) | |
| --- | --- |
| 09:47:19 | _Aurel Mrruku:_ _"e se io non riesco ?"_ |
| 09:47:30 | _Elena Spini:_ _"se dovesse andare qualcosa storto 15/12"_ |
| **09:47:41** | _Aurel Mrruku:_ **_"il 15 non ci sono"_** |
| **09:47:51** | _Aurel Mrruku:_ **_"fino il 18"_** |
| 09:48:07 | _Elena Spini:_ _"dioooo è vero"_ |
| 09:52:28 | _Elena Spini:_ _"alle brutte sistemiamo il 14/12"_ · 09:52:31 _"che ci sei"_ |

🔴 **So the contingency for the 14th failing is the 14th**, and **15/12 went to the
client anyway in the 4 December mail** with no mitigation recorded anywhere.
Aurel Mrruku's leave of **15-18 December** was confirmed on this very exchange.

⚠ **The only slack anyone offered was withdrawn.** Aurel Mrruku, 09:52:54:
_"posso lavorare anche nel weekend se la vedo male **ma non dirlo per adesso**"_;
Elena Spini, 09:53:05: _"nono mai sia !!"_. **Recorded as a staffing fact, not as a
plan.**

### 🔴 Four working days, and two of them are not ROMI's

5-6 December weekend · **7 December** ROMI company-wide weekly planning cancelled
(Gianpaolo Motta, 3/12 12:04:55Z) · **8 December** Immacolata, a public holiday on
both sides · **9 December** the client's close, plus the new ticket meeting
([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md))
· **10 December** export · **11 December** migration due.

⚠ **A cross-project collision on go-live day:** a `[ROMI-LIFE365] - Update Interno`
was moved to **Monday 14 December 17:00-18:00** (invitation 4/12 15:57:44Z) — the
same day as _"obiettivo go-live, tutti operativi su Salesforce"_.

### 🔴 Still owed after this window

- **The client's acceptance.** The mail invited corrections and **no reply had
  arrived when this sweep ran** — though it was sent the same day, so this is not
  yet silence.
- **A mitigation for 15/12**, or a different fallback date.
- **The scope statement**, open since 25 November.
- 🔴 **[OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)
  backdating re-applied** before the 11 December load. Still unscheduled, and now
  four working days out.
- 🔴 **[OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)
  restored and the test edition retired or re-dated**, before a load whose orders
  resolve their edition by product and date.
- **A test bundle**, still never created or discussed.

## 🟢 2026-12-07 - who decided it, why the export is full, and who covers the fallback

**Three of the gaps the 4 December entry left open are answered, all by one source:
Elena Spini's weekly status in `#tproj-pienissimo`, 7 December 12:00 CET — the
first message in that channel in ten days.**

### 🟢 The 3 December migration meeting did happen, and it is named

> _"Nuova migrazione: **piano deciso il 3/12 con Fabrizio P. ed Elisa** e
> confermato via mail il 4/12."_

🔑 **So the _"bocciato"_ of 3 December 09:46:35 was not a rejection by an unknown
party — it was ROMI's 8-11/12 plan being replaced in a working session with
Fabrizio Paganelli and Elisa Migliano.** The standing question of five runs — *who
rejected it and where* — is answered: **the client's own two people, in the meeting
Fabrizio Paganelli had asked for.**

⚠ **Still no invitation, recording, notes or transcript for that meeting**, so what
else was said in it remains unknown. The word _"deciso"_ also reads as a joint
decision rather than a rejection, which is a softer account than _"bocciato"_; both
are Elena Spini's, four days apart. **Recorded as the same event described twice.**

### 🟢 Why the export is full and not a delta

> _"**Il delta non riescono a farlo**, quindi rimandano l'export completo e restano
> fermi con la fatturazione il 10 e l'11."_

🔑 **A client capability limit, not a preference.** The 4 December mail stated the
full export as a decision; this states the reason. It also means the invoicing
freeze on 10-11/12 is a *consequence* of that limit, not an independent choice —
and therefore not negotiable by changing the plan.

### 🟢 A mitigation for the 15/12 fallback exists, at last

> _"Migrazione senza margine: tutto dipende dall'export del 10/12, che il cliente
> ci promette salvo imprevisti e senza certezza sull'orario. **Se slitta si va al 15
> e Aurel non c'è per qualche giorno, ci sarei io.**"_

🟢 **ROMI has recorded the clash in writing and named a cover.** The 4 December
finding was that the void fallback went to the client with no mitigation; there is
now one, in ROMI's own weekly status, three days later.

🔴 **But weigh what the cover is.** Elena Spini is the project manager; the 10-11/12
import and the fault-fixing are Aurel Mrruku's named tasks in her own next-step
list (_"10 e 11/12 – Aurel – import e risoluzione dei problemi"_). ⚠ Nothing states
that she can run the load, and no second engineer is named — Anita Aga is on
another project and her own Pienissimo task is five days overdue
([OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md),
[OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)).
**It is presence cover, not capability cover.**

### 🔴 The client has still not answered

The migration mail of 4/12 09:02:41Z invited corrections — _"se qualcosa non vi
torna, rispondete a questa mail"_. **Three days and two working days later the
thread still carries one message.** The 7/12 recap mail is likewise unanswered, two
hours after sending. 🔴 **No inbound client mail of any kind — a seventeenth day.**
So every date in the plan remains ROMI's assertion, including the one the client's
own people helped set on 3 December.

### 🟡 And the estimate moved

Elena Spini's _stima giornate a finire_ went from **15** on 30 November to
**20 gg** — _"(con migrazione e scadenziario e note di credito)"_ — the first
upward revision since the PEC. See
[OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md).

## 🔑 2026-12-09 - the client's own project lead sets the date, and the Friday check is real

**For the first time the go-live date is spoken by Pienissimo rather than asserted by
ROMI.** Fabrizio Paganelli, on the 9 December call, first-hand:

> _"Domani, domani mattina … Poi dopo **se riusciamo lunedì 14 siamo live, sennò
> martedì 15**."_
>
> _Elena Spini:_ _"Esatto. Ci sentiamo comunque **prima venerdì** per aggiornamenti
> della situazione."_

🟢 **Three things this settles.**

1. 🟢 **14/12 with a 15/12 fallback is now a shared date**, stated by the client side
   and agreed in the room, not a ROMI proposal in a mail nobody answered. The
   nineteen-day inbound silence is unchanged — but this is better than a written
   reply: it is the client's own words on a recording.
2. 🟢 **The 11 December check-in exists and has a purpose** — _"aggiornarsi venerdì
   sullo stato della migrazione prima del go-live"_, carried in the Gemini notes as a
   group action. The gap this item carried between "load runs 11/12" and "live 14/12"
   now has a gate in it.
3. 🟢 **The data is still the dependency, and the client owns it.** Fabrizio Paganelli
   committed to _"contattare telefonicamente il team tecnico il giorno seguente per
   aggiornare sull'avanzamento della compilazione delle tabelle necessarie alla
   migrazione dei dati"_ — i.e. a phone call on **10 December**, the day the export
   was due. ⚠ **A phone call leaves no record**, and the export had not arrived by the
   close of this window.

### 🔴 The fallback still lands inside the leave, and now it is on the record

Aurel Mrruku said it on the call himself, in front of the client:

> _"io **dal 15 al 18 non c'**[i sono]"_

and the group's answer, per the Gemini summary, was that _"la presenza fino al 14
garantirà il supporto necessario per la gestione di eventuali criticità"_.

🔴 **So the 15/12 fallback is accepted in the knowledge that the named engineer is
away from that exact day.** The cover Elena Spini offered on 7 December —
_"ci sarei io"_ — remains presence cover, not capability cover; nothing on this call
named a second engineer, and the import is still Aurel Mrruku's task.

⚠ **Gemini renders every one of these dates as January** (_"lunedì 14 o martedì 15
gennaio"_, _"assenza dal 15 al 18 gennaio"_). **The transcript says no month at all**
and the days match December exactly — 14 December 2026 is a Monday, 15 a Tuesday —
so the month is a Gemini inference and is **not** evidence of a slip to January. The
raw transcript governs.

## 2026-12-10 - 🟢 the export arrived and the load ran, on the day the client named

The 10 December export the project had been chasing **by telephone** landed: accounts
at 08:21:25Z, the orders at 10:30:06Z and a corrected `rev_01` at 16:33:41Z. Both
loads went into production the same day — **48 new companies, 10 updated, 177 orders**
with their lines, tranches and tickets →
[OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md).

🟢 **The 10/12 leg of the client's own plan — exports 10/12, migration 11/12, live
14/12 with 15/12 as fallback — was met**, and it is the first commitment in this
record that the client has delivered on time since the PEC.

🔴 **Two of the four registries did not land**: the referenti mail carries no
attachment and the locali list is unloaded →
[OI-416](OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md).
**One day remains for both.**

🔴 **Three things were left behind in production to make the load possible** — the
Account/Lead/Contact creation flows were switched off and the standard duplicate rules
were ordered lowered, with no restoration owner
([OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)),
and six customers now exist twice by the client's own ruling
([OI-408](OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md)).

⚠ **Still no written client acceptance of 14-15 December.** The dates remain as said
out loud on 9 December. ⚠ The production **test edition** this item asks about was not
discussed, except that Elena Spini **deactivated its campaign** as a precaution
(OI-411).
