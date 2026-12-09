# [ROMI-PIENISSIMO] Temi aperti biglietti — 2026-12-09

**Sources:** [meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md](../2026-12-09-temi-aperti-biglietti-transcript.it.md) (original Italian transcript, 01:10:26, ~58 KB, read in full) · the Gemini notes for the same call, Drive `1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc`, shared 11:17:51Z, notes mail Gmail `1a25a87152145af8` · Elena Spini's client-facing recap mail, Gmail thread `1a25c090ead784d1`, sent **2026-12-09 18:20:15Z** · the ROMI-internal DM the same afternoon, Slack `D0B5QHS2T7H` 11:36–19:01 CET

**Attendees:** ROMI — Elena Spini (chaired, shared her screen, made the production changes), Aurel Mrruku (**optional on the invitation**, present throughout). Pienissimo — Fabrizio Paganelli (joined late), Rebecca Marmo (**not on the invitation** — it listed the `amministrazione` mailbox).

> **⚠ Attribution caveat.** Labels are unusually clean in this transcript — all four speakers are addressed by name and the technical explanations sit with Aurel Mrruku as expected. **The problem here is the auto-summary, not the labels:** Gemini dates the whole call in **January** (_"lunedì 14 o martedì 15 gennaio"_, _"assenza dal 15 al 18 gennaio"_, _"il go-live è stato fissato per metà gennaio"_). The transcript names **no month**; 14 December 2026 is a Monday and the 15–18 December leave is already on record. **The transcript governs; the month is a Gemini inference.**

> **Context:** the dedicated ticket meeting promised in the migration mail of 4 December and booked the same day ([OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)), held one day before the client's full export was due and five days before go-live. It is the **first Pienissimo session since 2 December to leave any text artefact at all**, and the first client session since 19 November.

---

## The headline

🟢🔑 **The go-live date came from the client's own mouth for the first time since the PEC.**

> _Fabrizio Paganelli:_ **"Poi dopo se riusciamo lunedì 14 siamo live, sennò martedì 15."**
>
> _Elena Spini:_ _"Esatto. Ci sentiamo comunque prima venerdì per aggiornamenti della situazione."_

Nineteen days of inbound client silence have not broken — nothing is in writing from Pienissimo — but a recorded sentence from their project lead is stronger than the unanswered mails it replaces. See [OI-392](../../notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).

🔴 **And the second headline is the inverse.** The complimentary-ticket remedy the client chose **has no path through the system**: DocuSign gates order creation and a zero-value invoice cannot be issued at all, so what Pienissimo received that evening is a **seven-step manual procedure** → [OI-405](../../notes/items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md).

---

## Decisions

### Go-live → [OI-392](../../notes/items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)

**Monday 14 December, fallback Tuesday 15**, with a group check-in on **Friday 11 December** first. 🔴 Aurel Mrruku stated on the call that he is away **15–18**; the group accepted cover to the 14th as sufficient.

### Past-event tickets → [OI-390](../../notes/items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)

A **mass update to `Utilizzato` after the migration**, unchanged from 4 December — and now with the failure mode named:

> _Aurel Mrruku:_ _"Quando sarà il primo di gennaio, la Rebecca farà invio biglietti e **manderà via tutti i biglietti relativi ai clienti che hanno comprato l'Academy nel 2026** … ma anche quelli che l'avevano comprata negli anni precedenti"_

🔴 Logged **`[Unassigned]`**.

### The ~50 Academy tickets → [OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)

🟢 **Complimentary tickets for Academy 2027**, the client's decision. 🟢 **The derivation of _"circa 50"_ is finally on record** — one edition, the **Academy 2026**, customers who paid and did not attend. 🔴 Still no query or list behind the figure.

### The procedure → [OI-405](../../notes/items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md) · [OI-406](../../notes/items/OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md)

