---
id: OI-163
type: open-item
status: in-progress
owner: Aurel Mrruku
with: Elena Spini
org: ROMI
raised: 2026-09-22
updated: 2026-12-10
depends_on: [OI-149]
blocks: [go-live]
severity: gating
source: notes/meetings/2026-09-22 Update Interno Aurel Elena.md
---

# OI-163 - Lead conversion has no agreed duplicate rule

**Raised by the developers during testing on 22/09**, relayed by Aurel Mrruku at
[the internal update](../meetings/2026-09-22%20Update%20Interno%20Aurel%20Elena.md).
**Lead and Opportunity UAT is 24 September.**

Conversion creates **Account + Contact + Opportunity**. What happens when the
counterpart already exists is undefined.

| Case                                            | Behaviour                                |
| ----------------------------------------------- | ---------------------------------------- |
| Account already exists                          | the contact attaches to it — both agreed |
| **Contact exists, different `partita IVA`**     | undecided                                |
| **Contact exists, different `ragione sociale`** | undecided                                |
| **Same P.IVA, two different ragioni sociali**   | undecided                                |
| **Same ragione sociale, two different P.IVA**   | undecided                                |

Aurel Mrruku: the same contact on two accounts _"non può essere. Non ha senso."_

## The working direction, not yet a decision

**Deduplicate on `partita IVA` alone**, not on the pair with `ragione sociale`:

- the P.IVA is also what drives the **Anticipay** call at first order, so two
  accounts with the same P.IVA must not exist;
- a typo is far likelier in the company name than in the VAT number — Elena Spini:
  _"è più facile sbagliare a scrivere qualcosa di diverso sulla ragione sociale che
  sulla partita IVA"_;
- ⚠ **the behaviour already happens this way**: the 21/09 Anticipay test attached to
  the pre-existing account carrying that P.IVA, and that was the reason.

## Why it is gating

- **Conversion uses custom trigger logic with deduplication**, not the standard
  component ([OI-149](OI-149%20Two%20Lead%20record%20types.md)), so there is no
  platform default to fall back on.
- Rejecting a Lead leaves it **stuck in its state** with no defined exit. Elena
  Spini's only concrete proposal was an error message; Aurel Mrruku's objection:
  _"rimarrai in quello stato."_
- Lead data quality is **deliberately unconstrained** — leads arrive from public
  forms. Aurel Mrruku: _"sulla qualità dei dati me ne frego."_
- The client has never been asked. Elena Spini's plan is to raise it **as a point of
  attention during UAT**; Aurel Mrruku's position is that the case will certainly
  occur, because a mistyped ragione sociale or P.IVA is routine.

## Open

- 🔴 **Rule the duplicate cases before 24 September**, or accept that UAT will hit
  them live.
- 🔴 **Define the failure path** for a Lead that cannot convert.
- ⚠ No register row covers Lead deduplication.

## 🟢 2026-09-24 — a duplicate rule exists, it fired in front of the client, and the client approved it

**The question this note raised was answered by demonstration rather than by ruling.**
At [UAT: Lead e Opportunità](../meetings/2026-09-24%20UAT%20Lead%20e%20Opportunita.md)
`00:29:22`–`00:33:41`, Aurel Mrruku converted a direct lead and the duplicate check
stopped him.

What it does, in his own description:

> _"Qua ha fatto il check sul nome, sulla mail, se esisteva già una mail sui lead oppure
> sui contatti oppure sui account, ti dà l'indicazione che guarda che hai un duplicato"_

and the dialogue offered:

> _"Ho trovato un account simile al tuo… vuoi mettere il contatto sotto quell'account
> oppure vuoi creare un nuovo account?"_

🟢 **Fabrizio Paganelli walked the behaviour back and confirmed it:**

> _"quindi quando si converte il lead fa la verifica se c'è già l'azienda, la verifica se
> c'è già il contatto, se sono presenti si fa il merge, se sono assenti ti dà la
> possibilità di creare"_

Aurel Mrruku chose merge; the conversion produced a contact, an account and a
`Vendita Standard` opportunity at state `Qualificato`.

### What this closes and what it does not

- 🟢 **Matching criteria are established**: name and email, evaluated across **Leads,
  Contacts and Accounts**.
