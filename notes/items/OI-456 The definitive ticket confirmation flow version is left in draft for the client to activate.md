---
id: OI-456
type: open-item
status: open
owner: Fabrizio Mastracci
with: Elena Spini, Rebecca Marmo
org: both
raised: 2026-12-17
updated: 2026-12-17
depends_on: [OI-449]
severity: medium
uncertain: what differs between version 57 and version 58 is not stated anywhere - only that 57 is "quella di test" and 58 "quella definitiva per i clienti finali". Whether anyone at Pienissimo has the permission to activate a Flow, or has been told to, is not established. Whether 58 was ever activated is unknown; nothing in this window says so
source: Slack C0C38JJ9D1T 2026-12-17 14:16:14 CET
---

# OI-456 - The definitive ticket confirmation flow version is left in draft for the client to activate

**The production flow that sends ticket confirmations now has two versions. The test one
is active and sending; the one meant for real customers is a draft, and the plan is for
the client to activate it themselves by pasting a URL into a browser.**

## What was done

Fabrizio Mastracci to the ROMI marketing group, **17 December 14:16:14 CET**, on
`Invio Richiesta conferma biglietto` in the production org:

> _"ci sono due versioni del flow:_
> - _**V 57, quella di test, gia attiva**_
> - _**V 58, quella definitiva per i clienti finali, lasciata in bozza**_
>
> _se i test della 57 vanno bene, **di loro che basta incollare il link della versione 58
> nella barra del browser e cliccare su Activate**."_

🔑 **Both versions are of the same live flow in production**, not in a sandbox. The
sending path customers are hitting right now is the one labelled _"di test"_.

## Why it is an item

1. 🔴 **An activation step was handed to the client with no procedure.** Pasting a Flow
   Builder URL and clicking Activate is a production change, performed by a user whose
   permission to do it has never been established, with no record that it happened.
2. 🔴 **Nothing in the repository describes either version.** The repository holds **no
   Flow metadata at all** — a gap this record has carried since 15 December — so the
   difference between 57 and 58 exists only in the org and in this Slack message.
3. ⚠ **If 58 is never activated**, the test version keeps serving real customers, and
   nobody is watching for that.
4. 🔑 **It is the second manual production step left with the client this month**, after
   the WhatsApp number unblock that _"non dipende da ROMI"_.

## What is owed

- **What differs between 57 and 58**, written down.
- **Confirmation that 58 was activated**, and by whom.
- **The flow in source**, which is the standing gap underneath this.
