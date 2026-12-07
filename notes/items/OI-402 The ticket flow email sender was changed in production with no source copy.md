---
id: OI-402
type: open-item
status: open
owner: Fabrizio Mastracci
with: Elena Spini, Aurel Mrruku
org: ROMI
raised: 2026-12-07
updated: 2026-12-07
depends_on: []
blocks: []
severity: medium
requirement:
uncertain: who made the change and in which org is not stated - the recap says only "e stato cambiato". The sending address is quoted from the recap mail; nothing in this session inspected the flow metadata or the org. Whether the address is a verified Salesforce org-wide address, a Marketing Cloud sending identity or a Google Workspace alias is not stated anywhere
source: Gmail thread 1a251837bca62ecf, 2026-12-07 17:18:05Z
---

# OI-402 - The ticket flow email sender was changed in production with no source copy

**Two live ticket flows had their sending identity changed from a named individual
to a brand mailbox, agreed verbally in the 3 December client session and reported
four days later. The change is real and sensible. The problem is that this
repository holds no Flow metadata at all, so there is no version of either flow
that a deployment could carry, review or roll back.**

## What changed

Fabrizio Mastracci's recap mail to Pienissimo,
**7 December 2026 17:18:05Z** (`[ROMI-PIENISSIMO]` recap of 03-04/12), item 2
under 03/12:

> _"Come concordato in sessione, nei flussi **"Invio Richiesta conferma biglietto"**
> e **"Invio Biglietto assegnato"** il mittente è stato cambiato da **Giuliano
> Lanzetti** a **"Pienissimo Eventi" (info@mail.pienissimo.com)**."_

| | Before | After |
| --- | --- | --- |
| Sender | Giuliano Lanzetti (a person) | **Pienissimo Eventi** |
| Address | not stated | `info@mail.pienissimo.com` |
| Flows | `Invio Richiesta conferma biglietto`, `Invio Biglietto assegnato` | both |

🟢 **On its merits this is a correction, not a regression.** Giuliano Lanzetti is
the client's commercial lead who **resigned** — recorded on 12 November — so
customer-facing ticket mail was going out over the name of someone who had left.
Sending as a brand mailbox is the right answer and the client agreed it in the
room.

## 🔴 Why it is an item anyway

**`force-app/` contains no `flows/` directory and no `*.flow-meta.xml` file —
zero, project-wide.** Verified in this session against `DevMain` at `0376c61`.
So:

- **the change exists only in the org.** There is no diff, no reviewer, no commit
  and no rollback path for either flow;
- **nothing records which org it was made in.** The recap does not say, and
  `requirements-check` is read-only on the org, so this session did not look. The
  3 December session was a production demo, so production is the likely answer and
  **that is an inference, not a fact**;
- **it is a manual production step** of exactly the kind the manual-steps tracker
  exists for, three days before a migration load and four working days before
  adoption on 14 December ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

This is the standing pattern, not a new one — see
[the risk that the Biglietto Apex stack is not in source control](../risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md),
[the Mexal order integration existing only in the org](../risks/Risk%20-%20the%20Mexal%20order%20integration%20exists%20only%20in%20the%20org.md)
and [the Flow deleted with no source copy](../risks/Risk%20-%20a%20second%20Flow%20was%20deleted%20with%20no%20source%20copy.md).
🔑 **What is new is that an agreed client-facing behaviour change now sits in that
gap**, rather than only historical build work.

## What the address implies and nobody has confirmed

`info@mail.pienissimo.com` is on the **`mail.` subdomain**, which is the pattern of
a dedicated sending domain rather than the client's ordinary mailbox. ⚠ Nothing in
any reachable source states:

- whether it is a verified org-wide email address, a Marketing Cloud sending
  identity, or a Workspace alias;
- whether SPF, DKIM and DMARC are aligned for it, which decides whether ticket mail
  lands or is filtered;
- **who receives replies.** A ticket-confirmation request invites a reply; a brand
  mailbox nobody reads is worse than a named sender.

🟢 Email dispatch in production remains gated by an allow-list of named addresses
(recorded on [the lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)),
so a misconfiguration cannot reach the client's customers yet. ⚠ **That gate comes
off at go-live.**

## 🔴 What is owed

- **Which org the change was made in**, and whether the other environments match.
- **Whether `info@mail.pienissimo.com` is authenticated for sending**, and who
  monitors the inbox.
- **A decision on Flow source control.** Either these flows come into
  `force-app/` or the repository stops claiming to be the delivery artifact for
  them; the current state is neither.
- An entry on the manual-steps tracker, since this is a production change made
  outside a deployment.
