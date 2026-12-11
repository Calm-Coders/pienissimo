---
id: OI-412
type: open-item
status: resolved
owner: Aurel Mrruku
with: Elena Spini, Rexhina Hysi
org: ROMI
raised: 2026-12-10
depends_on: [OI-399]
blocks: [OI-414, go-live]
severity: gating
updated: 2026-12-11
requirement: DM-04
uncertain: the Salesforce error mail proves the Apex guard fired on 10 December at 14:51:57Z; whether a Contact-level duplicate rule ALSO blocks other submissions - the DUPLICATES_DETECTED recorded in OI-399 - is not disproved by it. Both may be live. No production inspection was made by this sweep
source: Gmail thread 1a260708c9ad8d94 2026-12-10 14:51:57Z
also_source: force-app/main/default/classes/LeadConversionTriggerHandler.cls lines 3 and 199-213 at fba8d60
---

# OI-412 - The form Lead block is ROMI own Apex guard not a standard duplicate rule

**A public form submission failed in production on 10 December. The record has
carried this failure as a standard Salesforce duplicate rule since 4 December. It is
not: the error comes from ROMI's own Apex in this repository, and the remedy agreed
hours later - switching the standard duplicate rules off - does not touch it.**

## 🟢 Resolved 11 December - the guard is removed in production

The decision owed below was taken in code: **remove it**. PR #135 (`Lead_Modifications`,
Anita Aga, merged into `DevMain` at 14:43Z) deletes `preventDuplicateOpenLeads` and the
`before insert` / `before update` trigger events. It went into **Pienissimo Prod** at
**14:49:09Z** (deploy `0AfSW000001P0PF0A0`, quick deploy of validation
`0AfSW000001P0Nd0AK`, `RunSpecifiedTests` on `CrmAutomationTest`, 14/14 passed). The
Prod bodies were read back afterwards and match `DevMain`.

- ⚠ **It is removed for every Lead, not only form Leads.** A manual Lead with the
  same VAT, or the same email and phone, as an open Lead now saves as well.
- `CrmAutomationTest.duplicateOpenLeadIsRefused` asserted the guard and failed the
  first Prod validation; it is now `duplicateOpenLeadsAreSaved`.
- Still open elsewhere: the standard duplicate rules and the switched-off creation
  flows ([OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)),
  and the form-entry behaviour itself
  ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)).
  A rejected submission still has no callback path.

## The error, verbatim

Salesforce flow error mail, **10 December 14:51:57Z**, flow
`Richiesta Info Diretta 15/12/2026 Flow` (`flow_zyAlYxHEiBdYo9a9`, public-based flow,
version 1, Active), org `Pienissimo srl`, run as **Tech Romi**:

> Errore nell'elemento **`Create_Lead`** (FlowRecordCreate).
>
> `FIELD_CUSTOM_VALIDATION_EXCEPTION: Esiste gia un Lead aperto con la stessa Partita
IVA oppure con la stessa email e lo stesso telefono.`

## 🔑 Where that message lives

**In this repository**, at `fba8d60`:

- `force-app/main/default/classes/LeadConversionTriggerHandler.cls:3` -
  `private static final String DUPLICATE_LEAD_ERROR = 'Esiste gia un Lead aperto con la stessa Partita IVA oppure con la stessa email e lo stesso telefono.';`
- the same class, line 213 - `leadRecord.addError(DUPLICATE_LEAD_ERROR);`

The guard queries **open, unconverted Leads only** (`WHERE IsConverted = false`) and
blocks the insert when either key collides:

| Key    | Built from                                 | Fires when                                    |
| ------ | ------------------------------------------ | --------------------------------------------- |
| VAT    | normalised `Partita_IVA__c`                | an open Lead has the same VAT                 |
| person | normalised email **`\|`** normalised phone | an open Lead has the same email **and** phone |

⚠ `buildPersonKey` returns null unless **both** email and phone are present, so a
form that collects email alone can only ever collide on VAT.

## 🔴 Why this matters today

1. 🔴 **It is Lead-versus-Lead, not Lead-versus-Contact.** The diagnosis in the
   record - and the one Aurel Mrruku gave Elena Spini in writing at 15:36:43 CET,
   _"se esiste già un contatto e da un form arriva un lead con la stessa mail, il
   lead non viene creato. Il flow si blocca con `DUPLICATES_DETECTED`"_ - describes a
   different mechanism from the one that actually fired ninety minutes earlier.
2. 🔴 **_"La validation rule e standard, non abbiamo creato noi nada"_**
   (15:53:34 CET) **is wrong.** It is ROMI's Apex, it is in source, and it is
   version-controlled here.
3. 🔴 **The agreed remedy does not clear it.** The design settled on the 17:12 CET
   call ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md))
   is to lower the **standard** duplicate rules and add a Lead trigger. **With this
   guard in place, a second enquiry from a company that already has an open Lead
   still fails**, and the form still has no callback to report it.
4. 🔴 **The repository holds no Account duplicate rule.** `force-app/main/default/duplicateRules/`
   contains exactly three: one on Lead (duplicate Contacts) and two on Contact. The
   instruction issued at 17:51 CET - remove the duplicate rules _"ne account dhe
   contact"_ - names an Account rule that is not in source.
5. ⚠ **A fourth public form exists.** `Richiesta Info Diretta 15/12/2026` is a
   date-named flow not previously in the record, alongside the three in
   [OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md).

## 🔴 What is owed

- **A decision on the Apex guard**: keep it, scope it to non-form entry, or remove
  it. It is the actual blocker and nobody has discussed it.
- **A corrected statement to whoever was told the cause** - the record, the client
  demo and the instruction to the developer all rest on the wrong mechanism.
- **Confirmation of which rules are actually active in production**, since
  [OI-307](OI-307%20The%20Lead%20import%20needs%20the%20duplicate%20rules%20disabled.md)
  already planned to disable them for the import and nothing records them coming
  back on.
- ⚠ **A path for a rejected form submission.** Web-to-Lead has no callback -
  _"non possono gestire errori per causa di duplicate rules"_ - so every rejection
  is silent for the customer and invisible to the client.

## 🔴 2026-12-11, 16:45 CET - the client was told the guard still exists

**Twenty-five minutes after the release that removed it**, on
[the client session](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md),
Aurel Mrruku cited this guard to the client as a live constraint and designed around
it:

> _"partita IVA in teoria tu lo puoi mettere nascosto, **ma non e un valore statico**
> … devi fare un valore dinamico, per esempio, mettere il daytime, quindi il momento
> in secondi quando e stato creato questo lead … **Perche noi facciamo un check su
> partita IVA quando si genera un lead. Non puoi avere due lead praticamente con la
> stessa partita IVA.**"_

🔴 **The check he describes is this item, and `f7874da` removed it at 15:51:52+01:00.**
`LeadConversionTriggerHandler.cls` at `89da79f` contains no `addError` and the message
string is gone from the repository.

Matteo Distaso accepted the instruction and said he would implement it. 🔴 **So the
client is now building production forms to a rule that no longer exists, and the
work-around it dictates — a unique invented VAT per submission — defeats the Account
match that the whole design depends on.** The consequence is tracked as
[OI-419](OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md).

⚠ **This note stays `resolved`** — the guard is gone, which is what it records. What is
owed now is a corrected statement to the client, and that is OI-419's.