- 🟢 **The client has now seen it and accepted it.** This note's open item _"the client has
  never been asked"_ is discharged: the rule was shown during acceptance and validated by
  the client's own referent.
- ⚠ **A clean end-to-end run was still owed.** Aurel Mrruku: _"Poi facciamo un giro pulito
  con un vostro nome, così siamo sicuri"_; Elena Spini agreed. The session's action items
  carry it as **_"\[Il gruppo\] Eseguire test completi… con dati reali"_**. Nothing
  records it being done.
- 🔴 **The failure path is still undefined.** Nothing establishes what happens to a Lead
  that cannot convert — the merge-or-create dialogue assumes a human is present, and the
  record holds no ruling for the unattended case.
- ⚠ **P.IVA is not part of the match.** Aurel Mrruku creating a Standard lead at
  `00:44:08`: _"Come partita IVA metto questa roba qua. Non abbiamo nessun controllo per
  il momento."_ The check runs at account creation, against Mexal and Anticipay. This
  note's original worry — a mistyped P.IVA or ragione sociale — is unaddressed by the
  name-and-email rule.
- ⚠ Still no register row covers Lead deduplication.

## 2026-10-16 - ROMI replaces merge with create-new

Aurel Mrruku explicitly changed the conversion rule: **every Lead conversion
creates a new Contact, even if an existing Contact matches**. Account selection
remains VAT-first. This supersedes the merge-or-create behaviour demonstrated
to and accepted by Fabrizio Paganelli on 24 September.

The source now omits `LeadConvert.ContactId` and removes the earlier
qualification-time Contact/Account conflict guard. The stock
`Lead.Standard_Rule_for_Leads_with_Duplicate_Contacts` is source-controlled as
active and report-only on insert so the standard alert does not abort the
asynchronous conversion. The current source was deployed to the partial sandbox
on 16 October 2026 (`0AfMA00000CwEwX0AV`; the duplicate rule was unchanged in
this final two-class deployment).

## 2026-10-16 - Apex conversion behaviour restored

Aurel Mrruku instructed that the trigger and queueable return to their previous
conversion behaviour, retaining only the new Account email propagation. The
queueable therefore again reuses an Account-scoped Contact matched by email and
phone, and the qualification-time cross-Account guard is restored. The Contact
and Lead duplicate rules remain report-only on insert so a reported match does
not independently abort conversion. Deployed to the partial sandbox under
`0AfMA00000CwGa90AF`.

## 2026-10-16 - Alert behaviour restored by Aurel

Aurel Mrruku re-enabled `Alert + Report` on insert and update for the three
Lead/Contact duplicate rules in the partial sandbox. The retrieved source now
matches the org. Exact Account-scoped Contact matches are reused by Apex, but a
new Contact insert remains exposed to platform duplicate alerts.

## 2026-10-19 - Cross-Account conflict no longer blocks conversion

Aurel Mrruku ruled that VAT selects the destination Azienda even when the
Lead's email and phone match a Contact under another Azienda. Conversion must
create a Contact and Opportunity under the VAT-selected Azienda instead of
raising the cross-Account conflict error.

The conflict guard and its unused lookup helpers were removed from
`LeadConversionTriggerHandler` and deployed to the Pienissimo partial sandbox
as `0AfMA00000Cx0pt0AB`. The queueable continues to reuse an exact
email-and-phone Contact only inside the VAT-selected Account. A fresh metadata
retrieve confirmed that both active Contact duplicate rules are `Allow` +
`Report`, not blocking alerts; this supersedes the 16 October alert-state
description above.


## 🟢 2026-10-19 — the contradiction with OI-100 is closed, by the author, and it is now in `DevMain`

**The 16/10 sweep reported that this note and
[OI-100](OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md)
ended in contradictory states on an unmerged branch, and deliberately did not
edit either. Both conditions have changed: the branch merged, and Rexhina Hysi
resolved the contradiction herself before it did.**

🟢 **The resolution is explicit in both notes.** The `2026-10-19` section above
closes with _"a fresh metadata retrieve confirmed that both active Contact
duplicate rules are `Allow` + `Report`, not blocking alerts; this supersedes the
16 October alert-state description above"_, and OI-100's matching section says
_"this later org inspection supersedes the final 16 October paragraph above that
described those rules as alerting"_. **Later evidence wins and both notes say
which paragraph it beats** — so the record is now consistent without this sweep
touching the authored text.

