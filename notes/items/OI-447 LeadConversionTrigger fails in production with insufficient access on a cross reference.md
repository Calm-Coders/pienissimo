---
id: OI-447
type: open-item
status: open
owner: Aurel Mrruku
with: Anita Aga, Elena Spini
org: ROMI
raised: 2026-12-16
updated: 2026-12-23
depends_on: [OI-414, OI-412]
blocks: [OI-417]
severity: high
uncertain: neither failing user is resolved to a person. 005SW00000R9lJV accounts for the first three occurrences and 005SW00000R9XWh for the fourth; neither is Tech Romi (005SW00000PV5Ja), the user the consent flow runs as, and whether either is a tutor was not established. The two ids share the 005SW00000R9 prefix, which is sequence, not evidence of anything. The two record ids are Opportunity ids by prefix (006) and the failure is on their update, but which Account or Opportunity they belong to and who owns them is unknown. Nothing was verified in the org; the diagnosis below is read from the stack trace and the handler is in source but was not opened by this sweep
source: Gmail 1a27e7feb818f153 2026-12-16 10:57:21Z, Gmail 1a27f8af3147bc84 2026-12-16 15:49:02Z, Gmail 1a288cddac3c3f36 2026-12-18 10:58:41Z
also_source: Gmail 1a2a34afc1d658d5 2026-12-23 14:25:29Z (fourth failure, second user)
---

# OI-447 - LeadConversionTrigger fails in production with insufficient access on a cross reference

**Lead conversion threw an unhandled Apex exception twice in production on 16 December and
a third time on 18 December, every time on updating the converted Opportunity, every time
for lack of access, every time as the same user. The tutors' primary workflow is failing
and nobody has looked.**

## The three exceptions

Both from `ApexApplication`, organisation **Pienissimo srl** (`00Dbl000005BSMH`), user
**`005SW00000R9lJV`**:

| | Time | Record |
| --- | --- | --- |
| 1 | **16/12 10:57:21Z** | `006SW00000emGrTYAU` |
| 2 | **16/12 15:49:02Z** | `006SW00000emtw3YAA` |
| 3 | **18/12 10:58:41Z** | `006SW00000esYLpYAM` |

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
2. **It is not a one-off.** Three times across three days, on three different records, as
   the same user. 🔴 **Two days passed between the second and the third with nothing done** —
   no diagnosis, no catch, no log, nothing in the repository and nothing on Slack.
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

## 2026-12-18 - a third failure, and the gap is now measurable

`ApexApplication`, **18 December 10:58:41Z**, user **`005SW00000R9lJV`** again, Opportunity
**`006SW00000esYLpYAM`**, the same `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at
`copyConvertedFields` line 108.

🔴 **Nothing changed between 16 and 18 December.** The two 16/12 exceptions were recorded
on the 16th and reported again on the 17th; the handler was not opened, the user was not
resolved, and the third failure arrived on the same code path. ⚠ **No client mail mentions
a conversion failure**, so whoever hit it either did not report it or reported it by
telephone.

🔑 **It is now the only recurring production fault in this record with a known class, a
known line and a known user, and no action.** The one query that would resolve
`005SW00000R9lJV` has been owed for two days.

## 2026-12-21 - no fourth failure, and still nothing done

Three days on from the third failure (18/12 10:58:41Z), Gmail carries **no further
`LeadConversionTrigger` exception** — 19, 20 and 21 December are clear.

- ⚠ **Absence of a fourth failure is not a fix.** Recorded as absence. 19 and 20 December
  were a weekend, and nothing between the third failure and this sweep touched the handler:
  no commit to `LeadConversionTriggerHandler`, no deploy, no permission change.
- 🔴 **The one query that would name `005SW00000R9lJV` is now five days owed.** It is still
  the only recurring production fault in this record where the class, the line and the user
  are all known, and still nobody has run it.
- ⚠ A **different** trigger failed in production on 21/12 under a **different** user id
  prefix — `OrderItemTrigger`, user `005bl000000yFRi`,
  [OI-459](OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md).
  The two are unrelated faults and should not be read together.

## 🔴🔑 2026-12-23 - a fourth failure, and it is a different user

`ApexApplication`, **23 December 14:25:29Z**, organisation **Pienissimo srl**
(`00Dbl000005BSMH`), user **`005SW00000R9XWh`**, Opportunity **`006SW00000f46aHYAQ`**,
`INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at `copyConvertedFields` **line 108** —
character for character the same stack as the first three.

| | Time | User | Record |
| --- | --- | --- | --- |
| 1 | 16/12 10:57:21Z | `005SW00000R9lJV` | `006SW00000emGrTYAU` |
| 2 | 16/12 15:49:02Z | `005SW00000R9lJV` | `006SW00000emtw3YAA` |
| 3 | 18/12 10:58:41Z | `005SW00000R9lJV` | `006SW00000esYLpYAM` |
| **4** | **23/12 14:25:29Z** | **`005SW00000R9XWh`** | **`006SW00000f46aHYAQ`** |

🔑 **This is the finding, and it overturns the previous reading.** Three failures as one
user could be one person's missing access. **A fourth under a second user cannot be** — it
is the code path, not the person. Whatever `copyConvertedFields` needs on the converted
Opportunity, at least two production users do not have it, and the handler does not run
`without sharing`.

🔴 **Five days passed between the third failure and the fourth with nothing done**, and the
query that would name either user is now **seven days owed**. The class, the line and both
users are known; nobody has opened any of it.

⚠ **It still raises nothing a human sees** beyond one unread inbox, and no client mail in
this window mentions a conversion failure. ⚠ It is also **not**
[OI-464](OI-464%20The%20Academy%20marketing%20form%20does%20not%20send%20Nome%20Form%20Origine%20so%20the%20lead%20never%20converts.md):
that one is a conversion that never starts and throws nothing, this one is a conversion
that starts and dies. **They are two different failures on the same handler and should not
be read as one.**

