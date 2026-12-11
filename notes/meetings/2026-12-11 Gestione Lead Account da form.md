---
id: meeting-2026-12-11-gestione-lead-account-da-form
type: meeting
status: resolved
owner: Elena Spini
with: Aurel Mrruku, Fabrizio Paganelli, Matteo Distaso, Rebecca Marmo, Elisa Migliano, Roberto Cevoli, Christian Catalini
org: both
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-414, OI-412, OI-419, OI-420, OI-421, OI-422, OI-424, OI-418, OI-417, OI-390, OI-072]
blocks: []
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md
also_source: Drive 1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk (Google Meet transcript, owner Elena Spini, shared 2026-12-11 16:29:52Z); Gmail 1a265f17446ab5e5 (meeting records 16:30:52Z); Gmail 1a2659baa8a71a81 (updated invitation 14:57:09Z); Gmail 1a2659f20d71f6c0 (15 minute delay, 15:00:46Z)
---

# 2026-12-11 Gestione Lead Account da form

**The demo the client escalated for on 10 December. It did what it was called to do —
the Account-matching path was shown working to six client people — and then produced
three findings nobody booked it for: the client was advised to defeat the matching key
with a generated VAT, a form test they ran themselves vanished without trace, and they
disclosed that they had been hand-editing a paid ticket's edition in production.**

| | |
| --- | --- |
| Invitation | `[ROMI-PIENISSIMO] - Gestione Lead/Account da form`, booked **10/12 17:15:36Z** for 11/12 **16:00-17:00 CET**; moved to **16:15** at 14:57:09Z, then delayed a further 15 minutes at 15:00:46Z _"per urgenza … come concordato con Sabatino"_ |
| Actual | **16:18 CET**, ran **01:07:17** — over its hour |
| 🟢 Record | **Google Meet transcript only**, Drive `1OstzRn3AdOULgBMje49wSWVgv4dhpyJQ2fe6NoeHWIk`, owner Elena Spini, shared **16:29:52Z**; records mail 16:30:52Z. ⚠ **No Gemini notes and no recording** — the same gap as 10 December |
| Attendees | ROMI — **Elena Spini, Aurel Mrruku**. Pienissimo — **Fabrizio Paganelli, Matteo Distaso, Rebecca Marmo, Elisa Migliano, [Roberto Cevoli](../people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md), [Christian Catalini](../people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md)** |
| ⚠ Invited, absent | **Sabatino Rinaldi**, who escalated for this session on 10 December, is not in the participant list |
| Preserved | [meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md](../../meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md) (~64 KB), ends on a proper sign-off |

🟢 **Six client participants is the largest Pienissimo turnout in this record since
the PEC**, and it resolved two names the project could not place →
[Christian Catalini](../people/Christian%20Catalini%20-%20Pienissimo%20role%20unknown.md),
[Roberto Cevoli](../people/Roberto%20Cevoli%20-%20Pienissimo%20marketing%20and%20funnels.md).

> ⚠ **Attribution caveat.** Speakers overlap heavily and single sentences split across
> turns; attribution below is reconstructed from content. The transcript's participant
> list duplicates several names with a `Presentazione di` prefix (screen shares) and
> renders Roberto Cevoli as _"Roberto Cevoli ok"_. ⚠ **Its last ~20 lines are a
> private telephone call of Fabrizio Paganelli's, picked up after the sign-off and
> wholly unrelated to the project**; it is a preserved raw record and is not edited,
> and nothing from it is carried into the notes.

> **Why it was called.** Elena Spini, opening: _"mi diceva Sabatino che durante la
> parte di training sembrava come se fosse mancata la parte del dove finiscono i
> record una volta che le persone compilano i form … e stata vista forse un po'
> velocemente questa parte"_. 🔑 **So the session exists because the 3-4 December
> marketing training did not land this topic** —
> [OI-378](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).

---

## What was demonstrated, and it worked

🟢 **The Account-matching path, shown live in production** on the `test pienissimo
srl` record. Elena Spini submitted the form as a person unknown to the client but
with a VAT already held, and the submission attached to the existing Account.

