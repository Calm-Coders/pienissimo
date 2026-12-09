---
id: meeting-2026-12-09-temi-aperti-biglietti
type: meeting
status: resolved
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Paganelli, Rebecca Marmo
org: both
raised: 2026-12-09
updated: 2026-12-09
depends_on: [OI-351, OI-387, OI-390, OI-391, OI-392, OI-394, OI-397, OI-400, OI-404, OI-405, OI-406]
blocks: []
source: meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md
also_source: Drive 1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc (Appunti di Gemini + transcript); Gmail 1a25a87152145af8 (Gemini notes mail 11:18:51Z); Gmail 1a25c090ead784d1 (client recap 18:20:15Z); Slack D0B5QHS2T7H 2026-12-09 11:36-19:01 CET
---

# 2026-12-09 Temi aperti biglietti

**The richest client session in this record since the PEC, and the only one in
December with a full transcript. Seventy minutes with the client's project lead and
its administrative lead, in which the go-live date was set by Pienissimo rather than
asserted by ROMI (_"se riusciamo lunedì 14 siamo live, sennò martedì 15"_), a
statutory invoicing change nobody at ROMI knew about was configured live in
production, the derivation of _"circa 50"_ was finally produced, and the
complimentary-ticket remedy was found to have no path through the system at all.**

| | |
| --- | --- |
| Invitation | `[ROMI-PIENISSIMO] - Temi aperti biglietti`, **9/12 11:00-12:00 CET**, organiser Elena Spini (booked 4/12 15:21:55Z) |
| Actual | **11:01 CET**, ran **01:10:26** — over the hour |
| 🟢 Record | **Gemini notes _and_ a full Google Meet transcript**, Drive `1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc`, owned by Elena Spini, shared **11:17:51Z**; notes mail 11:18:51Z |
| 🔴 Recording | **none in Drive.** The session folder holds the notes document only |
| 🔴 Fathom | **nothing** — a fifty-sixth consecutive run |
| Preserved | [meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md](../../meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md) (~58 KB) |

