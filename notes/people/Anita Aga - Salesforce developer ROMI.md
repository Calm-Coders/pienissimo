---
id: person-anita-aga
type: person
status: active
org: ROMI
team: Calm-Coders
updated: 2026-12-10
---

# Anita Aga - Salesforce developer ROMI

Salesforce developer on this project, part of the
[Calm-Coders team working for ROMI](../Calm-Coders%20on%20GitHub%20means%20ROMI.md).

Between 4 and 7 August she committed the largest single block of build work in
the project: the `OrderBigliettoTrigger` that creates tickets from a confirmed
order (with a test class), the `Integration_Configuration__c` /
`Integration_Log__c` / `API_Callout_Engine` framework, `Solo_Bundle__c`, the
WooCommerce id fields, and the product picklists and custom fields.

**Most of that work is not reflected in any tracker or recap** — the written
record still describes several of those items as unbuilt. That is a gap in the
project's record-keeping, not in the work; see
[the build ahead of the record](../objects/The%20build%20ahead%20of%20the%20record.md).
When reconciling what exists, read her commits alongside the trackers.

Git identities: `Anita Aga`, `anitaaga`.

## 2026-09-02 — full-time on this project, and holding the Anticipay handover

Aurel Mrruku to Gianpaolo Motta, Slack DM, 16:11 CEST: **_"Anita è full su
pienissimo"_** — in a conversation about who is available between now and
October.

Earlier the same day he sent her the project's Notion page, the Notion open-items
view, and a ready-to-run Anticipay call against the new `romi.pienissimo.com`
host with its bearer header (12:05-12:39 CEST).

⚠ **That she now owns the Anticipay build is an inference from the handover, not
a statement.** Nobody said it. What is recorded is the allocation and the three
things she was handed.

⚠ She is also the last person who can answer whether an export was taken before
the 28 August destructive deploy — an ask that has gone unanswered for several
sweeps and is now moot for the data
([UAT data is disposable](../decisions/Decision%20-%20UAT%20data%20is%20disposable%20in%20Fase%201.md))
but not for the deleted Apex
([the code risk](../risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md)).

## 2026-12-10 - the day's only commits are hers

Branch `ReversePaymentAutomation` (created 13:27:27Z), commits `6c0dc3c` and
`fe45c67`, and **PR #134** against `DevMain` — the marketing record-type layout, the
`Nome_Form_Origine__c` Lead field and the entire payment-reversal automation, 18 files
and +790 lines
([OI-415](../items/OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md),
[OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)).

🟢 **The first human commits on this project since 7 December**, and the first code
the scadenziario reverse flow has ever had. 🔴 Against a staffing record that has her
reallocated off Pienissimo since 1 December
([OI-384](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)),
while her DM traffic the same day is entirely VFL1.

⚠ **She is probably the _"Anna"_ told to lower the standard duplicate rules** in
production during the 17:12 call: Aurel Mrruku sent her exactly that instruction by
DM at 17:51:13 CET. **Inferred, not stated**
([OI-413](../items/OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)).
