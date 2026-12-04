---
id: OI-401
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku, Anita Aga
org: ROMI
raised: 2026-12-04
updated: 2026-12-04
depends_on: [OI-398]
blocks: []
severity: medium
uncertain: no API name, no object-level detail beyond "sul lead", and no reason given for why marketing needs it. Nobody acknowledged the request in any source read, and it is not in the 4/12 commit or pull request
source: Slack C0C38JJ9D1T 2026-12-04 12:43:53 CET
---

# OI-401 - Marketing asked for a Nome form field on the Lead

**A one-line field request, made in the marketing group DM on 4 December and not
answered or built.**

Fabrizio Mastracci, **4 December 12:43:53 CET**, appended to the thread about the
campaign record type and the marketing user:

> _"Aggiungo anche che serve un campo che si chiama **Nome form** e che si trova
> **sul lead**, formato **testo** e **facoltativo**"_

## What it specifies, and what it does not

| Given | Not given |
| --- | --- |
| Label: **Nome form** | API name |
| Object: **Lead** | field length |
| Type: **text** | whether it is populated by the flows or by hand |
| Required: **no** | why marketing needs it, and what reads it |

## Why it is probably not cosmetic

⚠ **It arrives the same day as two public forms that both create Leads**
([OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md)),
and a field recording _which form_ a Lead came from is exactly what a multi-form
lead-capture setup needs for attribution. **That connection is an inference** — the
message does not make it, and nobody in the thread responded to the request at all.

🔴 **It was not built.** The only commit in this window
([PR #133](https://github.com/Calm-Coders/pienissimo/pull/133), 4/12 17:04:15Z) adds
the Campaign `Marketing` record type and touches one permission set; there is no
Lead field in it.

## 🔴 What is owed

- **An acknowledgement and an owner.** The request is sitting unanswered in a DM.
- **The API name and who populates it**, before it is created, so it does not become
  a second untracked field in production.
- **A requirement id**, or an explicit decision that it is a minor admin change.
