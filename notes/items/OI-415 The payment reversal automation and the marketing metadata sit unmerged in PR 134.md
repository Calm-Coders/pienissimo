---
id: OI-415
type: open-item
status: resolved
owner: Anita Aga
with: Aurel Mrruku, Elena Spini
org: ROMI
raised: 2026-12-10
depends_on: [OI-388, OI-395, OI-401]
blocks: [go-live]
severity: high
updated: 2026-12-11
uncertain: whether any of it is deployed to production is unknown. Aurel Mrruku said on the call he intended to take the record type and field to production that evening - "entro stasera porto anche quello in produzione" - and no message or mail confirms it. The branch and PR are verified from GitHub and git
source: GitHub Calm-Coders/pienissimo PR 134, commits 6c0dc3c and fe45c67
also_source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:24 and 00:40
---

# OI-415 - The payment reversal automation and the marketing metadata sit unmerged in PR 134

**The scadenziario reverse flow - agreed on 30 November and unbuilt since - was
written on 10 December, together with the marketing record-type layout fix and the
Lead field marketing has been blocked on. All of it is in one unreviewed pull
request against `DevMain`, mixed together.**

## What exists, verified in git

Branch `ReversePaymentAutomation`, created **10 December 13:27:27Z** by `anitaaga`,
cut from `DevMain` at `fba8d60`. **PR #134** _"Reverse payment automation"_ opened
**16:47:56Z**, base `DevMain`, 2 commits, 18 files, **+790 / -2**, **no description,
no reviews, no comments**, mergeable.

🟢 **These are the first human commits on this project since 7 December.**

### `6c0dc3c` 16:07:43Z - _"Fixed the page layout for marketing record type added a costum field in lead"_

| File                                                          | What it is                                                                                                             |
| ------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `objects/Lead/fields/Nome_Form_Origine__c.field-meta.xml`     | 🔑 **Text(255), not required**, _"Identifies the form that generated the Lead, populated through a hidden form field"_ |
| `objects/Campaign/Campaign.object-meta.xml`                   | +37 lines                                                                                                              |
| `flexipages/Campaign_Record_Page.flexipage-meta.xml`          | new, 288 lines                                                                                                         |
| `flexipages/Lead_Record_Page_Three_Column.flexipage-meta.xml` | +10 lines                                                                                                              |

🟢 **This answers the API name question open in
[OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)**, and it
is the field Elena Spini called _"quel cavolo di campo che sembra la cosa più
importante del mondo"_. 🟢 The `Marketing` Campaign record type itself is already on
`DevMain` from PR #133.

### `fe45c67` 16:37:24Z - _"Payment reverse automation logic"_

The build for [OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md):

- `PaymentReversalService` - on an order line leaving `Paid`, sets
  `OrderItem.Pagamento_Stornato__c`; the flag survives further non-paid transitions
  and clears only when payment returns. Rolls up to `Order.Pagamento_In_Sospeso__c`
  with a `FOR UPDATE` lock before aggregating sibling lines.
- **Ticket reversal** - tickets in `Disponibile`, or in `Ordinato` with
  `Fattura_Pagata__c` true, go back to `Ordinato` with `Fattura_Pagata__c` false.
  🔑 **Tranche-wide**: _"a tranche releases its tickets together, so losing payment
  affects every line in that tranche"_. Other lifecycle states, including used and
  cancelled tickets, are preserved.
- `PaymentReversalAlertService` and a `Payment Reversal` custom notification type
  (_"Pagamento stornato"_, desktop and mobile).
- `OrderItemTrigger` / `OrderItemTriggerHandler` wiring, the two new checkbox fields,
  the Order compact layout, a `Order_Product_Record_Page` region, 41 lines of custom
  labels, and grants on the `Agente` and `Full_Permission` permission sets.

## 🔴 Why this is an item

1. 🔴 **One PR carries two unrelated changes.** The marketing unblock the client is
   waiting on cannot be merged without also merging a new financial automation, and
   the financial automation cannot be reviewed on its own.
2. 🔴 **Nothing is merged and nothing is reviewed**, four days before go-live, with
   #133 having already merged unreviewed on 7 December.
3. 🔴 **It touches the order and ticket state machines.** The reversal moves tickets
   backwards, which the project has repeatedly recorded as impossible
   ([OI-331](OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md)).
   This is the first code that does it, and it lands in the same window as a
   177-order import whose invoices link at 05:00
   ([OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)).
4. ⚠ **It is not the trigger agreed for the forms.** The Lead trigger promised for
   11 December ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md))
   is not in this PR.
5. ⚠ **Anita Aga was reallocated off Pienissimo from 1 December**
   ([OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)),
   and wrote this. The staffing record and the commit log disagree.
