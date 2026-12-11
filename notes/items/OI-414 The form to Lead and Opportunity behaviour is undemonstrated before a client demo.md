---
id: OI-414
type: open-item
status: in-progress
owner: Aurel Mrruku
with: Elena Spini, Sabatino Rinaldi, Rexhina Hysi
org: both
raised: 2026-12-10
depends_on: [OI-163, OI-412]
blocks: [go-live]
severity: gating
updated: 2026-12-11
requirement: DM-04
uncertain: what is already built versus what will be built on 11 December is stated both ways inside one hour of the same call. Aurel Mrruku first says the trigger must be written - "Domani faccio un trigger" - then, at 00:40, that it already works - "e' gia' cosi'". The code supports the second reading for the Account path and contradicts it for the Contact path. Who wrote the Web-to-Lead work is attributed by Aurel Mrruku to "Regina", read as Rexhina Hysi
source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:10-00:50
also_source: Gmail thread 1a260f40f91f7f95 2026-12-10 17:15:36Z
---

# OI-414 - The form-to-Lead and Opportunity behaviour is undemonstrated before a client demo

**Pienissimo's project lead escalated on 10 December that the marketing team cannot
say what happens when someone fills in a public form. Neither the ROMI project
manager nor the ROMI technical lead could say either. A client meeting to show them
was booked for 11 December 16:00 CET, and the work it will show is to be written and
tested in production that afternoon.**

## The escalation

Sabatino Rinaldi, relayed live by Elena Spini reading his message, `00:35`:

> _"sono qui con i ragazzi del marketing che mi stanno dicendo che durante la
> formazione … non hanno idea di come si faccia in modo che dalla generazione di un
> form … come quel contatto che compila il form arriva nello stato nuovo lead o come
> ci siamo detti che se è già un account entri nello stato nuova opportunità"_
>
> _"Quindi lui lo vuole vedere ora."_

🔴 **Neither side of ROMI knew.** Elena Spini, `00:47`: _"L'abbiamo fatto, non lo
sappiamo, **non lo sapevamo neanche noi**, ma lo scopriremo domani insieme e glielo
facciamo vedere."_ Aurel Mrruku: _"Ma l'ha fatto **Regina**, non è che l'abbiamo
fatto io e te."_ ⚠ Read as **Rexhina Hysi**; she was not on the call.

## 🔑 The written commitment Elena Spini found mid-call

Aurel Mrruku's position was that the behaviour was never promised - _"Ma trovamelo,
Elena … Non ce l'hai per scritto"_. She then read it out of the Blueprint:

> §6.1.1 - _"Se invece un cliente già esistente manifesta una nuova richiesta, questa
> entra direttamente come opportunità senza passare da nuovo lead."_
>
> _"i duplicati del cliente si prevengono con il matching su email + partita IVA"_
>
> §5.10 - _"Per il lead il controllo è su email, telefono; la partita IVA si
> controlla alla conversione."_

🔑 **So this is a client-signed commitment, not a preference** - and it is the
question [OI-163](OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
has carried as undecided since 22 September.

## The design agreed on the call

1. **Let every form Lead in** - lower the standard duplicate rules
   ([OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)).
2. **A trigger on Lead** checks for an Account with that Partita IVA and a Contact
   with that email under it.
3. **If both match, convert to Opportunity only** - _"non ti fa una conversione a
   tre, quindi contatto, account, opportunity, ma solo opportunity"_ - Elena Spini:
   _"Esatto"_, Aurel Mrruku: _"Ok, lo facciamo."_
4. **Opportunity record type `Standard`**, _"poi in caso se la cambiano loro"_.
5. **Owner and agent taken from the Account.**
6. **No VAT match means a Lead** - Elena Spini: _"tutto ciò che non c'è match tra
   partita IVA e email del contatto per me è lead"_.

## ⚠ What the repository says about "it already works"

At `00:40` Aurel Mrruku reversed: _"è già così … noi gestiamo già che se esiste
quell'account creami un opportunity, però non abbiamo la logica sul contatto"_.
Checked against `fba8d60`:

- 🟢 **The Account path is built.** `LeadConversionQueueable` resolves an Account and
  calls `setAccountId`, with `setDoNotCreateOpportunity(false)` - so an existing
  Account yields an Opportunity without a new Account.
- 🔴 **The Contact path does not match the design.** `buildAccountPersonKey` requires
  **account + email + phone**, all three non-null. **A form that supplies email
  without a phone, or a different phone, creates a second Contact on the same
  Account** - not the email match §6.1.1 promises.
- 🔴 **None of it runs at form entry.** Conversion runs when a Lead is converted;
  the thing the client wants to see happens on insert, and on insert the blocker is
  the Apex guard in
  [OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md).
- ⚠ **It also contradicts the standing ruling in
  [OI-100](OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md)** -
  that every conversion must always create a new Contact. The code reuses one.

## 🟢 11 December - the form-entry trigger is live in production

PR #135 (Anita Aga) was deployed to **Pienissimo Prod** at **14:49:09Z** (deploy
`0AfSW000001P0PF0A0`) and to UAT before it. What it does, read from the code:

- **Runs on insert** (`after insert`) for a **web Lead**: `Nome_Form_Origine__c`
  filled, or `LeadSource` `Website` / `Web`, with status `New` or `Qualificato`. It
  enqueues `LeadConversionQueueable` in web mode.
- **Matches on Partita IVA only.** If an Azienda has that VAT (resolved to its
  commercial Account) **and that Azienda has an agent**, the Lead is set to
  `Qualificato`, takes **owner and agent from the Account**, type `Vendita da tutor`
  (record type `Vendita_Standard`), and is converted onto that Account. Design points
  2, 4 and 5 are met.
- **No VAT match, or no agent on the Account: the Lead stays a Lead** (`New`) for
  manual qualification. Design point 6 is met for the VAT half.
- 🔴 **The Contact rule is still email + phone, not email.** An existing Contact
  is reused only when account, email and phone all match. Otherwise the conversion
  **creates a new Contact** on the Account. So a VAT match with a different contact
  becomes an Opportunity plus a new Contact, not a Lead as design point 6 says, and
  not "Opportunity only" as point 3 says.
- Two web Leads for the same person on the same Account in one batch are
  serialised: the second waits for a follow-up job and reuses the Contact the first
  one created.
- The open-Lead Apex guard is gone (see
  [OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)).
  The standard duplicate rules are untouched by this PR
  ([OI-413](OI-413%20Account%20Lead%20and%20Contact%20creation%20flows%20were%20switched%20off%20in%20production.md)).
- Tests: `CrmAutomationTest` gained three web-conversion cases. Coverage in the Prod
  validation: `LeadConversionQueueable` 352/416, handler 114/115, trigger 3/3.
- ⚠ **Not yet demonstrated on a real form submission in production.** No
  `LeadConversionQueueable` job had run in Prod on 11/12 by 14:50Z.

## 🔴 Why this is gating

1. 🔴 **The plan is to build and test it in production tomorrow.** _"Domani faccio
   un trigger … poi test, chi se ne frega che stiano direttamente in produzione se
   non va"_ - while the migration is mid-flight and the creation flows are off.
2. 🔴 **The meeting is booked and the client side is attending.** Invitation sent
   **17:15:36Z** for **11 December 16:00-17:00 CET**,
   `[ROMI-PIENISSIMO] - Gestione Lead/Account da form`, to **Sabatino Rinaldi** and
   two client addresses not previously in this record -
   [Roberto Cevoli](../people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md)
   and [Christian Catalini](../people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md).
3. 🔴 **The production "diretta" form was never shared and was only simulated** -
   Elena Spini: _"Non c'è perché noi l'abbiamo fatto solo simulato"_. Only one of the
   two Lead record types (`Diretta`, `Standard`) ever generated forms, and neither
   Aurel Mrruku nor Elena Spini could say which. See
   [OI-176](OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md).
