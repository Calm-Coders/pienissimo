---
id: OI-450
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Mastracci, Aurel Mrruku
org: both
raised: 2026-12-17
updated: 2026-12-17
depends_on: [OI-340, OI-423]
blocks: [OI-449]
severity: high
uncertain: how many contacts are affected is not stated anywhere and no org count was taken. Whether the WhatsApp channel requires the prefix, or whether the flow's entry criteria do, is not distinguished in the source. That this is also the cause of the consent-flow failures is a reading of two facts side by side, not a stated finding
source: Slack C0C38JJ9D1T 2026-12-17 12:26:42-12:58:49 CET
---

# OI-450 - The migrated contacts carry no international dialling prefix

**The telephone numbers that came out of Zoho have no international prefix, they were
imported exactly as they arrived, and that is why the ticket sends do not start. ROMI
has confirmed the origin and said it cannot fix it.**

## What was established

Fabrizio Mastracci, **12:26:42 CET**, relaying the client:

> _"Mi dicono: **'Ma i nostri contatti non hanno tutti +39'**"_

Elena Spini, **12:47:04** then **12:48:21**:

> _"dipende da come ce li hanno passati"_ → 🔑 _"**confermo che loro su Zoho li avevano
> cosi e noi quello abbiamo importato**"_

and at **12:51:44** Fabrizio Mastracci drew the line: _"Io posso permettere che i
contatti entrino nel flow, **sui prefissi non posso fare niente**"_. Elena Spini
accepted that: _"sisi quello va bene"_.

🔑 **So the data is as the client gave it, the import is faithful, and the defect is in
the data, not in the migration.** 🔴 **And it is unowned**: the only person who looked at
it says it is not his, and nobody else was assigned.

## 🔑 The likely second consequence

⚠ **Not stated by anyone, offered here as a reading.** The
`Update_Lead_Consent` flow has failed in production on _"L'indirizzo non e valido"_ since
11 December and produced **253 notifications on 16 December alone**
([OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)).
A consent record on a contact point whose number has no country prefix is exactly the
shape of that error, and the 16 December burst is consistent with a bulk pass over the
migrated contact set. **Nothing in any source connects the two; both the prefix finding
and the consent failures have been handled by different people who have not spoken.**

## Why it matters

1. 🔴 **It blocks the ticket sends**
   ([OI-449](OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md))
   and therefore the January Academy dispatch.
2. 🔴 **It is a migration-quality finding that no migration record carries.** The data
   handover of 12-13 November was signed off; nothing in that sign-off tested whether a
   phone number was dialable.
3. ⚠ **A remediation is a data operation on production contacts** — normalising
   `+39` onto every Italian number — which nobody has proposed, scoped or authorised.

## What is owed

- **A count**: how many contacts are affected.
- **A decision**: normalise the data, or relax what the flow and the WhatsApp channel
  require.
- **An owner.** There is none today.
