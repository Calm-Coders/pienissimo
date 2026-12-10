# PIENISSIMO - Interno — 2026-12-10

**Sources:** [meetings/2026-12-10-pienissimo-interno-transcript.it.md](../2026-12-10-pienissimo-interno-transcript.it.md) (original Italian transcript, 01:00:14, ~34 KB, read in full) · Google Meet transcript document, Drive `1uoC_qjNvcjyxfnh4-GrhRoCTE6cW2_ZD1epi4HHlUC4`, owner Elena Spini, shared 2026-12-10 17:16:06Z, records mail Gmail `1a260f569312f907` · the day's client mail threads, Gmail `1a25f0b0e65c5ef6` (ACCOUNT), `1a25f80d948d1692` (ORDINI), `1a25f187a71a2ad1` (REFERENTI), `1a25f2b30c951fb1` (LOCALI) · the ROMI-internal DM the same day, Slack `D0B5QHS2T7H` 10:40–18:03 CET

**Attendees:** ROMI — Elena Spini, Aurel Mrruku. **No Pienissimo participant.** ⚠ **No Gemini notes document and no recording exist for this session** — only the transcript, unlike 9 December.

> **⚠ Attribution caveat.** The two speakers overlap almost continuously and single sentences are split across three turns; the transcript is usable but attribution below is reconstructed from content. Mexal is rendered variously as _"mexile"_, _"Maxale"_, _"maxal"_. **Rexhina Hysi appears as _"Regina"_** and **Anita Aga appears as _"Anna"_** — the latter is inferred from a DM Aurel Mrruku sent her at 17:51 CET with the same instruction, **not stated on the call**.

> **Context:** held at the end of the day the client's full export finally arrived and both the account and the order loads went into production. It is the first internal session since 2 December to leave a transcript.

---

## The headline

🟢🔑 **The data arrived and went in.** 48 new companies, 10 updated, **177 orders** with their lines, tranches and tickets — nothing sent to Mexal, no mail to customers → [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md). Four inbound client mails and five questions answered in writing end **nineteen days of client silence**.

🔴 **And the second headline is what it cost.** To make the load possible, the production **Account, Lead and Contact creation flows were switched off** and the **standard duplicate rules were ordered lowered** — with no restoration owner, four days before go-live → [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md).

🔴 **The third is that nobody at ROMI could say how the public forms behave.**

> _Elena Spini:_ **"L'abbiamo fatto, non lo sappiamo, non lo sapevamo neanche noi, ma lo scopriremo domani insieme e glielo facciamo vedere."**

A client demo of exactly that is booked for **11 December 16:00 CET** → [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md).

---

## Decisions

### The form-to-Lead design → [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md), [OI-163](../../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)

Let every form Lead in; a **trigger on Lead** checks for an Account with that Partita IVA and a Contact with that email beneath it; if both match, **convert to Opportunity only**:

> _Aurel Mrruku:_ _"non ti fa una conversione a tre, quindi contatto, account, opportunity, ma **solo opportunity**"_ — _Elena Spini:_ _"Esatto."_ — _Aurel Mrruku:_ **"Ok, lo facciamo."**

Opportunity record type **`Standard`**; **owner and agent from the Account**. No VAT match leaves it a Lead. 🔑 This answers a question open since **22 September**.

### Build and test in production, tomorrow

> _Aurel Mrruku:_ _"Domani faccio un trigger, faccio de opportunity che hanno come agente quello dell'account, poi test, **chi se ne frega che stiano direttamente in produzione se non va**"_

### Lower the standard duplicate rules → [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md), [OI-307](../../notes/items/OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md)

> _Aurel Mrruku:_ _"ho detto a Anna di **abbassare tutte le duplication rule**, quelli standard"_

🔴 The risk OI-307 has carried since 30 October — _"solo per l'import"_ with no re-enable step — is now live, and the new design **depends on them staying off**.

