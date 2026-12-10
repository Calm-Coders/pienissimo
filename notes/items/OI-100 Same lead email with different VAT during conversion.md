---
id: OI-100
type: open-item
status: in-progress
owner: Aurel Mrruku
org: ROMI
raised: 2026-08-27
updated: 2026-12-10
depends_on: [OI-72, OI-80]
blocks: [lead-conversion]
source: user question, 2026-08-27 Codex session
---

# OI-100 - Same lead email with different VAT during conversion

Question for Aurel: **when two Leads have the same email but different
`Partita_IVA__c` / VAT numbers, should Lead conversion treat them as the same
person under one Account, or as two different company contexts?**

The current record decides two adjacent rules, but not this conflict:

- [OI-80](OI-80%20Lead%20routing%20queues.md) records the 24 August Lead/Opty
  decision that Form 2 auto-qualifies, reuses an existing Account when the email
  matches, and creates no duplicate Lead when the email matches an existing
  Account or Contact.
- [OI-72](OI-72%20Partita%20IVA%20mandatory%20on%20lead%20forms.md) records
  that Partita IVA is collected on lead forms because it identifies the company
  for Lead-to-Account conversion.
- `DM-04` in
  [pienissimo-requirements.yaml](../../requirements/pienissimo-requirements.yaml)
  says dedupe is by email or phone for forms, and by email + VAT for
  WooCommerce.

The built manual conversion behavior currently matches by Contact email and
prefers a Contact already linked to an Account. It does **not** evaluate VAT.
So a new qualified Lead with an email already present on a Contact can create
only a new Opportunity on that existing Account/Contact, even if the Lead's VAT
points to a different company.

Decision needed before changing the automation:

1. **Email wins:** the same email always reuses the existing Contact/Account,
   even when VAT differs.
2. **VAT wins:** a different VAT creates or reuses a different Account, even if
   the email already exists on another Contact.
3. **Conflict blocks conversion:** if email matches but VAT differs, Salesforce
   should stop or flag conversion and ask the user to choose the correct
   Account/Contact.

Status: waiting for Aurel before adding VAT-based matching, changing duplicate
rules, or changing the Lead conversion Apex.

## 2026-10-16 - Aurel decides that every conversion creates a new Contact

Aurel Mrruku explicitly ruled that Lead conversion must **always create a new
Contact, even when a matching Contact already exists**. The Account continues
to be resolved by VAT; Contact identity is not reused during conversion.

This supersedes both the three undecided options above and the merge behaviour
demonstrated on 24 September. Source was changed in the same session to stop
setting `LeadConvert.ContactId` and to remove the qualification-time
Contact/Account conflict guard. The stock cross-object duplicate rule also
needs to report, but not alert/block, when the new Contact matches an existing
one. The current change was deployed to the partial sandbox on 16 October 2026
(`0AfMA00000CwEwX0AV`).

The Lead after-update trigger now owns all Account email propagation when the
Lead becomes converted: it copies `Lead.Email` into both `Account.Email__c` and
`Account.Lead_Email__c` when each target field is blank. This covers both the
custom queueable and a conversion started manually from CRM, while preserving
existing values. The queueable contains no Account email-population logic.

A post-deployment retry still failed because two active **Contact** duplicate
rules retained an insert alert. The earlier change had covered only the Lead
rule, but `Database.convertLead` creates a Contact and does not expose the
documented internal contact-dedupe bypass. Both Contact rules are therefore
source-controlled as active and report-only on insert: duplicate matches remain
recorded, but they no longer abort Contact creation. Deployed to the partial
sandbox on 16 October 2026 (`0AfMA00000CwE6w0AF`).

## 2026-10-16 - Only Account email propagation remains in Apex

Aurel Mrruku then instructed that the Lead trigger and conversion queueable
return to their prior behaviour except for Account email propagation. The
queueable again reuses an existing Contact when email and phone match inside
the VAT-resolved Account; the qualification-time cross-Account conflict guard
is restored. Only the trigger-based copy from `Lead.Email` into blank
`Account.Email__c` and `Account.Lead_Email__c` remains as new Apex behaviour.

