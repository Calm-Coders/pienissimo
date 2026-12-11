---
id: OI-401
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku, Anita Aga
org: ROMI
raised: 2026-12-04
updated: 2026-12-11
depends_on: [OI-398]
blocks: []
severity: medium
uncertain: no API name, no object-level detail beyond "sul lead", and no reason given for why marketing needs it. Nobody acknowledged the request in any source read, and it is not in the 4/12 commit or pull request
source: Slack C0C38JJ9D1T 2026-12-04 12:43:53 CET
also_source: Gmail thread 1a251837bca62ecf 2026-12-07 17:18:05Z; Slack C0C38JJ9D1T 2026-12-07 14:40:07 CET
---

# OI-401 - Marketing asked for a Nome form field on the Lead

**A one-line field request, made in the marketing group DM on 4 December and not
answered or built.**

Fabrizio Mastracci, **4 December 12:43:53 CET**, appended to the thread about the
campaign record type and the marketing user:

> _"Aggiungo anche che serve un campo che si chiama **Nome form** e che si trova
> **sul lead**, formato **testo** e **facoltativo**"_

## What it specifies, and what it does not

| Given                | Not given                                       |
| -------------------- | ----------------------------------------------- |
| Label: **Nome form** | API name                                        |
| Object: **Lead**     | field length                                    |
| Type: **text**       | whether it is populated by the flows or by hand |
| Required: **no**     | why marketing needs it, and what reads it       |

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

## 🟢 2026-12-07 - it has a name, a purpose and an owner, and it is a client commitment

**The request was not answered in the DM. It was escalated into the client-facing
recap instead, where it acquired everything it was missing except a build.**

### 🟢 The final name is Nome Form Origine

Fabrizio Mastracci's recap mail to Pienissimo, **7/12 17:18:05Z**, second of three
_"Punti da completare lato ROMI"_:

> _"Creazione sul Lead del campo di testo **"Nome Form Origine"**. Il campo verrà
> messo a disposizione del team di Pienissimo per **tracciare da quale form proviene
> ogni record**: nei form che creerete in futuro andrà aggiunto come **campo
> nascosto**, con il **valore preimpostato** che riterrete più utile per
> identificare il form."_

Elena Spini states the same in the marketing group DM, **7/12 14:40:07 CET**:
_"campo text: "Nome Form Origine""_.

|                    | 04/12 request  | 07/12 client commitment                                 |
| ------------------ | -------------- | ------------------------------------------------------- |
| Label              | `Nome form`    | **`Nome Form Origine`**                                 |
| Object             | Lead           | Lead                                                    |
| Type               | text, optional | text                                                    |
| Purpose            | **not given**  | **form attribution** — which form each record came from |
| Populated by       | **not given**  | **a hidden field on each form, with a preset value**    |
| Who sets the value | **not given**  | **the client**, per form                                |
| Status             | unanswered     | **a written ROMI commitment to the client**             |

🔑 **The inference the 4 December entry flagged was correct.** The field is for
multi-form lead attribution, exactly as the connection to the two public forms
([OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md))
suggested — and now the mail says so, so it is no longer an inference.

⚠ **The label changed between the two statements and nobody flagged it.** This note
keeps its filename and id; the field to build is **`Nome Form Origine`**.

### 🔴 What is still owed

- 🔴 **It is still not built.** The only merge in this window, PR #133 / `0376c61`
  (7/12 11:09:07Z), adds the Campaign record type and touches one permission set.
  **There is no Lead field in it** — and the commitment to create it went to the
  client six hours later.
- **An API name and a field length**, still unstated. The client has been told to
  add it as a hidden field with their own preset value, so **the API name is now a
  client-facing integration contract**, not an internal detail.
- **Whether the two existing public forms get it retrofitted.** Both are live and
  neither sets it, so every Lead they create until then has an empty origin — and
  both currently fail anyway
  ([OI-399](OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)).
- **An owner with a date.** Elena Spini's next-step list names _"Aurel – record
  type per l'app marketing e campo "Nome form" sul lead"_ — so the owner is Aurel
  Mrruku, with **no date**, in the week of the migration and before his leave.
- **A requirement id**, or an explicit decision that it is a minor admin change.

## 🟡 2026-12-09 - a field was reportedly built, and nobody said which one

**This item may have been delivered without being named.** In the marketing catch-up
in the ROMI DM on 9 December, Elena Spini set the scope as _"rt + campo"_ (16:08:24)
and Aurel Mrruku answered _"già fatto"_ (16:08:30), adding that _"la struttura l'ho
fatto in uat e l'ho portato sul branch per il deploy in prod"_
([OI-395](OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)).

⚠ **"Campo" is never resolved.** The rest of the exchange is entirely about the
Campaign record type, its layout and its visibility; the Lead, the form attribution
and the words _Nome Form Origine_ do not appear once. So this is **a plausible but
unestablished match** and is recorded as such rather than claimed.

🔴 **Nothing in the repository supports either reading**: zero commits on any branch
since `52f9b95`, no new or updated PRs, and `DevAnita09/12` carries no commits of its
own. 🔴 **The API name — now a client-facing contract, since Pienissimo has been told
to wire a hidden field per form with a preset value — is still unstated**, a third
run.

🟡 A related question arrived at the end of the day and bears on how this field will
be used: Elena Spini, 18:59:22 — _"se arriva un lead (da form che faranno loro) che è
in realtà un contatto di un'azienda già esistente, com'è la logica del controllo?"_
Aurel Mrruku did not follow it (_"non ho capito un tubo"_, _"cosa centra il lead con
il contatto?"_) and closed with _"faccio un check domani e te lo dico"_ → see
[OI-399](OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md).

## 2026-12-10 - 🟢 the field exists in source, with an API name

Committed by **Anita Aga** at **16:07:43Z** on branch `ReversePaymentAutomation`
(`6c0dc3c`), as `force-app/main/default/objects/Lead/fields/Nome_Form_Origine__c.field-meta.xml`:

|             |                                                                                        |
| ----------- | -------------------------------------------------------------------------------------- |
| API name    | **`Nome_Form_Origine__c`**                                                             |
| Type        | **Text(255)**, `required` false, `unique` false                                        |
| Label       | `Nome Form Origine`                                                                    |
| Description | _"Identifies the form that generated the Lead, populated through a hidden form field"_ |

🟢 **So the API name question closes, and the population mechanism is stated**: a
hidden field on the form, not a Salesforce-side derivation. The same commit adds the
field to `Lead_Record_Page_Three_Column`.

🔴 **It is not merged.** It sits in **PR #134** against `DevMain`, unreviewed, mixed
with a new financial automation →
[OI-415](OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md).
⚠ Aurel Mrruku said on the 17:12 call he would take it to production that evening —
_"entro stasera porto anche quello in produzione"_ — and nothing confirms he did.

🔑 **Why marketing wanted it is now on the record.** Aurel Mrruku, DM 15:37:32 CET:
_"se quel lead arriva da web non tracciamo nada perché non abbiamo nessun punto dove
tracciarlo"_. ⚠ **Nothing yet writes the value** — the forms are Marketing Cloud
forms the client builds, so populating the hidden field is theirs to do, and nobody
has told them.

## 🟢 2026-12-11 - the field is in Prod

`Lead.Nome_Form_Origine__c` was deployed to Pienissimo Prod with the Lead page and the
grants (editable through Full_Permission, read-only for Agente and Plus). Detail and the
source drift in [OI-415](OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md). Populating it from the forms' hidden field is not
verified here.
