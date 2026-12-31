---
id: risk-nightly-push-loss
type: risk
status: open
owner: Aurel Mrruku
org: ROMI
raised: 2026-12-31
updated: 2026-12-31
depends_on: []
blocks: []
severity: high
uncertain: why the push is refused is not established from inside the run - the 29 and 30 December reports both attribute it to an approval policy in the session rather than to git, but no diagnosis exists and nobody has looked. Whether the two lost commits still exist anywhere is unknown; the containers that held them are gone
source: Slack C0BQD34LLF4 2026-12-29 22:47:34 CET and 2026-12-30 22:51:41 CET; git log origin/DevMain
---

# Risk - the nightly write-back is lost when the push is refused

**The nightly `requirements-check` commits its findings and then pushes. When the
push is refused the container is reclaimed with the commit still only local, and
the whole night's work is gone. It has now happened at least four times, twice in
a row, and the only trace left is the Slack report.**

## What is established

🔴 **Two consecutive nightly write-backs were lost.** Both runs posted their report to
`C0BQD34LLF4` and both said the same thing:

> **29 December, 22:47:34 CET:** _"the push was blocked by an approval policy in this
> session, not by git. vault:check passed (775 notes, all links resolve) and the
> write-back is committed locally as **e73addf**, but origin/DevMain is still at
> 38ff03b."_
>
> **30 December, 22:51:41 CET:** _"This is the second night in a row the push was
> refused, and the **fourth loss overall (3/12, 24/12, 29/12, tonight)**… unless someone
> approves the push or re-runs, tonight's write-back goes and the watermark stays at
> 2026-12-28T22:00Z."_

🔑 **It went. Verified from the repository on 31 December:** `origin/DevMain` is at
`38ff03b`, neither `e73addf` nor `fa86ce3` exists on any branch, and the newest note in
`notes/traces/` is still **2026-12-28**. Both commits are unrecoverable — the containers
that held them are ephemeral and have been reclaimed.

## What is actually lost, and what is not

🟢 **The findings survived in Slack.** Both reports are long and specific, so the next
run can re-sweep the same window and reconstruct them. That is what the 31 December run
did, and it is why `OI-469` exists at all.

🔴 **But the loss is not free:**

- **A re-sweep is not a replay.** Anything that was visible on 29 or 30 December and has
  since changed, been deleted or scrolled out of reach is gone for good.
- **The watermark does not advance**, so every subsequent run re-does the same days until
  one of them lands. Three nights of work have now been spent on the same three days.
- 🔑 **The id space drifts.** The 29/12 run allocated `OI-469`, told the team so, and
  lost it; the 30/12 run re-used `469` for the same fact rather than minting `470`,
  reasoning that the alternative was a repository disagreeing with what the team had been
  told. This run did the same. **A third of this record's id discipline now depends on
  reading Slack**, and `AGENTS.md` forbids renumbering, so a wrong guess here is
  permanent.

## What has not been done

🔴 **Nobody has diagnosed it.** Both reports name an approval policy in the session
rather than git, but neither run could see the policy, and no human has answered. It is
listed under "needs a human" on three consecutive nights with no reply.

⚠ **There is no fallback.** The run has no way to persist a write-back other than the
push — no branch it is allowed to force, no artifact, no attachment. When the push is
refused the only durable output is the Slack message, which is prose, not a repository
state.

## Related

- [the retrieval and write protocol](../Retrieval%20and%20write%20protocol.md) — the write-back this risk defeats
- [the trace note of 28 December](../traces/Source%20trace%202026-12-28%20nightly.md) — the watermark that has not moved since
