---
id: flow-ticket-lifecycle
type: flow
status: in-progress
owner: ROMI
org: ROMI
updated: 2026-12-11
source: meetings/results/2026-08-06-chiusura-punti-aperti.md
requirement: BIG-01
---

# The ticket lifecycle

The state machine agreed on 2026-08-06 and final as of that session
([OI-74](../items/OI-74%20Asset%20state%20machine.md)):

| State                           | Trigger                                                       |
| ------------------------------- | ------------------------------------------------------------- |
| **Ordinato**                    | The order lands — the ticket record is created                |
| **Disponibile**                 | The invoice carrying that order line is **collected in full** |
| **Assegnato**                   | Documentation + QR emailed to the **named** participant       |
| **Utilizzato / Non utilizzato** | Set by the QR scan at the event                               |

_Assegnato_ was nearly dropped when digital signature left the ticket flow;
Sabatino Rinaldi kept it for reporting — _"ci fa statistica per capire quante
persone hanno il biglietto nelle mani."_

**Release is keyed to a fully paid tranche invoice**, not to the order and not
to a date — see
[OI-75](../items/OI-75%20Ticket%20availability%20rule.md), which supersedes every
earlier wording. Partial payment releases nothing, and because tranches follow
the customer's payment convenience rather than events, one event's ticket can
sit behind unrelated items in the same invoice. The match is on **numero di
riga d'ordine** returned on the Mexal invoice.

**Signature is out of this flow.** Participants sign on **paper** at check-in;
DocuSign applies only to quotes and contracts. The "mancata firma digitale"
edge case was struck outright on 2026-08-06.

Participant data, name changes and check-in fallbacks are in
[OI-78](../items/OI-78%20Participant%20data%20collection.md); the 60-day
communication funnel that drives it is
[OI-81](../items/OI-81%20Event%20communication%20funnel.md).

## 2026-08-19 - the table above is no longer known to be complete

[The 19 August ticket flow diagram](../The%20ticket%20flow%20diagram%20of%2019%20August.md)
disturbs this flow in two ways, and neither is settled:

- **A state that may be missing.** `Rinuncia` is drawn as its own box, at the
  participant-communication step — the referent declines when asked for the
  list. See [OI-74](../items/OI-74%20Asset%20state%20machine.md).
- **A transition that runs backwards.** The new
  [`Aggiornamento Incasso` button](../items/OI-91%20Aggiornamento%20Incasso%20button.md)
  puts an asset from `Disponibile` back to `Ordinato` when a payment was booked
  against the wrong tranche. Every transition in the table above moves forward;
  this one does not, and it means **release is reversible** — which
  [OI-75](../items/OI-75%20Ticket%20availability%20rule.md) does not currently
  allow for.

**Target object decided on 2026-08-24: standard Salesforce Asset.** The direct
instruction did not identify the decision-maker. The current UAT automation is
built against [`Biglietto__c`](../objects/The%20Biglietto%20build.md), which must
be migrated or rebuilt on Asset. The states above are not yet configured, and
[none of it has ever run end to end](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md).

## 2026-09-03 - the participant entry point exists, the downstream does not

`participantRegistrationPage` was built and merged —
[the Landing Page community](../objects/The%20Landing%20Page%20community.md),
[OI-78](../items/OI-78%20Participant%20data%20collection.md).

🟢 The buyer-facing surface is real: account + campaign in, one row per visible
Asset, contact lookup by email, name / surname / email / phone captured per
participant.

🔴 **Nothing downstream of it is built.** No Campaign Member creation, no QR
document, no mail. And the lifecycle's own object problem is unchanged — the
target is standard **Asset**, `Biglietto__c` was deleted with its 37 records on
28 August, and the Asset build is still from scratch.

So the lifecycle now has a data-entry page and no ticket.

## 2026-12-10 - the dispatch window, stated, and a reverse gear in source

Two mechanisms were pinned down on 10 December, both from primary evidence.

### The dispatch condition

Aurel Mrruku, on
[the internal call](../meetings/2026-12-10%20INTERNA%20PIENISSIMO%20Interno.md),
checking whether a 177-order import could fire a mass send:

> _"lui controlla che la data invio biglietto sia minore della start date, quindi va
> nel periodo da data invio biglietto a start date"_

So the send fires **only while `Data invio biglietto` is earlier than `Inizio
evento`**, and the window runs between those two dates. A send date after the event
start never fires — which is why Academy 2027, set to **31/12/2027** against a
January event, is dormant
([OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md),
[OI-411](../items/OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)).

⚠ **Unverified**: the behaviour with a null `Inizio evento` — three 2027 editions have
no dates at all — and whether deactivating the campaign suppresses the send. Elena
Spini deactivated a test edition's campaign and said so: _"Spero ci sia un controllo
sulla disattivazione."_

### Tickets can now go backwards, in source

`PaymentReversalService` (`fe45c67`, branch `ReversePaymentAutomation`, **unmerged**)
adds the first reverse transition this lifecycle has ever had:

| From | To | When |
| ---- | -- | ---- |
| `Disponibile` | `Ordinato`, `Fattura_Pagata__c` false | its order line leaves `Paid` |
| `Ordinato` + `Fattura_Pagata__c` true | `Ordinato`, `Fattura_Pagata__c` false | same |

🔑 **It reverses the whole tranche, not the line** — _"a tranche releases its tickets
together, so losing payment affects every line in that tranche"_. Used and cancelled
tickets are explicitly preserved. See
[OI-388](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)
and [OI-415](../items/OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md).
🔴 Nothing is merged or reviewed, and no requirement id covers the reverse path.

## 2026-12-11 - every past-edition ticket is terminal, and the client proposed new states

🟢 **The historic population is closed.** 18,582 tickets on the eight `0000` editions
and on Live, Intensive and LAB 2026 are `Utilizzato`, and all 9,076 of their
invitations are `Completed`, so none can be sent. `Data_CheckIn__c` was deliberately
left empty, so a bulk close-out cannot be mistaken for a real check-in →
[OI-390](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).

🔑 **The edition is chosen once, at creation**, from `Mappatura_Edizione__c` on product
plus order date. Moving a ticket between editions therefore means deleting and
recreating its order — which is how 37 orders were moved on 11 December. ⚠ **A ticket
whose edition was edited by hand is outside the state machine**, and marketing have
done exactly that with an admin user →
[OI-424](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md).

🟢 **A reverse gear now exists in production**: the payment reversal of PR #134, merged
11/12 15:01 CET, moves tickets backwards across a whole tranche. A second one is
written and unmerged — the credit-note action that cancels the tickets linked to
selected order products →
[OI-425](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md).
⚠ **Whether the two share a path or duplicate one is unexamined.**

🔴 **The client has asked for vocabulary this machine does not have.** Rebecca Marmo's
request of 11/12 16:49 CET names `EDIZIONE SALTATA` as a tag, and `PARTECIPATO` /
`NON PARTECIPATO` as states, for a parallel dispatch funnel →
[OI-418](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md).
⚠ **The mapping between the client's words and `Ordinato` / `Disponibile` / `Inviato` /
`Utilizzato` / `Non utilizzato` / `Rinunciato` has never been written down**, and the
close-out above has just removed the distinction the tag would have keyed on.