🟢 **This is the first Pienissimo session since 2 December to leave any text artefact
at all**, and the first *client* session since 19 November to leave one. The three
sessions of 3-4 December produced two 300 MB videos, a 404 and a recap mail, and no
transcript ([OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

## Attendees

Taken from the transcript's speaker labels, all four of whom speak at length:

- [Elena Spini](../people/Elena%20Spini%20-%20project%20manager%20ROMI.md) (ROMI) — project manager, chairing and sharing her screen
- [Aurel Mrruku](../people/Aurel%20Mrruku%20-%20technical%20lead%20ROMI.md) (ROMI) — technical lead; **optional on the invitation and present throughout**
- [Fabrizio Paganelli](../people/Fabrizio%20Paganelli%20-%20Pienissimo%20product%20and%20registry.md) (Pienissimo) — product and registry, acting as project lead here; joined late (_"Ok, adesso ci sono"_)
- [Rebecca Marmo](../people/Rebecca%20Marmo%20-%20Pienissimo%20marketing.md) (Pienissimo) — marketing, operating here as administration; **not on the invitation**, and the person who has to run what was agreed

⚠ The invitation listed the `amministrazione@pienissimo.com` mailbox rather than
Rebecca Marmo by name, and the Gemini header shows that mailbox as the invitee.
⚠ **Speaker labels in this project are chronically unreliable**; attribution here was
reconstructed from content, and where the Gemini summary and the transcript disagree
**the transcript governs** — see the January/December discrepancy below.

## Decisions

1. 🟢 **Go-live is Monday 14 December, falling back to Tuesday 15** — Fabrizio
   Paganelli, _"se riusciamo lunedì 14 siamo live, sennò martedì 15"_, with a group
   check-in on **Friday 11 December** first →
   [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).
2. 🟢 **Past-event tickets go to `Utilizzato` in one mass update after the
   migration** — restated unchanged, and 🔴 logged `[Unassigned]` →
   [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
3. 🟢 **The ~50 Academy 2026 customers who paid and did not attend get complimentary
   tickets for Academy 2027** — the client's decision, stated back to them in writing
   the same evening →
   [OI-400](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md).
4. 🔴 **…by a seven-step manual procedure, because the flow cannot do it.** DocuSign
   gates the order and a zero invoice is impossible, so the order lines are forced to
   `pagato` by hand; the automation is proposed as _"primo passaggio della Fase 2"_ →
   [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md).
5. 🔴 **San Marino e-invoicing was configured directly in production**, mid-call:
   `Sezionale_IVA__c` 1 → 5 and `Fatturazione_Elettronica__c` P → S. Obligation
   starts **1 January 2027** →
   [OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md).
6. 🟢 **The old system stays alive on a single master licence** for historical
   documents and past-event attendance — the client's own choice, with no end date →
   [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
7. 🟡 **Marketing-user permissions stay at admin for now** and will be narrowed only
   once the client specifies what it needs → logged `[Unassigned]`,
   [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md).

## Action items

| Owner | Action | Note |
| --- | --- | --- |
| Rebecca Marmo | Reply to Fabrizio Paganelli's mail of the previous week on the **Academy ticket template changes** | ⚠ that mail is not in this mailbox |
| Rebecca Marmo | Request the marketing account **from Matteo Distaso**, passkey via Proton | [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md) |
| Aurel Mrruku | Restore the edition mapping for the product used in the marketing tests | 🟢 **done 14:22 CET** — [OI-394](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md) |
| Elena Spini | Delete the test record identified by the id noted on the test edition | [OI-403](../items/OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md) |
| Elena Spini | Look for a shorter route to the omaggio tickets, or send operating instructions | 🟢 **instructions sent 18:20:15Z** — [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md) |
| Fabrizio Paganelli | **Telephone** the technical team the next day on the migration tables | 🔴 a phone call leaves no record |
| Fabrizio Paganelli | Read Elena Spini's mail on the ROMI Cloud training courses | 🟡 he and Rebecca Marmo had not received it; it went to Daniela Morgese |
| All | Check in **Friday 11/12** on the migration before go-live | [OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md) |
| 🔴 **Unassigned** | The mass update of past tickets to `Utilizzato` | [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md) |
| 🔴 **Unassigned** | Re-issue ~50 complimentary Academy 2027 tickets | [OI-400](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md) |
| 🔴 **Unassigned** | Design a Fase 2 exception flow that bypasses DocuSign in bulk | [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md) |
| 🔴 **Unassigned** | Teach the administrative team how to force order-line and quote states | [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md) |
| 🔴 **Unassigned** | Define the marketing user's permissions and hand them to the technical team | [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md) |
| 🔴 **Unassigned** | Put the **user access matrix** into the project technical documentation | new deliverable, no date |

🔴 **Six of fourteen actions have no owner**, and they include every one of the
substantive engineering tasks the meeting created.

## Open questions and risks

- 🔴 **The January dispatch is the live hazard.** Aurel Mrruku: on 1 January the
  ticket send _"manderà via tutti i biglietti relativi ai clienti che hanno comprato
  l'Academy nel 2026 … ma anche quelli che l'avevano comprata negli anni
  precedenti"_. That is the first concrete failure mode attached to
  [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md),
  and the remedy is unassigned.
- 🔴 **The fallback date sits inside the leave, and everyone knows.** Aurel Mrruku
  said _"io dal 15 al 18 non c'[i sono]"_ on the call; the group's answer was that
  cover to the 14th is enough.
- 🔴 **Volume was objected to and not answered.** Rebecca Marmo twice raised the
  burden of ~50 zero quotes with DocuSign signatures; the thread moved on.
- 🔴 **The Academy's dates got vaguer** — _"metà gennaio"_, against 18-20 and 19-21
  already on record →
  [OI-391](../items/OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md).
- 🔴 **The client identified the shared-admin risk ROMI had not**: several marketing
  staff on one account able to change mapping tables and product codes.
- ⚠ **The Gemini summary dates everything in January** — _"lunedì 14 o martedì 15
  gennaio"_, _"assenza dal 15 al 18 gennaio"_, _"il go-live è stato fissato per metà
  gennaio"_. **The transcript names no month**, 14 December 2026 is a Monday, and the
  leave of 15-18 December is already on record. The month is a Gemini inference and
  is **not** evidence of a slip.

## Notes

- 🔑 **Past-edition tickets carry no participants** — only the order and the company
  referente, because the client's representatives never completed the name entry. So
  they can only ever be closed out in bulk.
- 🔑 **Contacts with no company are parked in a list view `Lead referenti marketing`**
  for the client to match progressively, a decision taken with Sabatino Rinaldi →
  [OI-351](../items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).
- 🟢 **Elena Spini and Aurel Mrruku checked the Academy 2027 product and edition
  mapping live** and reported the preliminary tests complete.
- 🟡 Rebecca Marmo walked one named client company through as a worked example.
  ⚠ **The company is deliberately not recorded**; that specific cases were checked is
  the finding.
- 🟡 Elena Spini ran a live simulation of a zero quote forced to `firmato` using
  inspection tools, with Aurel Mrruku guiding — **and the order did not appear** →
  [the quote to order flow](../flows/The%20quote%20to%20order%20flow.md).