6. 🔴 **No requirement id covers either change**, so there are no acceptance criteria
   for a reverse-payment state machine.

## 🔴 What is owed

- **A review, and preferably a split** - the marketing metadata is urgent and small;
  the reversal automation is neither.
- **An answer on whether the record type and field reached production on 10 December**
  outside this branch, which would be a second source-versus-production divergence
  after [OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md).
- **A requirement id and acceptance criteria** for the reversal, before it deploys.
- ⚠ **No Apex test class is requested or proposed here** - standing instruction; see
  [OI-66](OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md) and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md).

## 🟢 2026-12-11 - the marketing metadata is in Prod, the payment reversal is not

Deployed to **Pienissimo Prod** by Claude Code at Aurel Mrruku's request (deploy
`0AfSW000001OzjJ0AS`, after a validation on Prod; no Apex, 0 tests), as a **targeted
package built on the current Prod versions**, not copied from UAT:

- record type `Campaign.Marketing` and field `Lead.Nome_Form_Origine__c`, as in UAT;
- `Campaign_Record_Page` from UAT: the Campagna_Figlio sections also show for Marketing,
  plus five Marketing-only fields;
- `Lead_Record_Page_Three_Column` = the Prod page plus the new field. The consent manager
  and Data Cloud engagement components, added in Prod on 04/12 and missing in UAT, stay;
- the Sales app: six Marketing assignments of the Campaign page (Agente, Plus, Admin,
  desktop and phone), as in UAT. The **org-default** Campaign page override that UAT has
  was **not** deployed: Prod assigns the page per app, profile and record type;
- `Full_Permission` (Marketing record type visible, field editable) and the `Agente`
  permission set (field read) = the Prod versions plus those entries only. The credit-note
  objects, class and fields that UAT's versions carry were left out;
- profiles Agente, Plus and Admin, partial files: Marketing not visible, `Campaign Layout`
  for Marketing, the field readable for Agente and Plus. The read/edit on
  `Campaign.Orario_Fine__c` and `Campaign.Wait_Interval__c` granted on the Prod Agente
  profile on 11/12 at 09:32Z was checked after the deploy and is intact.

Only Full_Permission holders see the Marketing record type: Tech Romi, Amministratore
Pienissimo, Pienissimo Marketing. Left out on purpose: the `Campaign-Edizione Layout`
(Prod is ahead of UAT), the UAT `AllOpenLeads` list view change, and all of the payment
reversal work. ⚠ **Drift, after PR 134 was merged into `DevMain` the same day (`c8ce60d`):** the
record type, the field, both pages and the two permission sets are now in source. Not in
source: the six Marketing assignments in the Sales app and the Agente, Plus and Admin
profile entries. And the source `Lead_Record_Page_Three_Column` lacks the consent manager
and Data Cloud engagement components that Prod has, so a full `DevMain` deploy of that page
would remove them from Prod.

🟢 **Later on 11/12 the missing pieces were added to source** on `DevMain`: the six
Marketing assignments in `standard__LightningSales` and the Marketing entries in the Agente
and Admin profiles. A new partial `Plus.profile-meta.xml` carries only those three entries,
as deployed. Dry-run against Pienissimo UAT: valid. The Lead page drift above is still
open.

## 🟢 2026-12-11 - merged, released, and the branch pattern repeated

**PR #134 was merged into `DevMain` at 15:01:47+01:00** (`c8ce60d`), after
`3149d34` _"rilascio in prod 11/12/2026"_. The marketing half went to production
separately the same afternoon: `ff78a93` _"Record the marketing metadata release to
Prod"_ at 15:05 and `36dca80` _"Bring the Prod Marketing assignments and profile
entries into source"_ at 15:11 →
[OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md),
[OI-395](OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md).
🟢 **Elena Spini showed `Nome form origine` and the Campaign record type to the client
on the 16:18 call** — _"adesso finalmente avete marketing"_.

🔴 **It went in unreviewed.** `pulls/134` carried 0 reviews and 0 comments when it was
merged, as PR #133 did before it. 🔴 **And the pattern repeated the same day:** PR #135
(Lead automation) was opened at 14:17:08Z and merged at 14:43:12Z — **26 minutes** —
then released to Prod at 15:51; PR #136 (credit notes) was opened at 16:50 and is open
→ [OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md).

🔴 **The reverse-payment state machine is now live in production with no requirement
id and no acceptance criteria**, which is what this item flagged. ⚠ The register is
still **v1.6**.

**Status moves to `resolved`** on the merge; the missing requirement coverage is
carried by OI-425 and by the register's own backlog.
