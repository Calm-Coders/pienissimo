# [ROMI-PIENISSIMO] - Gestione Lead/Account da form — 2026-12-11

**Sources:** [meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md](../2026-12-11-gestione-lead-account-da-form-transcript.it.md) (original Italian transcript, 01:07:17, ~64 KB, read in full) · Google Meet transcript document, Drive `1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk`, owner Elena Spini, shared 2026-12-11 16:29:52Z, records mail Gmail `1a265f17446ab5e5` · the invitation chain, Gmail `1a260f40f91f7f95`, `1a2659baa8a71a81`, `1a2659f20d71f6c0` · Rebecca Marmo's request of the same afternoon, Gmail `1a265f577f13bfe9` · the ROMI-internal DM, Slack `D0B5QHS2T7H` 08:49–17:43 CET

**Attendees:** ROMI — Elena Spini, Aurel Mrruku. Pienissimo — Fabrizio Paganelli, Matteo Distaso, Rebecca Marmo, Elisa Migliano, Roberto Cevoli, Christian Catalini. ⚠ **Sabatino Rinaldi, who escalated for this session, did not attend.** ⚠ **No Gemini notes document and no recording exist** — only the transcript.

> **⚠ Attribution caveat.** Speakers overlap heavily and single sentences are split across turns; attribution is reconstructed from content. ⚠ The transcript's final ~20 lines are a private telephone call of Fabrizio Paganelli's picked up after the sign-off; it is a preserved raw record, is not edited, and nothing from it is used.

> **Context:** held on the afternoon the migration was declared finished and go-live for the tutors was set for Monday 14 December. It was called because the 3–4 December marketing training had not landed where form submissions end up.

---

## The headline

🟢 **It did what it was called to do.** The Account-matching path was demonstrated live in production to six client people: a form submission whose VAT matches a known company attaches to that company — new Contact if needed, information under a new Opportunity — and a submission with an unknown VAT becomes a Lead. The match key is the **Partita IVA**, because that is the key Mexal uses.

🔴 **And it produced three findings nobody booked it for.**

1. 🔴 **ROMI told the client to defeat the match key.** To allow short forms, the advice was to hide `Azienda` and `Partita IVA` and auto-fill them — the VAT with a **dynamic** value, because of a duplicate guard **that ROMI's own release had removed from production twenty-five minutes earlier**. A generated VAT guarantees the match never succeeds, which is the opposite of the requirement the design exists to satisfy.
2. 🔴 **A form test the client ran themselves disappeared.** Matteo Distaso rebuilt and published the `Diretta` form and submitted it; no record was created, and a refused submission leaves no trace anywhere. Parked on a Monday conversation with Fabrizio Mastracci — go-live day.
3. 🔴 **Marketing have been hand-editing a paid ticket's edition in production** with the `amministrazione` admin user, and said so.

🟢 **Two names the record could not place are resolved:** Christian Catalini and Roberto Cevoli.

---

## Decisions

### The form field contract → [OI-419](../../notes/items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md)

Mandatory on every Pienissimo form: **nome, cognome, email, telefono, `Azienda`, `Partita IVA`, `Tipo opportunita`, `Tipo lead`**. The last four may be hidden and pre-filled — the VAT with a dynamic value only. `Categoria` and `Sottocategoria` are optional. UTM fields are hidden and auto-filled from the link.

Lead record types: `Standard` normally, `Diretta` for broadcasts. Opportunity types: three today, _"molto probabilmente piu in avanti diventano quattro"_, and the type decides which products may go on the order; everything except the Plus products can be sold as `Vendita da tutor`.

> _Aurel Mrruku:_ **"lato sales force ci interessa un valore … A noi basta che ci mandate il valore, tutto qui."**

### Where responsibility sits

> _Aurel Mrruku:_ **"il nostro dovere e di dire 'per creare un lead deve per forza compilare questi campi'. Poi noi non sappiamo se i valori su questi campi sono i valori corretti. E un lavoro che si deve fare dalla parte di chi gestisce frontend."**

Hiding fields, pre-filling them and dependent-picklist behaviour are all the client's, in the form builder or the HTML.

### Nothing is removed from the forms without a written request

> _Elena Spini:_ **"se volete questa cosa me la dovete scrivere … mi fate una mail univoca con una richiesta con anche Daniela in copia"**

Because mandatory company and VAT was Daniela Morgese's first requirement → [OI-072](../../notes/items/OI-72%20Partita%20IVA%20mandatory%20on%20lead%20forms.md).

### The `Societa` label

The client will relabel it `Azienda` in the form. Changing the CRM field label was left to be verified and would change it everywhere.

---

## Corrections the call produced

### Past-edition tickets are `Utilizzato`, not `non utilizzato` → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

Fabrizio Paganelli stated the migrated 2025 tickets would be `non utilizzato`; Elena Spini corrected him. 🔑 The client's own understanding of the close-out that ran that afternoon was wrong.

### The 01/01/2021 tranche date is deliberate → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

> _Fabrizio Paganelli, on `OC 1/77571`:_ **"erano quelli che noi avevamo messo … per gli ordini che devono essere ancora fatturati abbiamo messo a 1121"**

🔑 So the placeholder date on 645 Mexal lines is a client convention, not dirty data — and **this call is the channel of the confirmation** on the four invoice-less orders that the 16:29Z mail thanks the client for.

---

## Open points raised

| Point | Where it went |
| --- | --- |
| 🔴 A rejected form submission is discarded with no error path | [OI-420](../../notes/items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md) |
| 🔴 The `Diretta` form test failed and is unexplained | [OI-421](../../notes/items/OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md) |
| 🔴 `Categoria` / `Sottocategoria` values are incomplete, and two offered values do not exist in either org | [OI-422](../../notes/items/OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md) |
| 🔴 Marketing hand-edited an Academy asset edition in production | [OI-424](../../notes/items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md) |
| 🔑 Differentiated ticket sends for the skipped academic year | [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md) |
| 🟢 The completion notice and go-live for the tutors | [OI-417](../../notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md) |
| 🟡 Roberto Cevoli needs marketing-flow help from Fabrizio Mastracci — **not booked** | — |

---

## The case the design has no answer for

> _Roberto Cevoli:_ **"un cliente potrebbe non avere ancora un locale, quindi non ha partita IVA … potrebbe essere una persona che vuole informarsi … non lo possiamo gestire in nessun tipo di stato, non esiste uno stato intermedio."**

Answered with a generated VAT rather than a design decision → [OI-419](../../notes/items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md).

## What was shown working, in ROMI's words

> _Aurel Mrruku:_ **"quello che viene su lead non vince su quello che c'e gia sull'account … vince sempre l'account perche l'account e gia stato consolidato."**

> _Aurel Mrruku, on the order-side net for a bad VAT:_ **"quando ti da picche qualcuno deve entrare a mano sul sistema a mettere i dati a posto … c'e un controllo manuale, quindi siamo coperti."** ⚠ Downstream of the Lead; it does nothing for marketing segmentation.

## 🟢 Marketing is unblocked

> _Elena Spini:_ **"avevate chiesto anche di aggiungere questo campo nome form origine a livello di lead … ed e stato fatto anche per il record type a livello di campagne, e quindi adesso finalmente avete marketing e vi potete divertire con questo."**

→ [OI-401](../../notes/items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md), [OI-395](../../notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)
