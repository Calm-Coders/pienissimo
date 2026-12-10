---
id: OI-413
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini
org: ROMI
raised: 2026-12-10
depends_on: [OI-407]
blocks: [go-live]
severity: gating
updated: 2026-12-10
uncertain: which flows precisely, and whether they are Flows, triggers or both, is not stated - only "i flussi di creazione account, lead contatti". No message, mail or checklist entry records them being switched off, nor any plan to switch them back on; the only evidence is Aurel Mrruku saying so on the call
source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:38
also_source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:44
---

# OI-413 - Account Lead and Contact creation flows were switched off in production

**To run the 10 December import, the production automations that create Accounts,
Leads and Contacts were switched off, and the standard duplicate rules were ordered
lowered. Nothing in the record says who turns either back on, or when - four days
before go-live.**

## What was said

Aurel Mrruku, dictating the line Elena Spini should send the client, `00:38`:

> _"Guarda che Aurel per fare l'importazione **ha già spento i flussi di creazione
> account, lead contatti** perché sta facendo la migrazione. Quindi facciamo dopo la
> migrazione."_

And at `00:44`:

> _"ho detto a **Anna** di **abbassare tutte le duplication rule, quelli standard**"_

⚠ **"Anna" is not a name in this record.** The likely referent is **Anita Aga**: at
**17:51:13 CET**, inside the window of this call, Aurel Mrruku sent her exactly this
instruction by DM - _"duhet te heqim duplication rule ne account dhe contact dhe
duhet te bejm convert te lead me trigger ne nje opportunity qe ka agentin e account,
dhe ownerin e account"_. **Marked inferred, not established.**

Elena Spini relayed the state to the client's marketing team the same hour: _"Io
adesso gli ho detto che in realtà è tutto spento"_.

## 🔴 Why this is gating

1. 🔴 **It is the realised form of the risk
   [OI-307](OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md)
   has carried since 30 October** - _"solo per l'import"_ with no re-enable step.
   That item warned that leaving the rules off through go-live would let duplicates
   be created freely. The rules are now off, go-live is **14-15 December**
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
   and the owner is on leave from the 15th.
2. 🔴 **The public forms are live while the creation flows are off.** Three forms
   plus a fourth were published to production
   ([OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md),
   [OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md))
   and the client's marketing team is actively testing. **Anything submitted while
   the automations are off is silently not processed**, and Web-to-Lead has no
   callback to say so.
3. 🔴 **It is not on the manual-steps tracker.** A production configuration change
   with a restoration step belongs on
   [the Manual Steps tracker](../Manual%20Steps%20Pienissimo%20tracker.md). It is not
   there, and neither is the duplicate-rule change.
4. ⚠ **Nobody said which flows.** _"I flussi di creazione account, lead contatti"_
   does not identify metadata. The repository holds **no Flow metadata at all**
   ([OI-402](OI-402%20The%20ticket%20flow%20email%20sender%20was%20changed%20in%20production%20with%20no%20source%20copy.md)),
   so source cannot be used to reconstruct what was disabled.

## 🔴 What is owed

- **A written list of what was switched off**, on the manual-steps tracker.
- **A named owner and a date for switching it back on**, before 14 December and
  before Aurel Mrruku's leave on the 15th.
- **Confirmation of who "Anna" is** and what she actually changed.
- ⚠ **A decision on whether the standard duplicate rules come back at all**, given
  that the design agreed the same day
  ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md))
  depends on them staying off.