Aurel Mrruku stated the precedence rule, which is new to the record in this form:

> _"Quando viene creato un account e quell'account ha gia un ordine, e stato fatto
> anche un check tramite un'integrazione sulla ragione sociale … **Per quello quello
> che viene su lead non vince su quello che c'e gia sull'account.** Solo che se
> l'informazione non c'e sull'account, per esempio il contatto non esiste ancora,
> viene creato il nuovo contatto … **vince sempre l'account perche l'account e gia
> stato consolidato.**"_

🔑 **The match key is the VAT, because it is the key Mexal uses:** _"il check su
partita IVA perche e il codice che viene poi inviato anche a Mexal … e quello che
Mexal fa riferimento quando crea gli ordini, le fatture"_.

→ [OI-414](../items/OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)

## 🟢 The form field contract, written down for the first time

Mandatory: **nome, cognome, email, telefono, `Azienda`, `Partita IVA`, `Tipo
opportunita`, `Tipo lead`**. The last four may be hidden and pre-filled. `Categoria`
and `Sottocategoria` are optional. UTM fields are hidden and auto-filled from the
link — Matteo Distaso: _"Li abbiamo impostati con Fabrizio per fare che si
autocompilano con quelli portati dai link"_.

Aurel Mrruku's division of responsibility, stated twice:

> _"lato sales force ci interessa un valore … **A noi basta che ci mandate il
> valore**, tutto qui. In teoria voi potete nascondere tutti i campi, anche nome e
> cognome."_
>
> _"il nostro dovere e di dire 'per creare un lead deve per forza compilare questi
> campi'. Poi **noi non sappiamo se i valori su questi campi sono i valori
> corretti**. E un lavoro che si deve fare dalla parte di chi gestisce frontend."_

Lead record types: **`Standard`** normally, **`Diretta`** for broadcasts. Opportunity
types: **three** — Performance Plus, its activation/renewal, and `Vendita da tutor` —
_"molto probabilmente piu in avanti diventano quattro"_, and the type decides which
products may go on the order. Everything but the Plus products can be sold as
`Vendita da tutor`.

→ [OI-419](../items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md)

## 🔴 The conflict, and the resolution that defeats the design

Matteo Distaso wanted a four-field form for live broadcasts; Elena Spini refused on
Daniela Morgese's day-one requirement
([OI-072](../items/OI-72%20Partita%20IVA%20mandatory%20on%20lead%20forms.md)). Roberto
Cevoli then gave the case that is real: a prospect with no venue has no VAT, cannot
hold an opportunity, and _"**non esiste uno stato intermedio**"_.

Aurel Mrruku resolved it by telling them to hide the fields and generate the values —
and attached a constraint:

> _"partita IVA … se lo vuoi mettere nascosto, **devi fare un valore dinamico**, per
> esempio … il momento in secondi quando e stato creato questo lead. Perche noi
> facciamo un check su partita IVA quando si genera un lead. **Non puoi avere due lead
> praticamente con la stessa partita IVA.**"_

🔴 **That guard had been removed from production twenty-five minutes earlier**, in the
PR #135 release of 15:51 CET
([OI-412](../items/OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)).
🔴 **And a generated VAT guarantees the match can never succeed**, which Elena Spini
said on the call — _"non sta piu in piedi il check"_ — and was not acted on.

🟡 **Elena Spini's procedural guard held, though:** nothing is removed without
_"una mail univoca con una richiesta con anche Daniela in copia"_. Matteo Distaso:
_"Nessuno t'ha detto che va tolta. Stavamo capendo se era necessaria."_

→ [OI-419](../items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md)

## 🔴 A rejected submission goes nowhere

> _**Matteo Distaso:** "Ma nel caso c'e un posto dove vanno i record falliti?"_ —
> _**Aurel Mrruku:** "No."_

Elena Spini: _"azienda e partita IVA, se sono blank **il sistema scarta**"_. No queue,
no log, no notice to the visitor. 🔑 This had been recorded once as an aside; it is now
an item because the client asked for it directly.

→ [OI-420](../items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)

