---
id: OI-416
type: open-item
status: open
owner: Fabrizio Paganelli
with: Aurel Mrruku, Elisa Migliano
org: both
raised: 2026-12-10
depends_on: [OI-290, OI-407]
blocks: [go-live]
severity: high
updated: 2026-12-11
uncertain: the referenti mail carries no attachment id and a body size consistent with text only, so the file is absent from this mailbox; whether it was sent elsewhere or simply forgotten is unknown. Both mails were still unread at the close of this window and neither has a reply
source: Gmail thread 1a25f187a71a2ad1 2026-12-10 08:36:07Z
also_source: Gmail thread 1a25f2b30c951fb1 2026-12-10 08:56:32Z
---

# OI-416 - The referenti export was announced with no file and the locali list is unloaded

**Two of the four registries the migration needs did not land. The referenti mail
says the file is attached and nothing is attached; the locali list did arrive and
nothing has been done with it. The freeze is 11 December.**

## Referenti - announced, not delivered

Fabrizio Paganelli, **10 December 08:36:07Z**, subject `Anagrafica REFERENTI`:

> _"Buongiorno, vi giro i referenti"_

🔴 **The message carries no attachment.** Body and size are consistent with text
only. It is **still unread** and **unanswered** at the close of this window, and no
later mail in the thread supplies the file.

🔑 **Referenti is the largest load in the migration** - the order of fifty thousand
rows by the project's own record
([OI-290](OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md)),
with the placeholder-VAT handling of
[OI-352](OI-352%20Referenti%20leads%20were%20loaded%20with%20a%20placeholder%20company%20and%20no%20VAT%20value.md)
and the marketing-lead route of
[OI-351](OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md)
still attached to it.

## Locali - delivered, not loaded

Elisa Migliano, **10 December 08:56:32Z**, subject `LISTA LOCALI AGGIORNATA`:

> _"In allegato la lista locali aggiornata"_

`Lista_Locali_con_Mexal_10.12.xlsx` is attached, keyed on the Mexal code. 🔴 **No
reply, no load report, no mention on the internal call**, where only accounts and
orders were discussed. The mail is **still unread**.

⚠ **The locali load has a known exclusion rule**: locali without a Mexal customer
code are not loaded
([OI-333](OI-333%20Locali%20without%20a%20Mexal%20customer%20code%20will%20not%20be%20loaded.md)).
Nobody has said whether this file satisfies it.

## ⚠ Articoli - answered, not delivered either

Fabrizio Paganelli, **08:23:57Z**, subject `Anagrafica ARTICOLI`:

> _"gli articoli, se non ricordo male, sono già sincronizzati con mexal"_

🟡 That is probably right - the article registry comes through the Mexal sync - but
it is an assertion from memory, with the hedge in it, and no verification followed.
⚠ It also sits against the long-standing gap that most products were inactive
([OI-366](OI-366%20Most%20Salesforce%20products%20are%20inactive%20so%20WooCommerce%20orders%20fail%20the%20product%20code%20match.md)).

## 🔴 Why this is an item

1. 🔴 **Two of the four registries are not in.** The client's plan is exports on the
   10th, migration on the 11th, live on the 14th
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
   One day covers both missing loads.
2. 🔴 **Orders loaded before their referenti.** 177 orders went into production with
   their tickets ([OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)).
   The referente is who receives the nomination mail
   ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)),
   so tickets now exist on accounts whose contacts are not loaded.
3. ⚠ **Nobody has asked for the missing file.** The mail is a day old, unread, and
   the gap was not raised on the call or in the DM.

## 🔴 What is owed

- **The referenti file**, asked for explicitly.
- **A load report for the locali list**, or a decision to defer it.
- **A verification that the article registry really is in sync**, rather than an
  assertion from memory.

## 🔴 2026-12-11 - a second day, and the tutors go live without the referenti

**Nothing changed.** No referenti file arrived, nobody asked Fabrizio Paganelli for it,
and no load report exists for the locali list. The two mails of 10 December —
`Anagrafica REFERENTI` with no attachment, and `LISTA LOCALI AGGIORNATA` with
`Lista_Locali_con_Mexal_10.12.xlsx` — are **still unread** in the mailbox, and neither
appears in any mail, chat message or Drive file in this window.

🔴 **The freeze passed and go-live was declared anyway.** Elena Spini's mail of
17:18:35Z says _"tutta la migrazione e stata conclusa"_ and sets the tutors working on
**Monday 14 December**
([OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)).
🔴 **So two of the four registries the migration was defined around are not in the
system on the day the users arrive**: the tutors will open companies with their orders,
their tranches and their tickets, and **without their referenti** — the contacts a
tutor actually telephones.

⚠ **The articoli registry remains asserted in sync from memory** — _"se non ricordo
male"_ — and was never verified. ⚠ **The locali list is in Drive as a mail attachment
and nothing has been done with it**, which is also where
[OI-333](OI-333%20Locali%20without%20a%20Mexal%20customer%20code%20will%20not%20be%20loaded.md)
left the previous one.

🔴 **This is now the cheapest open item on the project and the least excusable:** one
mail asking for a missing attachment, unsent for two days across a go-live.