Opportunity → quote with a **prodotto omaggio** → **DocuSign cannot be bypassed** → order → **order lines forced to `pagato` by hand** (no zero invoice is possible) → asset to `disponibile` → automatic dispatch. The automation is proposed as _"primo passaggio della Fase 2"_. 🔴 A stopgap that **temporarily swaps the main referente** to suppress the customer-facing quote mail was sent to the client in the same message, with the dirty-database risk stated and no control attached.

### San Marino e-invoicing → [OI-404](../../notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)

Fabrizio Paganelli brought an obligation starting **1 January 2027** that ROMI's record did not carry, already live in Mexal since 4 December. The `Residenza_Fiscale` row for San Marino was edited **live, in production**: `Sezionale_IVA__c` **1 → 5**, `Fatturazione_Elettronica__c` **P → S**. Italy was inspected and left alone. 🔴 **The repository still holds the old values**, so the next deploy reverts a statutory setting.

### History and access

🟢 **The old system keeps one master licence alive** for past documents and past-event attendance — the client's choice, no end date, no cost stated. 🟡 **Marketing-user permissions stay at admin** until the client specifies what to narrow them to → [OI-397](../../notes/items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md).

---

## Action items

| Owner | Action |
| --- | --- |
| Rebecca Marmo | Reply on the Academy ticket template changes · request the marketing account from Matteo Distaso (passkey via Proton) |
| Aurel Mrruku | Restore the edition mapping — 🟢 **done 14:22 CET** ([OI-394](../../notes/items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)) |
| Elena Spini | Delete the test record noted on the test edition ([OI-403](../../notes/items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)) · send the omaggio instructions — 🟢 **sent 18:20:15Z** |
| Fabrizio Paganelli | **Telephone** the technical team on the migration tables · read the ROMI Cloud training mail |
| All | Check in **Friday 11/12** before go-live |
| 🔴 Unassigned | The `Utilizzato` mass update · the ~50 re-issues · a Fase 2 bypass flow · training the administrative team on forcing states · defining the marketing permissions · the **user access matrix** in the technical documentation |

🔴 **Six of fourteen actions have no owner, and they are all the engineering ones.**

---

## Open questions and risks

- 🔴 **The January send is a mis-delivery risk aimed at real customers on a known date**, and its remedy is unassigned four days before the only engineer goes on leave.
- 🔴 **Rebecca Marmo objected to the volume twice** — ~50 zero quotes with signatures — **and was not answered.**
- 🔴 **The Academy's dates got vaguer**: _"metà gennaio"_, against 18–20 and 19–21 already on record ([OI-391](../../notes/items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)).
- 🔴 **The client identified the shared-admin blast radius ROMI had not** — mapping tables and product codes, both already broken by hand this month.
- 🔴 **Nobody asked why the client never adopted the platform**, with both their leads in the room for seventy minutes — a twelfth day.
- ⚠ **The export due 10 December is being chased by telephone**, which leaves no record.

---

## Notes

- 🔑 **Past-edition tickets carry no participants** — only the order and the company referente, because the client's representatives never completed the name entry. Bulk close-out is the only option available even in principle.
- 🔑 **Past-event attendance will be looked up in the old system, not in Salesforce** — which closes a migration-scope question rather than leaving it as an omission.
- 🔑 Contacts the client's extract could not attach to a company sit in a shared list view **`Lead referenti marketing`** for the client to match progressively, a decision taken with Sabatino Rinaldi → [OI-351](../../notes/items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).
- 🟡 Elena Spini ran a **live simulation** of a zero quote forced to `firmato` with inspection tools, and the order did not appear → [the quote to order flow](../../notes/flows/The%20quote%20to%20order%20flow.md).
- 🟡 Rebecca Marmo walked one named client company through as a worked example. ⚠ **The company is deliberately not recorded here**; that such cases were checked is the finding.
- 🟡 ROMI offered the client places on its own Cloud training courses — _"È un regalo che fa Romi"_ — which neither Fabrizio Paganelli nor Rebecca Marmo had received; the mail had gone to Daniela Morgese.
- 🔴 **No recording exists.** The session folder holds the notes document only, and Fathom returned nothing for a fifty-sixth consecutive run.