🟢 **And the committed metadata agrees.** Verified on `origin/DevMain` tonight,
all three rules:

| Rule | `actionOnInsert` | `operationsOnInsert` | `isActive` |
| --- | --- | --- | --- |
| `Contact.Standard_Contact_Duplicate_Rule` | `Allow` | `Report` | `true` |
| `Contact.Standard_Rule_for_Contacts_with_Duplicate_Leads` | `Allow` | `Report` | `true` |
| `Lead.Standard_Rule_for_Leads_with_Duplicate_Contacts` | `Allow` | `Report` | `true` |

**So the state is report-only, in the notes, in the source and in the sandbox
retrieve — three ways.** The 16/10 report that a human had to choose between two
states is withdrawn: there is one state and it is this one.

## 🟢 The gating work merged

**PR `#104` merged at 12:52 CEST** (`926195c`), bringing `Devmain_LeadFix` into
`DevMain` with the two duplicate rules, the two notes and the conversion Apex.
Inside it, `64a51b2` (11:20 CEST) **removes 154 lines from
`LeadConversionTriggerHandler.cls`** — the qualification-time cross-Account
conflict guard and its unused lookup helpers — under Aurel Mrruku's 19/10 ruling
that **VAT selects the destination Azienda even when email and phone match a
Contact under a different one.** Deployed to the partial sandbox as
`0AfMA00000Cx0pt0AB`.

🟢 **This row has been `gating` since September and a blocked Lead conversion is a
go-live path. It is now in the integration branch**, which is the first time any
of it has been.

## 🔴 What remains open

- 🔴 **Still no register row covers Lead deduplication.** Four rulings have now
  been made by one person in four days (16/10 ×3, 19/10 ×1), each superseding the
  last, and **none of them is in `requirements/pienissimo-requirements.yaml` or
  in either prose document.** The behaviour the client accepted on 24 September —
  merge-or-create — was reversed, restored and reversed again without the client
  being told.
- 🔴 **No test covers any of it.** `#104` ships Apex changes with no test class,
  per the standing instruction that none is written here; recorded as an absence.
- ⚠ **P.IVA is still not part of the match**, as this note has said since
  September.
- ⚠ **Four reversals in four days is itself the finding.** A human should decide
  whether the current rule is final, because the next sweep cannot tell a
  settled design from the fifth iteration.

## 2026-12-10 - 🔑 answered, seventy-nine days later, under client pressure

The question in the table above was settled on
[the 10 December internal call](../meetings/2026-12-10%20INTERNA%20PIENISSIMO%20Interno.md),
because the client's project lead demanded to see the behaviour the same afternoon.

**The agreed rule:** let every form Lead in, then a **trigger on Lead** checks for an
Account with that Partita IVA **and** a Contact with that email beneath it; if both
match, convert to **Opportunity only** — _"non ti fa una conversione a tre, quindi
contatto, account, opportunity, ma solo opportunity"_. Record type **`Standard`**;
**owner and agent from the Account**. No VAT match leaves it a Lead — Elena Spini:
_"tutto ciò che non c'è match tra partita IVA e email del contatto per me è lead"_.

🔑 **The "working direction" above — deduplicate on Partita IVA alone — is what was
adopted**, with email used to identify the Contact rather than the company.

🔑 **And it was already a written commitment.** Elena Spini read §6.1.1 of the
Blueprint out mid-call: _"Se invece un cliente già esistente manifesta una nuova
richiesta, questa entra direttamente come opportunità senza passare da nuovo lead"_,
with _"matching su email + partita IVA"_. 🔴 Aurel Mrruku had just said _"Non ce
l'hai per scritto"_.

🔴 **Still gating, for three reasons** carried in
[OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md):
the Contact match in code requires email **and** phone, not email; the actual blocker
at form entry is ROMI's own Apex guard
([OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md));
and the build is planned straight into production on 11 December.

⚠ **It also contradicts
[OI-100](OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md)**,
where Aurel Mrruku ruled on 16 October that conversion must always create a new
Contact.
