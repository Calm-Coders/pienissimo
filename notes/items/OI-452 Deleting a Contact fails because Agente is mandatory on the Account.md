---
id: OI-452
type: open-item
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-17
updated: 2026-12-17
depends_on: [OI-417, OI-442]
severity: high
uncertain: the user 005SW00000PV5Ja is "Tech Romi" on the evidence of OI-423, where the same id runs the consent flow - that it is the same person acting here is inferred from the id alone. Which Contact was deleted and why is unknown. Whether the Account was left without its principal email synchronised, or whether the delete itself rolled back, is not established and the org was not inspected
source: Gmail 1a28404593827801 2026-12-17 12:40:06Z
---

# OI-452 - Deleting a Contact fails because Agente is mandatory on the Account

**A third class of unhandled production failure in two days, and this one is a trigger
fighting a validation rule: deleting a Contact makes Apex update the Account, and the
Account refuses the update because its agent field is empty.**

## The notification

Salesforce `ApexApplication` to `a.mrruku@romicompany.com`, **17 December 12:40:06Z**:

| | |
| --- | --- |
| Org | Pienissimo srl, `00Dbl000005BSMH` |
| Trigger | `ContactTrigger`, **`AfterDelete`** |
| User | `005SW00000PV5Ja` |
| Error | `System.DmlException: Update failed. First exception on row 0 with id 001SW00000fezqNYAQ; first error: **FIELD_CUSTOM_VALIDATION_EXCEPTION, Agente e obbligatorio.: [Agente__c]**` |
| Stack | `ContactTriggerHandler.syncAccountPrincipalEmails` line 203 → `ContactTriggerHandler.afterDelete` line 22 → `ContactTrigger` line 17 |

## What it means

🔑 **Two pieces of this project's own configuration are in direct conflict.**
`syncAccountPrincipalEmails` keeps the Account's principal-contact email in step by
updating the Account whenever a Contact changes. A **validation rule requiring
`Agente__c`** then rejects that update on any Account that has no agent.

So: **every Contact deletion on an agent-less Account throws**, whatever the deletion was
for. The trigger is not at fault for the business rule and the business rule is not at
fault for the trigger; nothing mediates them.

🔑 **`Agente__c` is the third appearance of the agent field in four days.** The tutors are
blocked creating a Lead because the platform demands a `codice agente` they cannot see
([OI-442](OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)),
the failing Mexal orders both carry a `Codice Agente` on the Order
([OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md)),
and here a validation rule on the same concept breaks a delete. ⚠ **Whether these are one
design problem is not established**, but the agent field is now implicated in three
separate production faults.

## Why it is an item

1. 🔴 **It is unhandled**, like the two `LeadConversionTrigger` failures of 16 December
   ([OI-447](OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)).
   Three distinct Apex faults have now reached production in two days and **all of them
   land in one unread inbox**, which is the gap
   [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)
   names.
2. ⚠ **A rolled-back `AfterDelete` leaves the user believing the Contact is gone** when
   the transaction has been undone — a silent failure from the operator's side.
3. 🔴 **A second mailbox on the production notifications is owed since 11 December** —
   now six days.

## What is owed

- **Which validation rule** demands `Agente__c` and on what condition, and whether it
  should exempt system updates.
- **Whether the delete succeeded or rolled back.**
- **Who `005SW00000PV5Ja` is** in the production user list.
