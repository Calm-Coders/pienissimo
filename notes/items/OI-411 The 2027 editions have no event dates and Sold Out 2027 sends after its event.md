---
id: OI-411
type: open-item
status: open
owner: Fabrizio Paganelli
with: Aurel Mrruku, Elena Spini
org: both
raised: 2026-12-10
depends_on: [OI-407]
blocks: [OI-390, OI-391]
severity: high
updated: 2026-12-11
uncertain: the four editions are named in ROMI's mail to the client; the field values were read from production by Aurel Mrruku and Elena Spini and are not verified by this sweep. Whether deactivating a campaign suppresses the send is explicitly unknown - Elena Spini: "Spero ci sia un controllo sulla disattivazione"
source: Gmail thread 1a25f80d948d1692 2026-12-10 17:32:09Z
also_source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:52-00:58
---

# OI-411 - The 2027 editions have no event dates and Sold Out 2027 sends after its event

**The tickets created by the 10 December order load hang off four 2027 editions whose
dates cannot drive a dispatch: three have neither a start nor an end date, and the
fourth is set to send its tickets ten months after the event is over.**

## What ROMI told the client, 17:32:09Z

| Edition | Problem |
| ------- | ------- |
| Pienissimo LAB 2027 | no event start date, no event end date |
| Pienissimo Intensive 2027 | no event start date, no event end date |
| Pienissimo Live 2027 | no event start date, no event end date |
| Sold Out 2027 | ticket send date **31/12/2027**, after the event of **02/03/2027** |

> _"Le mail dei biglietti partono in base alla data invio e alla data di fine evento:
> vanno completate prima che i biglietti debbano essere inviati."_

⚠ **Unanswered at the close of this window.**

## 🔑 The dispatch rule, stated out loud

On the internal call, checking whether the load could fire a mass send, Aurel Mrruku
stated the condition the flow actually evaluates:

> _"lui controlla che la data invio biglietto sia minore della start date, quindi va
> nel periodo da data invio biglietto a start date"_ - and `start date` is
> **`Inizio evento`**.

🟢 **So a send date later than the event start never fires.** They checked the one
edition that mattered for the ~50 Academy case
([OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)):

> Elena Spini: _"Campagna Academy 2027 data invio biglietto 31/12/2027, quindi siamo
> a posto."_

## 🔴 Why this is an item and not a relief

1. 🔴 **The safety comes from a date nobody set on purpose.** The same far-future
   date that makes the load safe tonight is the one that makes dispatch impossible,
   and the client is expected to change it - Elena Spini: _"quando loro vogliono
   mandare i biglietti … aggiornano quella data e chi ha pagato rientra nel ciclo"_.
   **The moment that date moves, every paid ticket on that edition sends at once**,
   which is the failure mode already recorded in
   [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
2. 🔴 **Only one edition was checked.** Three 2027 editions have no dates at all, and
   the behaviour of the rule with a null `Inizio evento` is not stated anywhere.
3. ⚠ **A test edition was deactivated by hand as a precaution**, with the control
   itself in doubt - Elena Spini: _"disattivo la campagna di test per sicurezza …
   Spero ci sia un controllo sulla disattivazione"_. **Nobody verified that
   deactivating a campaign stops the send.**
4. ⚠ **`Data invio biglietto` is missing from the campaign page in production**
   ([OI-319](OI-319%20Data%20invio%20biglietto%20is%20missing%20from%20the%20campaign%20page%20in%20production.md)),
   so the field the whole safety argument rests on is not on screen for the client.

## 🔴 What is owed

- **The four editions' real dates**, from the client.
- **A stated behaviour for a null `Inizio evento`**, verified not assumed.
- **A verified answer on campaign deactivation.**
- **A controlled first send** rather than a date change by the client - this is the
  same remedy OI-390 has been waiting for since 30 November.

## 🟡 2026-12-11 - the client answered, and chose to leave it

Asked point by point in Aurel Mrruku's 10/12 18:32 mail, Fabrizio Paganelli replied in
red at **08:56:30Z on 11 December**:

| Edition | Problem put to the client | His answer |
| --- | --- | --- |
| Pienissimo LAB 2027 | no start or end date | _"ok cosi **ancora non sappiamo le date**"_ |
| Pienissimo Intensive 2027 | no start or end date | _"ok cosi ancora non sappiamo le date"_ |
| Pienissimo Live 2027 | no start or end date | _"ok cosi ancora non sappiamo le date"_ |
| Sold Out 2027 | send date 31/12/2027, after the 02/03/2027 event | _"lasciamo cosi, **le date invio biglietto sono tutte da aggiornare**"_ |

🟢 **So this is now a client decision rather than an oversight**, and the second answer
is the more useful one: **every** ticket-send date on the 2027 editions is wrong and
the client knows it. Aurel Mrruku put the consequence back to them the same day — the
paid tickets _"partiranno solo alla data invio biglietto della loro edizione, che come
ci avete scritto e ancora da aggiornare"_.

🔴 **What that leaves standing:**

1. 🔴 **Three editions have no dates and now carry live tickets.** The 10/12 load and
   the 2027 moves put **66 `Ordinato` tickets on 22 orders** and the paid remainder on
   those editions
   ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)).
2. 🔴 **The accidental safety is now the only safety, by agreement.** Nothing sends
   while `Data invio biglietto` is later than `Inizio evento` — and the client has
   said they will update all of those dates. **The moment they do, every paid ticket
   on the edition goes at once**, which is the risk
   [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)
   and [OI-391](OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)
   both describe.
3. 🔴 **Nobody has said what a null `Inizio evento` does to the condition.** With no
   start date, the comparison that guards the send has no right-hand side. **Unchecked
   on a third run**, and it is answerable from the repository.
4. ⚠ **It is assigned, loosely.** The weekly status of 11/12 lists _"Pienissimo –
   aggiornare le date di invio dei biglietti 2027"_ as a next step, with no date.

**Status stays `open`** — an answer that defers the fix is not the fix.
