---
id: person-fabrizio-paganelli
type: person
status: active
org: Pienissimo
updated: 2026-12-10
---

# Fabrizio Paganelli - Pienissimo product and registry

**Responsabile Amministrazione** on the April 2026 org chart — he heads
administration, with [Elisa Migliano](Elisa%20Migliano%20-%20Pienissimo%20administration.md)
in Accounting under him. Owns the article master and the Mexal side of the
registry. He decoded
`anar_PIE_ricla.xlsx` with ROMI on 2026-07-23 — `_ARTIP` A = product,
Z = rata/`BLO-` block, C = bundle/`PACK-` — and confirmed that article codes
are unique and stable, which is what makes the ticket-generating set safe to
maintain by flag.

**The project's longest input queue is his:** the definitive seven-event list
([OI-46](../items/OI-46%20Bundle%20classification%20picklists.md)), ten bundle-only
article codes ([OI-48](../items/OI-48%20Bundle-only%20article%20codes.md)), the
ticket-type and event fields on the product master
([OI-76](../items/OI-76%20Ticket%20type%20picklist%20on%20the%20product.md)), and
[real catalogue prices](../items/OI-87%20Real%20catalogue%20prices%20still%20outstanding.md) —
without which every bundle demo runs on
[invented numbers](../risks/Risk%20-%20placeholder%20prices%20could%20reach%20the%20client.md).

He floated the fourth order state _Perso_
([OI-85](../items/OI-85%20Order%20state%20set%20may%20be%20incomplete.md)) and
declared "Chiuso acquisito" dead — _"non serve più."_

## 🔑 2026-09-21 - he is now the project referent

Per Elena Spini's `#tproj-pienissimo` status post of 21/09 09:52:45 CEST, **the
day-to-day project referent moved from Sabatino Rinaldi to Fabrizio Paganelli (area
Amministrazione)**, because of the client's seasonal event commitments, to guarantee
_"presidio operativo continuativo sul completamento della Fase 1"_.

He took the role on in practice at
[Data Model Parte 6](../meetings/2026-09-18%20Data%20Model%20Parte%206.md)
(`01:55:50`), undertaking to **intercede with Daniela Morgese** and agreeing that
**he and Elisa Migliano would run the environment tests directly** to protect the
go-live date.

## What he did in this window

- **19–21/09** — produced and shared the **Zoho migration extraction**, one Excel
  per table, after rejecting ROMI's shared template on a data-format problem he
  diagnosed correctly
  ([OI-88](../items/OI-88%20Zoho%20import%20template%20owed%20to%20Pienissimo.md)).
  🔴 The `ARTICOLI` classification is empty
  ([OI-154](../items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)).
- **21/09 14:16Z** — **confirmed the UAT calendar** on behalf of the client, having
  consulted his colleagues, with one exception: 1 October is a San Marino public
  holiday. ⚠ He asked for **3 or 4 October**, which are a Saturday and a Sunday;
  the call that afternoon settled on 2 October **after he had left it**, and Elena
  Spini's reply says only _"inviti mandati"_. **His written request has no written
  answer.**
- **21/09** — ruled at the client call that **invoices are generated manually on
  Mexal in the first instance**: _"L'importante per noi è che arrivino gli ordini su
  Mexal, poi dopo alla fattura ci pensiamo noi."_ 🔴 He was then pulled out of the
  call by Daniela Morgese before hearing what that costs in Salesforce
  ([OI-143](../items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)).
- At Parte 6 he pressed the **commercial visibility of discounts on the invoice**,
  proposed and then conceded the **order-header discount**
  ([OI-145](../items/OI-145%20Order%20header%20discounts%20are%20removed.md)), raised
  the **San Marino revenue split**
  ([OI-155](../items/OI-155%20San%20Marino%20revenue%20split%20and%20warehouse%20causale.md)),
  and introduced **`tipologia evento`**
  ([OI-148](../items/OI-148%20Tipologia%20evento%20is%20mandatory%20at%20event%20creation.md)).
- He owes **Mirko Merendi a mail** to confirm the 22/09 accounting-mapping session;
  the invitation went out with `mirko@kreosoft.com` on it.

⚠ **He shares client data from a personal Google account** outside the Pienissimo
organisation. Recorded as a fact about where the migration files live; no value from
them is in this repository.

## 🔑 2026-12-09 - he is the client's compliance channel, and he sets the dates

**Two things on the 9 December call put him beyond "product and registry".**

1. 🔑 **He brought ROMI a statutory change it did not know about** — the San Marino
   e-invoicing obligation from 1 January 2027, already switched on in Mexal
   _"venerdì scorso"_, and he dictated the two parameter changes Salesforce needed
   ([OI-404](../items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)).
   🔴 **ROMI's record carried no trace of the obligation.**
2. 🔑 **He set the go-live date, out loud** — _"se riusciamo lunedì 14 siamo live,
   sennò martedì 15"_ — the first time since the PEC that a date came from the client
   side rather than from ROMI
   ([OI-392](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

🟢 He also raised, unprompted, the risk of several marketing staff sharing one admin
account and changing mapping tables or product codes
([OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)),
and 🟢 he chose to keep the old system's master licence alive for historical
consultation. ⚠ He prefers the telephone for status — he committed to phoning the
technical team about the migration tables rather than writing.

## 2026-12-10 - he delivered the export, telephoned to sequence it, and answered in writing

The migration day was his. He sent `Anagrafica ACCOUNT` (08:21:25Z), `Anagrafica
ARTICOLI` (08:23:57Z), `Anagrafica REFERENTI` (08:36:07Z — 🔴 **with no file
attached**) and `Impor ORDINI` (10:30:06Z), and **telephoned Aurel Mrruku** to hold
the order load back: _"Guarda, non iniziare con gli ordini perché sto facendo una
bonifica"_. 🟢 That answers a standing question from the 9 December sweep.

🟢 **He answered all five account-import points inline, in red, at 16:29:00Z** —
authorising a production deletion, confirming 22 agent changes, ruling that 457
VAT-less companies need not be imported and that duplicate history is not to be moved
— and offered the phone: _"Se non è chiaro chiamami pure"_. He also withdrew a
last-minute file change rather than risk it, then supplied `rev_01` 25 minutes after
ROMI rejected the first order file.

🔴 **His registry work is the source of the day's data problems**: six companies
re-created in Mexal under new codes for existing VAT numbers
([OI-408](../items/OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md)),
an order file with 188 missing tranche dates and the order amount written into the
tranche-date column, ragioni sociali truncated at 60 characters, asterisk prefixes and
a deliberately invalid PEC. ⚠ He did not say which Mexal code is the valid one, which
is what ROMI actually asked.
