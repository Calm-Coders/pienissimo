---
id: OI-469
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Paganelli
org: ROMI
raised: 2026-12-29
updated: 2026-12-31
depends_on: [OI-434]
blocks: []
severity: high
uncertain: the message names only "Fabrizio" and the attribution to Fabrizio Paganelli is inferred, not stated - it rests on the named person, on "il tutto in UAT" matching the sheet's In UAT rows, and on the calendar slot the exchange sits inside. A second Fabrizio exists ROMI-side, Fabrizio Mastracci, and the same DM thread carried LIFE365 traffic that day. What "il tutto" covers was never defined. Whether DevMain has ever been deployed to a UAT org is unverified by any run
source: Slack DM D0B5QHS2T7H 2026-12-29 17:05:20 CET, and the thread on 1798560923.019409
---

# OI-469 - The client UAT walkthrough has no date

**The first client walkthrough of UAT proposed anywhere in this record was raised
in a direct message, three hours after the merge that made it possible, and the
question of when it happens was never answered. The internal meeting booked that
afternoon to settle it did not convene.**

## The ask

Elena Spini to Aurel Mrruku, **29 December 17:05:20 CET**:

> _"mi dici solo quando vogliamo far vedere a Fabrizio il tutto in UAT?"_

🔑 It lands **three hours after PR #141 was merged** at 14:05:18Z, the merge that put
five of the sheet's `In UAT` rows onto `DevMain` for the first time
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).

## Nobody answered it

The six messages that follow in the next four minutes are all about the meeting, not
about the date:

> **Elena Spini, 17:04:39:** _"ci serve il meeting?"_
> **Elena Spini, 17:04:59:** _"io sono provata da mille ore di riunione pre-golive"_
> **Aurel Mrruku, 17:06:37:** _"ma io pensavo che facevamo un recap generale oggi"_
> **Aurel Mrruku, 17:06:50:** _"sono già in meeting"_
> **Aurel Mrruku, 17:07:09:** _"m ase non serve latto vostro lasciamo stare"_
> **Aurel Mrruku, 17:07:36:** _"**appena torniamo dalle vacanze abbiamo detto**"_
> **Elena Spini, 17:15:58:** _"non ho mandato meeting no"_

🔴 **The `[PIENISSIMO] - Follow-up Interno` slot booked 16:00–17:00Z did not convene**,
and no calendar invitation was ever sent. No Gemini notes, no Drive folder, no recording
— while the same day's LIFE365 and VISION calls each produced all three.

🔑 **And the client was not there either.** Elena Spini, 17:15:23, asked _"ma c'era
Fabri?"_; Aurel Mrruku replied **"no"** at 17:22:40. ⚠ That exchange is about attendance
at the call Aurel Mrruku was already in; it does not settle which Fabrizio the 17:05
question means.

## Why it matters more than a scheduling note

🔴 **It is the gate between ten `In UAT` rows and the client accepting any of them.**
[The requests tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md) has said
`In UAT` on ten of nineteen rows since 28 December; nobody outside ROMI has seen any of
it, and **no run has ever verified that `DevMain` was deployed to a UAT org at all** —
the only evidence is the sheet's own column. _"Il tutto"_ is undefined, so there is not
even an agreed scope for the walkthrough.

⚠ **Deferred to _"appena torniamo dalle vacanze"_ with no date attached.** ROMI was off
30 and 31 December; the earliest working answer is **Monday 4 January**. Nothing further
was said on 30 or 31 December.

## Related

- [OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md) — the merge this follows
- [the New Requests tracker of 16 December](../The%20New%20Requests%20tracker%20of%2016%20December.md) — the ten rows at stake
- [OI-434](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md) — the triage these rows came from