## 🔴 The client's own test failed, live

Matteo Distaso rebuilt and republished `Richiesta info diretta 15/12/2026` with hidden
pre-filled fields and record type `Diretta`, and submitted it with an invented VAT.
**Nothing arrived** — _"Non ci sono proprio"_ — and with an invented VAT a Lead was the
expected result. A `Standard` Lead from Sabatino Rinaldi had arrived in the same
window. Elena Spini: _"Non lo so, lo possiamo vedere con Fabrizio lunedi. **Non so che
dirti io qua, sinceramente.**"_

→ [OI-421](../items/OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md)

## 🔴 Marketing has been hand-editing a ticket's edition in production

Fabrizio Paganelli, disclosing it himself: _"con l'account amministrazione siamo
andati dentro un asset … era un asset dell Academy 0000 … **potevamo mettere a mano
Academy 27**"_. Elena Spini: _"**Lo potete fare perche e l'utenza di
amministratore**, eppure a marketing e stata data quell'utenza"_ — and the limit that
matters: _"ma **non si possono generare poi i biglietti**"_.

→ [OI-424](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md),
[OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)

## 🔑 Two corrections the call produced

1. **The past-edition ticket state.** Fabrizio Paganelli said the migrated 2025
   tickets would be `non utilizzato`; Elena Spini corrected him to **`Utilizzato`**.
   🔑 **The client's own understanding of the close-out that ran that afternoon was
   wrong** →
   [OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).
2. **The 01/01/2021 tranche date is a deliberate client convention, not dirty data.**
   Aurel Mrruku queried `OC 1/77571`, which had no invoice but a 2021 due date;
   Fabrizio Paganelli: _"erano quelli che noi avevamo messo … **per gli ordini che
   devono essere ancora fatturati abbiamo messo a 1121**"_. 🔑 **This is the verbal
   confirmation behind the 16:29Z mail** on the four invoice-less orders, whose
   channel OI-390 recorded as unknown — **it was this call**. It also explains the 645
   Mexal lines carrying that placeholder.

## 🟢 Go-live, settled on the call

Fabrizio Paganelli asked for the completion notice — _"Ci mandate voi qualche cosa per
dire che l'importazione e terminata"_ — Aurel Mrruku had it in draft, and Elena Spini
asked him to add the line about the tutors: _"Puoi aggiungere una riga sui tutor che
possono lavorare"_. Both mails went out within the hour.

→ [OI-417](../items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)

## 🔑 And a new requirement, raised at the start and mailed at 16:49

Elisa Migliano opened by asking for a ticket session next week; Rebecca Marmo declined
to narrow it to Fabrizio Mastracci alone. Fabrizio Paganelli set out the substance at
00:57 — Daniela Morgese wants differentiated email and WhatsApp for those who skipped
an edition — and disclaimed competence: _"sulla parte dei biglietti io non sono
competente a rispondere … parlate con la Rebecca che e molto piu titolata di me"_. The
written request followed at 16:49 CET.

→ [OI-418](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)

## Minor, but on the record

- **The standard Lead label is `Societa`; the client wants `Azienda`.** Matteo
  Distaso: _"noi c'abbiamo gente che se vede societa dice 'no, non lo devo compilare
  perche io c'ho la ditta individuale'"_. Resolved: change the label on the form.
  ⚠ Changing the CRM field label was left to be verified, and would change it
  everywhere.
- 🟢 **`Nome_Form_Origine__c` and the Campaign record type were shown in production**
  — Elena Spini: _"adesso finalmente avete marketing e vi potete divertire"_ →
  [OI-401](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md),
  [OI-395](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md).
- 🔑 **Aurel Mrruku's order-side safety net**, offered as the answer to a bad VAT:
  before the order goes to Mexal there is an automatic company lookup, and
  _"quando ti da picche qualcuno deve entrare a mano … **c'e un controllo manuale,
  quindi siamo coperti**"_. ⚠ It is downstream of the Lead and does nothing for
  marketing segmentation.
- **Roberto Cevoli needs marketing-flow help from Fabrizio Mastracci.** ⚠ Not booked.