The duplicate-rule correction remains separate: matching records are reported,
but the standard alerts no longer abort record creation. The restored Apex plus
trigger-only email propagation deployed to the partial sandbox under
`0AfMA00000CwGa90AF`.

## 2026-10-16 - Duplicate alerts restored in the sandbox

Aurel Mrruku re-enabled `Alert` alongside `Report` for insert and update on all
three Lead/Contact duplicate rules, then requested a source retrieve. The local
metadata now matches that org state. The restored queueable can still convert
when it finds and reuses the exact Account-scoped Contact; a conversion that
must insert a Contact can still be blocked if a broader platform match fires.

## 2026-10-16 - Alert failure reproduced with synthetic data

A synthetic Account, Contact and Lead were created in the partial sandbox. The
Lead shared its person fields with the Contact but carried a different, unused
VAT, so the queueable could not reuse that Contact inside the resolved Account.
Qualification enqueued conversion; the queueable completed its handled-failure
path and restored the Lead to `New`, unconverted. This confirms that the
restored alerts can still block the new-Contact path.

## 2026-10-19 - VAT-selected Azienda wins across Accounts

Aurel Mrruku ruled the concrete cross-Account case: when the Lead VAT resolves
to Azienda A but the same email and phone identify a Contact under Azienda B,
conversion must continue against Azienda A. It creates a new Contact there and
creates the Opportunity there; the Contact under Azienda B does not block the
conversion.

The qualification-time Contact/Account conflict guard was removed from
`LeadConversionTriggerHandler` and deployed to the Pienissimo partial sandbox
as `0AfMA00000Cx0pt0AB`. `LeadConversionQueueable` remains VAT-first and still
reuses a matching Contact only when that Contact is already under the
VAT-selected Account.

The two active Contact duplicate rules were retrieved from the sandbox before
deployment and are `Allow` + `Report` on insert and update, so they record but
do not block the new Contact. This later org inspection supersedes the final
16 October paragraph above that described those rules as alerting.


## 🟢 2026-10-19 — merged into `DevMain`, and the reported contradiction is withdrawn

**`#104` merged at 12:52 CEST.** The 16/10 sweep reported that this note's
closing sections and
[OI-163](OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)'s
said different things about the duplicate rules — alerting here, report-only
there — and left both alone because the branch was unmerged.

🟢 **Rexhina Hysi resolved it herself in the `2026-10-19` section above**, which
states the later org inspection and names the paragraph it supersedes. The
committed metadata on `origin/DevMain` confirms it: `Allow` + `Report` on insert
and update, on all three Lead/Contact rules. **Report-only. One state, not two.**

⚠ **So the _"Alert failure reproduced with synthetic data"_ section above is
history, not current behaviour** — the alerts it depended on were turned back off
before the branch merged. It is kept because it records a real experiment, but it
no longer describes the system, and it should not be cited as a live failure
mode. It was the standing lead for
[OI-254](OI-254%20Creating%20a%20Referente%20and%20an%20Account%20failed%20for%20the%20client.md),
and that lead is now dead.

## 2026-12-10 - the 16 October ruling does not match the code, and has been reversed in talk

Read at `fba8d60`, `LeadConversionQueueable` **reuses a Contact**: when an Account
resolves, it looks up `buildAccountPersonKey(accountId, email, phone)` and calls
`setContactId` on a hit. 🔴 **So "always create a new Contact" is not what source
does**, and the record has carried that ruling since 16 October.

🔑 **The 10 December design goes further the other way** — a matching Account plus a
matching Contact converts to **Opportunity only**, creating neither
([OI-163](OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md),
[OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)).
Of the three options in this note, that is **option 1, email wins**, scoped within an
Account resolved by VAT.

⚠ **The key is email *and* phone, both required.** `buildAccountPersonKey` returns
null if either is blank, so a form supplying only an email **creates a second Contact
on the same Account** — not what §6.1.1 of the Blueprint promises. **Which of the two
is correct has not been decided.**

⚠ Aurel Mrruku's own worked example on the call is the case this note was opened for:
_"Io Aurel lavoro per Romi … Domani vado a lavorare per un'altra azienda. Compilo il
form … Creo opportunity su Romi?"_ Elena Spini's answer is that the new VAT routes it
elsewhere. **Neither tested it.**