### Deactivate the test edition's campaign → [OI-411](../../notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)

> _Elena Spini:_ _"disattivo la campagna di test per sicurezza … **Spero ci sia un controllo sulla disattivazione.**"_

### The marketing record type and field go to production this evening → [OI-395](../../notes/items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md), [OI-401](../../notes/items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)

> _Aurel Mrruku:_ _"Comunque entro stasera porto anche quello in produzione."_ ⚠ Unconfirmed.

---

## What the call established

🟢 **What Fabrizio Paganelli said on the telephone** — a question left open by the 9 December sweep: _"Guarda, **non iniziare con gli ordini** perché sto facendo una bonifica"_. That is why the accounts went first.

🟢🔑 **The ticket dispatch condition.** The send fires only while `Data invio biglietto` is **earlier than `Inizio evento`**:

> _Aurel Mrruku:_ _"lui controlla che la data invio biglietto sia minore della start date"_ — _Elena Spini:_ _"Campagna Academy 2027 data invio biglietto 31/12/2027, **quindi siamo a posto**."_

🔴 **The six duplicate Mexal codes are a client-side data event.** The code is system-generated, so an edit cannot mint a new one: _"è come se … hanno cancellato gli account che avevamo caricato e hanno aggiunti gli stessi account"_. The old Salesforce records hold the invoices and the scadenziario, so keeping the new code _"devo per forza poi fare una bonifica"_ → [OI-408](../../notes/items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md).

🔴 **The order file was rejected with numbers**: **188 rows with no tranche date**, and on the rest _"ha preso l'importo e l'ha messa sulla data della tranche"_.

🔑 **The Blueprint commitment exists.** After Aurel Mrruku said _"Ma trovamelo, Elena … **Non ce l'hai per scritto**"_, Elena Spini read §6.1.1 out:

> _"Se invece un cliente già esistente manifesta una nuova richiesta, questa **entra direttamente come opportunità senza passare da nuovo lead**"_ · _"i duplicati del cliente si prevengono con il matching su **email + partita IVA**"_ · §5.10 _"Per il lead il controllo è su email, telefono; la partita IVA si controlla alla conversione"_

🔴 **The production `Diretta` form was never built** — _"Non c'è perché noi l'abbiamo fatto solo simulato"_ — and only one of the two Lead record types ever generated forms; neither participant could say which → [OI-176](../../notes/items/OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md).

---

## Open questions and risks

| What | Where |
| ---- | ----- |
| Who switches the creation flows and duplicate rules back on, and when | [OI-413](../../notes/items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md) |
| The real blocker at form entry is ROMI's own Apex guard, not a duplicate rule | [OI-412](../../notes/items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md) |
| The Contact match rule — email, or email **and** phone as the code requires | [OI-414](../../notes/items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md), [OI-100](../../notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md) |
| The paid-order analysis before the 05:00 Mexal sync — raised, undecided | [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md), [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) |
| Four 2027 editions with missing or impossible dates | [OI-411](../../notes/items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md) |
| Which Mexal code is valid for the six duplicated customers | [OI-408](../../notes/items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md) |
| The referenti file, and the locali load | [OI-416](../../notes/items/OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md) |
| Four 2024 orders whose customers are not in Salesforce | [OI-407](../../notes/items/OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md) |

---

## Notes

🟡 **Both participants said on the record that the project has become unpleasant to work on** — _"iniziato a odiare sto progetto"_ (Aurel Mrruku), _"guarda da mo che lo odio"_ (Elena Spini) — and both were openly critical of the client's marketing team's readiness. Recorded because it bears on [OI-348](../../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md) and [OI-349](../../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md), four days before go-live and five before the technical lead's leave.

⚠ **Two `lead-web-to-lead` HTML files were shared in the ROMI DM at 18:00:32 and 18:03:33 CET**, the second and third copies of a file the record has never identified. They are Web-to-Lead form HTML, one per Lead record type.
