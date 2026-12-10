---
id: meeting-2026-12-10-interna-pienissimo-interno
type: meeting
status: resolved
owner: Elena Spini
with: Aurel Mrruku
org: ROMI
raised: 2026-12-10
updated: 2026-12-10
depends_on: [OI-163, OI-390, OI-391, OI-392, OI-395, OI-399, OI-401, OI-407, OI-408, OI-409, OI-411, OI-412, OI-413, OI-414, OI-416]
blocks: []
source: meetings/2026-12-10-pienissimo-interno-transcript.it.md
also_source: Drive 1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4 (Google Meet transcript, owner Elena Spini, shared 2026-12-10 17:16:06Z); Gmail 1a260b9aec28f1aa (invitation 16:11:51Z); Gmail 1a260f569312f907 (meeting records 17:17:05Z)
---

# 2026-12-10 INTERNA PIENISSIMO Interno

**An hour between the two people running this project, on the day its data finally
arrived. It settled the form-to-Lead design the client has been promised since the
Blueprint and could not be shown, confirmed that the ticket-dispatch flows will not
fire on the freshly imported orders, and disclosed two production changes made for
the import that nobody has undertaken to undo.**

| | |
| --- | --- |
| Invitation | `PIENISSIMO - Interno`, **10/12 17:15-18:00 CET**, organiser Elena Spini (booked 16:11:51Z the same day) |
| Actual | **17:12 CET**, ran **01:00:14** |
| 🟢 Record | **Google Meet transcript only**, Drive `1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4`, owned by Elena Spini, shared **17:16:06Z**; records mail 17:17:05Z. ⚠ **No Gemini notes document and no recording** — unlike 9 December |
| Attendees | **Aurel Mrruku, Elena Spini**. ROMI only |
| Preserved | [meetings/2026-12-10-pienissimo-interno-transcript.it.md](../../meetings/2026-12-10-pienissimo-interno-transcript.it.md) (~34 KB), ends on a proper sign-off |

⚠ **Speaker labels are heavily interleaved** in this transcript — the two speakers
overlap constantly and single sentences are split across three turns. Attribution
below is reconstructed from content. Mexal is transcribed variously as _"mexile"_,
_"Maxale"_, _"maxal"_; Rexhina Hysi appears as _"Regina"_; Anita Aga appears as
_"Anna"_, which is **inferred, not stated**.

## What was decided

1. 🔑 **The form-to-Lead design, at last** — let every Lead in, then a trigger
   converts to **Opportunity only** when an Account with that Partita IVA and a
   Contact with that email exist; record type `Standard`; owner and agent from the
   Account; no VAT match means it stays a Lead. Aurel Mrruku: _"Ok, lo facciamo."_
   → [OI-414](../items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md),
   which supersedes [OI-163](../items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md).
2. **Build and test it in production on 11 December** — _"poi test, chi se ne frega
   che stiano direttamente in produzione se non va"_ — for a **16:00 CET client
   demo**.
3. **Lower the standard duplicate rules**, instructed to a third developer during
   the call → [OI-413](../items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md).
4. **Deactivate the test edition's campaign** as a precaution before the nightly
   sync, with the control itself unverified →
   [OI-411](../items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md).
5. **The marketing record type and the Lead field go to production that evening** —
   _"entro stasera porto anche quello in produzione"_ →
   [OI-415](../items/OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md).

## What it established

- 🟢 **What Fabrizio Paganelli said on the telephone** — a standing open question
  since the 9 December sweep: _"Guarda, non iniziare con gli ordini perché sto
  facendo una bonifica"_, which is why the account load ran first.
- 🟢 **The ticket dispatch condition, stated explicitly**: the flow fires only when
  `data invio biglietto` is **earlier than `Inizio evento`**. Academy 2027 carries
  **31/12/2027**, so nothing sends. _"Quindi siamo a posto."_
- 🔴 **The six duplicate Mexal codes are a client-side data event**, not an import
  bug, and the old Salesforce records hold the invoices and the scadenziario →
  [OI-408](../items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md).
- 🔴 **The order file was rejected with numbers**: 188 rows with no tranche date, and
  on the rest the order amount written into the tranche-date column.
- 🔑 **The Blueprint commitment exists** — §6.1.1 _"Se invece un cliente già
  esistente manifesta una nuova richiesta, questa entra direttamente come opportunità
  senza passare da nuovo lead"_, read out by Elena Spini after Aurel Mrruku said
  _"Non ce l'hai per scritto"_.
- 🔴 **Nobody at ROMI knew how the forms behave.** Elena Spini: _"non lo sapevamo
  neanche noi, ma lo scopriremo domani insieme"_. The work was done by Rexhina Hysi,
  who was not present.
- 🔴 **The production `Diretta` form was never built** — _"l'abbiamo fatto solo
  simulato"_ — and only one of the two Lead record types ever generated forms;
  neither participant could say which.
- ⚠ **The paid-order analysis before the 05:00 sync is owed and unassigned**;
  switching the dispatch flows off was raised and left undecided.

## 🔴 Open after the call

| What | Where |
| ---- | ----- |
| Who switches the creation flows and duplicate rules back on, and when | OI-413 |
| The Contact match rule — email, or email plus phone | OI-414 |
| The four 2024 orders with no account, and the four 2027 editions' dates | OI-407, OI-411 |
| Which Mexal code is valid for the six duplicated customers | OI-408 |
| The referenti file, and the locali load | OI-416 |
| Whether campaign deactivation suppresses the ticket send | OI-411 |

## Tone, as evidence

Both participants said on the record that the project has become unpleasant to work
on — Aurel Mrruku: _"iniziato a odiare sto progetto"_; Elena Spini: _"guarda da mo
che lo odio"_ — and both were openly critical of the client's marketing team's
readiness. 🟡 Recorded because it bears on the staffing and support questions in
[OI-348](../items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md)
and [OI-349](../items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md),
four days before go-live and five before the technical lead's leave.