4. ⚠ **The record type was never tested with the client's marketing team** - Aurel
   Mrruku: _"Non abbiamo fatto nessun test con loro, vero?"_ - and the client has
   said they will run marketing themselves: _"il marketing se lo gestiscono loro"_.
5. 🟡 **Both ROMI participants are unavailable 14:00-16:00 on 11 December**, which is
   why the demo is at 16:00 and not when the client asked for it.

## 🔴 What is owed

- **A demonstrated end-to-end path** before 16:00 on 11 December, or an honest
  statement to the client that it is being built that afternoon.
- **The Contact match rule, decided**: email alone as the Blueprint says, or email
  plus phone as the code does. These are different systems.
- **Reconciliation with OI-100 and OI-163**, both of which this supersedes.
- **The UAT and production Web-to-Lead form HTML**, which only Rexhina Hysi has.

## 🟢 2026-12-11, 16:18-17:25 CET - demonstrated, and the client's own test failed

**The session happened**, ran **01:07:17**, and six Pienissimo people attended:
Fabrizio Paganelli, Matteo Distaso, Rebecca Marmo, Elisa Migliano,
[Roberto Cevoli](../people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md)
and [Christian Catalini](../people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md).
⚠ **Sabatino Rinaldi, who escalated for it, did not attend.** Full record:
[the meeting note](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md).

### 🟢 What was demonstrated

Elena Spini submitted the form live against `test pienissimo srl` in production with a
VAT the org already held, as a person unknown to the client. **It attached to the
existing Account.** Aurel Mrruku stated the precedence rule:

> _"quello che viene su lead **non vince** su quello che c'e gia sull'account … se
> l'informazione non c'e sull'account, per esempio il contatto non esiste ancora,
> viene creato il nuovo contatto … **vince sempre l'account perche l'account e gia
> stato consolidato**"_

🟢 **So the three-way behaviour is now shown, not asserted:** unknown VAT → Lead;
known VAT → Opportunity on the Account, plus a Contact if the person is new; Account
data always wins over the Lead's. The match key is the **Partita IVA**, _"perche e il
codice che viene poi inviato anche a Mexal"_.

### 🟢 The acceptance criteria exist in writing

Elena Spini set them out in the internal DM at **09:26:35 CET**, before the call:

> _"se compilo il form (il 3 e quello giusto) con una p.iva che e gia un account **non
> si crea il lead**, ma deve creare sotto quello stesso account: l'opty tipo 'vendita
> tutor' con i dati UTM e categoria/sottocategoria presenti nel form; ed il contatto
> (se non e presente la mail) con i dati di chi compila il form"_

🔑 **That is the first written acceptance statement this item has had.** ⚠ It resolves
the Contact-match question in the Blueprint's direction — _"se non e presente la
mail"_ — while the code requires **account + email + phone**. The two still disagree,
and the call did not touch it.

### 🔴 The client's own test failed

Matteo Distaso rebuilt, republished and submitted the `Diretta` form with an invented
VAT. **No record was created**, where a Lead was expected. Unexplained and parked on a
Monday conversation →
[OI-421](OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md).

### 🔴 And the advice given on the mandatory fields undoes the match

To allow short forms, the client was told to hide `Azienda` and `Partita IVA` and
auto-fill them, the VAT with a dynamic value. 🔴 **A generated VAT can never match an
Account**, so a known customer on a short form becomes a Lead — the outcome this item
exists to prevent →
[OI-419](OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md).

### 🟢 One standing unreachable is closed

**The production Web-to-Lead HTML exists and is no longer only Rexhina Hysi's.**
`lead-web-to-lead-PROD.html`, 27,387 bytes, created by Aurel Mrruku in Drive at
**14:56:28Z** (`15nXJ9XkMnp3xXf35xQye5Sx1spF5BJ3l`) and posted to Elena Spini at
15:56:37 CET with its behaviour and two picklist warnings. The UAT twin,
`lead-web-to-lead (9).html`, was posted by Anita Aga at 15:18:43 CET.

**Status stays `in-progress`:** the Account path is demonstrated, the `Diretta` path is
not, and the Contact-match rule is still undecided.
