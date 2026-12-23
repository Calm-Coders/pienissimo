---
id: OI-456
type: open-item
status: resolved
owner: Fabrizio Mastracci
with: Elena Spini, Rebecca Marmo
org: both
raised: 2026-12-17
updated: 2026-12-23
depends_on: [OI-449]
severity: medium
uncertain: the activation instruction was given on 17/12 at 14:34:46 CET once the V57 test passed, but no source says it was carried out, by whom, or when. What differs between version 57 and version 58 is not stated anywhere - only that 57 is "quella di test" and 58 "quella definitiva per i clienti finali". Whether anyone at Pienissimo has the permission to activate a Flow, or has been told to, is not established. Whether 58 was ever activated was unknown until 23/12, when Fabrizio Mastracci stated in passing that it is the only active version - who activated it, and when, is still not recorded anywhere
source: Slack C0C38JJ9D1T 2026-12-17 14:16:14 CET, Slack C0C38JJ9D1T 2026-12-17 14:34:46 CET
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

## 2026-12-18 - the precondition was met and the instruction was given

🔑 **The condition attached to the activation was satisfied the same afternoon.** Fabrizio
Mastracci made it conditional — _"**se i test della 57 vanno bene**"_ — and at **14:34:46
CET** he gave the instruction outright:

> _"**Se il test e ok fai attivare la V 58**"_

The test had already come back good three minutes earlier — _"email+whatspp arrivano"_ at
**14:31:22** — and twelve minutes after the instruction the channel closed with
_"**arrivato tutto**"_ at **14:46:30** — see
[OI-449](OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md).

🔴 **So the only thing still missing is the act and its record.** The instruction exists,
the precondition is met, and **nothing anywhere says V58 was activated** — not the channel,
which has been silent since 14:46:30 on 17 December, not a client mail, not the repository.
⚠ **Until that is confirmed, the version labelled _"di test"_ is the one serving real
customers**, and the instruction passed through Elena Spini to the client with no procedure
and no acknowledgement.

🔑 **This is now a one-question item**, and the question is answerable in the org in
seconds.

## 🟢 2026-12-23 - version 58 is active, and it was reported in passing

**Answered, six days later, by a sentence inside an unrelated investigation.** Fabrizio
Mastracci, **23 December 12:04:26 CET**, listing the checks he had made on the duplicate
ticket messages of [OI-467](OI-467%20Academy%202027%20referenti%20with%20two%20orders%20receive%20duplicate%20ticket%20messages.md):

> _"Nel flow e attiva **solo la versione 58** e non risultano altri flow che inviano gli
> stessi messaggi."_

🟢 **The version labelled _"definitiva per i clienti finali"_ is the one serving production,
and it is the only active version** — which also rules out a second flow as a cause of the
duplicates. **Resolved.**

⚠ **What is still not recorded is the act.** Nobody says who activated V58 or when, the
channel never acknowledged the 17/12 instruction, and the flow is still not in source — the
standing gap underneath this item, which closing it does not fix.

