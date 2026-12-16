---
id: OI-447
type: open-item
status: open
owner: Aurel Mrruku
with: Anita Aga, Elena Spini
org: ROMI
raised: 2026-12-16
updated: 2026-12-16
depends_on: [OI-414, OI-412]
blocks: [OI-417]
severity: high
uncertain: the failing user 005SW00000R9lJV is not resolved to a person - it is not Tech Romi (005SW00000PV5Ja), the user the consent flow runs as, and whether it is a tutor was not established. The two record ids are Opportunity ids by prefix (006) and the failure is on their update, but which Account or Opportunity they belong to and who owns them is unknown. Nothing was verified in the org; the diagnosis below is read from the stack trace and the handler is in source but was not opened by this sweep
source: Gmail 1a27e7feb818f153 2026-12-16 10:57:21Z, Gmail 1a27f8af3147bc84 2026-12-16 15:49:02Z
---

# OI-447 - LeadConversionTrigger fails in production with insufficient access on a cross reference

**Lead conversion threw an unhandled Apex exception twice in production on 16 December,
both times on updating the converted Opportunity, both times for lack of access. The
tutors' primary workflow is failing and nobody has looked.**

## The two exceptions

Both from `ApexApplication`, organisation **Pienissimo srl** (`00Dbl000005BSMH`), user
**`005SW00000R9lJV`**:

| | Time | Record |
| --- | --- | --- |
| 1 | **16/12 10:57:21Z** | `006SW00000emGrTYAU` |
| 2 | **16/12 15:49:02Z** | `006SW00000emtw3YAA` |

Identical text:

> `LeadConversionTrigger: execution of AfterUpdate caused by: System.DmlException: Update
> failed. First exception on row 0 ... first error:
> INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY, insufficient access rights on
> cross-reference id: ...`
>
> `Class.LeadConversionTriggerHandler.copyConvertedFields: line 108, column 1`
> `Class.LeadConversionTriggerHandler.afterUpdate: line 39, column 1`
> `Trigger.LeadConversionTrigger: line 5, column 1`

🔑 **The `006` prefix makes both records Opportunities**, so the handler is writing to the
Opportunity created by the conversion and the running user does not have the access to do
it. 🔑 **This is the trigger at the centre of the form-to-Lead design** agreed on 10
December ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)) —
Lead in, match Account by VAT and Contact by email, convert to Opportunity only — and the
same class whose `addError` guard was the subject of
[OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md).

## 🔴 Why it is an item

1. **It is unhandled.** The exception reaches the user as a platform error; there is no
   catch and no log entry, which is exactly the gap
   [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)
   asks about.
2. **It is not a one-off.** Twice, five hours apart, on different records.
3. 🔴 **It went to one unread inbox** and nothing in the repository or on Slack mentions
   it. Neither of the day's two client-facing exchanges refers to a conversion failure,
   so **the client may not know yet** — or
   [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)
   may be this error seen from the other side. ⚠ Unestablished.
4. ⚠ **It may be the same family as the week's permission findings.** Three Agente-profile
   refusals were found and two were fixed on 16 December; an Opportunity the running user
   cannot update would fit that pattern. **Unverified** — cross-reference access failures
   are equally often sharing or ownership, not profile.

## What is owed

- **Who `005SW00000R9lJV` is**, which one query answers.
- **Whether the handler should run `without sharing`** or the user needs the access —
  a design decision, not a configuration one.
- **Whether any Lead converted that day is now half-converted**, with an Opportunity whose
  fields were never copied.
