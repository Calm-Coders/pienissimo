---
id: OI-75
type: open-item
status: open
owner: ROMI
with: Elisa Migliano
org: both
raised: 2026-08-06
updated: 2026-12-22
depends_on: [OI-50]
source: meetings/results/2026-08-06-chiusura-punti-aperti.md
---

# OI-75 - Ticket availability rule

**A ticket becomes available when the tranche invoice carrying its order line
is paid in full.** Partial payment releases nothing. This supersedes every
earlier wording.

The tranche is defined earlier on the Quote: the user selects its Quote Line
Items and supplies the payment due date. The tranche reference and date then
propagate to the corresponding Order Items. Each tranche is invoiced
separately, so per-event release comes out of tranche-level invoicing —
[OI-50](OI-50%20Tranche%20object.md).

⚠ **Tranche composition follows customer payment convenience, not events.** An
event's ticket can sit behind unrelated items in the same invoice. There is no
way to release by event.

**The invoice must arrive in Salesforce, and the match is on `numero di riga
d'ordine`.** Two other candidate keys were killed in session by
[Elisa Migliano](../people/Elisa%20Migliano%20-%20Pienissimo%20administration.md):
**by date**, because the tranche date is a presumed collection date and they
invoice in advance; and **by product**, because _"un tutor può mettere anche lo
stesso codice due volte nello stesso ordine."_

🔴 **The key this rule depends on is not in the integration mapping.**
`Integrazioni pienissimo.xlsx` — Kreosoft's field mapping, opened 2026-08-14 —
defines the **Get Fatture** target structure as `numero_fattura`,
`data_fattura`, `codice_cliente`, `codice_agente`, `note_testata`,
`codice_prodotto`, `quantita`, `prezzo_unitario`, `sconto`, `totale_riga`,
`aliquota_iva`, `codice_pagamento` and **`numero_ordine`** — documented as
`serie_ordine/numero_ordine`.

**There is no order _line_ number in it.** The rule agreed on 2026-08-06 matches
on _numero di riga d'ordine_ because Elisa killed the two alternatives; the
mapping delivers only the order number, which cannot separate two lines of the
same order — and she killed by-product precisely because a tutor can put the
same code twice on one order.

The data exists at source: Mirko Merendi's two-step retrieval returns _"l'elenco
completo dei campi anche le righe"_ per document. So this is a **mapping gap,
not a Mexal limitation** — the line number must be added to the Get Fatture
target structure before the release rule can be built. **Raise it at the
27 August call**; until then treat ticket release as unimplementable as
specified.

`Get Scoperto` is the better-shaped payment-state source: it carries
`numero_ordine`, `data_scadenza`, `codice_causale` (take only **FE**) and
`stato_pagamento` (`P` = paid, empty = unpaid). See
[the Mexal integration](../flows/The%20Mexal%20integration.md).

## 2026-08-24 - confirmed by the client, with the ordering constraint spelled out

The [19 August MKT session](../meetings/2026-08-19%20Flussi%20MKT%20Biglietti.md) put this on the record as an agreed decision:
**ticket availability is subordinate to payment of the corresponding order
tranche, in chronological order.**

Elena Spini and Elisa Migliano worked the case explicitly: where an order carries
several tranches, a ticket becomes available only when its own instalment is
paid, and **failure to pay an earlier instalment blocks access to the later
events**. So the rule is not "this tranche paid" but "this tranche and every
tranche before it".

The [20 August session](../meetings/2026-08-20%20Flusso%20Asset%20Biglietti.md) then confirmed the correction path when an
instalment is booked against the wrong invoice — see
[OI-91](OI-91%20Aggiornamento%20Incasso%20button.md) and
[OI-92](OI-92%20Mexal%20Scadenziario%20as%20the%20trigger%20to%20reverse%20an%20asset.md).

The ordering constraint is the part most likely to be missed in implementation:
it makes availability a function of the whole payment history of the order, not
of one tranche's status.

## 2026-08-26 - org check: the ordering key exists and cannot be trusted

Verified read-only against **Pienissimo UAT**. This rule releases a ticket when
its tranche **and every tranche before it** is paid in full, so it needs a
reliable order over the tranches of one quote. `Tranche__c.Sequenza__c` is that
field and it was added on 2026-08-25.

**It is not constrained.** The six tranches in UAT run `1, 4, 3` on one quote —
a gap, out of creation order — and carry **no sequence at all** on the other
three records, which predate the field. There is no validation rule on
`Tranche__c` and no Flow, so nothing enforces presence, uniqueness or
contiguity. Detail and consequences:
[the sequence risk](../risks/Risk%20-%20the%20tranche%20sequence%20has%20no%20integrity%20control.md).

Two other preconditions are also still absent, both recorded elsewhere and
neither improved: the tranche payment roll-up is unbuilt
(`Completamente_Pagata__c` is a checkbox nothing computes), and the Order-side
half of the propagation this rule reads from —
`OrderItem.Tranche__c` — is
[readable by no user](../risks/Risk%20-%20OrderItem%20Tranche%20is%20invisible%20to%20every%20user.md)
and referenced by nothing in `force-app/`.

The mapping gap recorded above — no order **line** number in the Get Fatture
structure — is untouched by this check and is still the thing to raise at the
Mexal call.

## 2026-08-26 - the collection makes the mapping gap worse, not better

[Andrea Di Cicco's Postman collection](../The%20Mexal%20Postman%20collection.md)
was read on 26 August. It does not close the gap recorded above — **it shows
that the call the gap concerns has never been made.**

- **There is no invoice endpoint in the collection.** Mirko Merendi's two-step
  `Get Fatture` via `documenti/movimenti-magazzino` is absent; both requests
  labelled _Fatture_ call `documenti/ordini-clienti/ricerca`, the **customer
  orders** resource.
- **There are no saved responses**, so the file shows no field lists. It
  therefore says nothing about whether the invoice payload carries **numero riga
  d'ordine** — the key this rule was agreed to match on, and the one thing that
  would settle it.

So the position is unchanged in substance and sharper in evidence: the rule
agreed on 2026-08-06 keys on a field that **no mapping delivers and no tested
call returns**. Treat ticket release as unimplementable as specified until an
invoice call exists that demonstrably returns the line number.

🟢 One adjacent confirmation: `scadenzario/ricerca` **is** in the collection and
is reachable, which is what [OI-92](OI-92%20Mexal%20Scadenziario%20as%20the%20trigger%20to%20reverse%20an%20asset.md)
needs — though its semantics are still unasked.

**This is the first question for the 26 August 16:00 Mexal review**, and it can
now be asked with a URL beside it rather than as a mapping abstraction.

## 🔑 2026-10-01 - the rule is in writing, with the client, and `Rinuncia` is per edition

[The written logic document](../The%20agreed%20Asset%20and%20ticket%20send%20logic%20document.md)
is now the authoritative statement of this rule and has gone to the client for
confirmation. Three changes against this row as it stood:

- 🔑 **Chronological sequencing.** Tranches must be settled in date order; an
  unpaid earlier tranche blocks a later tranche's tickets even if that later
  invoice is paid. ⚠ Attributed to Pienissimo in the document, with **no meeting
  or date cited**, and this sweep found no source for the confirmation.
- 🟢 **Orders without tranches** release on the order reaching **`Incassato`**.
  Worked out live at [the 01/10 Interna](../meetings/2026-10-01%20Interna.md),
  where both Aurel Mrruku and Elena Spini were initially unsure between
  `Fatturato` and `Incassato`; `Fatturato` is the multi-tranche state.
- 🔑 **`Rinuncia` is per edition.** Settled at the 01/10 Interna after moving
  through header and asset granularity in the same call. The button is visible per
  edition until the first participant of that edition is confirmed, then hidden
  and disabled permanently; renouncing an edition renounces **every ticket of that
  edition, including ones a later tranche has not yet revealed**. Later
  withdrawals go through an offline procedure.

🔴 **A per-edition `Rinuncia` still has nowhere to live.** The internal review's
problem #8 puts it precisely: the link is per order, so the renunciation must be
tracked **on the assets of the edition, not on `Event_Invitation__c`**, or the
reminder ladder cannot be stopped for just that edition. The
`Rinuncia`-as-an-asset-state question remains unruled.

⚠ **The trigger date for the link is an open point the client was not shown.**
The document ties the link only to the first `Disponibile` asset; the internal
review's first problem is that this ignores the edition's
`Data_Invio_Biglietto__c` and would open nomination up to eleven months early,
a case Fabrizio Paganelli excluded at the 30/09 UAT. See
[OI-200](OI-200%20The%20client%20was%20asked%20to%20confirm%20logics%20whose%20open%20points%20were%20removed.md).

## 2026-10-02 - tranche-less release built in the repository

`OrderTriggerHandler.afterUpdate` now handles the documented tranche-less case.
When an Order transitions to `Incassato`, the handler first excludes every Order
that has any line linked to a `Tranche__c`. For each remaining Order it changes
ticket Assets still in `Ordinato` to `Disponibile` and sets
`Fattura_Pagata__c = true`.

This is a repository-only implementation, not an org verification. Mixed Orders
remain on the tranche path, and the wider chronological-tranche rule above is
unchanged and still open.

## 🔴 2026-10-02 - the two client-facing documents disagree on `Rinuncia`

[The Business Blueprint](../The%20Business%20Blueprint%20delivered%20to%20the%20client.md),
delivered to Pienissimo at 13:55:56Z on 02/10, states `Rinuncia` at **header
level**, §7.4:

> _"La conferma della rinuncia ha effetto su **tutti i partecipanti associati
> all'acquisto**: tutti i titoli d'accesso (asset/biglietti) riconducibili al
> referente principale verranno automaticamente aggiornati allo stato
> 'Rinuncia'."_

[The logic document](../The%20agreed%20Asset%20and%20ticket%20send%20logic%20document.md),
mailed to the same five people the previous evening, says **per edition**.

🔴 **So the client holds two documents, one day apart, stating different
granularities for the same button** — and this is the fourth statement of it in
four days (header → asset → edition → header). Neither document marks itself as
superseding the other, and the Blueprint is the one carrying signature lines.

⚠ **The client has objected to the `Rinuncia` part.** Elena Spini, reporting
Fabrizio Paganelli's reply at [the 02/10 Pre-UAT](../meetings/2026-10-02%20Interna%20Pre-UAT%20Plus.md):
_"they say that part of rinuncia but who cares I don't mind."_ See
[OI-203](OI-203%20The%20client%20contested%20the%20agreed%20ticket%20logics%20before%20confirming%20them.md).
A per-edition `Rinuncia` still has nowhere to live, so the Blueprint's header-level
rule is also the only one of the two that the current data model can express.

## 🟢 2026-10-06 - the granularity stops moving

[The 06/10 client session](../meetings/2026-10-06%20Form%20Link%20per%20partecipanti.md)
settled the two things this row has been tracking across four restatements in
four days:

- **`Rinuncia` is per edition.** Stated in the amended client document and
  demonstrated live. The button is visible while no participant is confirmed for
  that edition and **hidden and permanently disabled** once one is; later
  renunciations go to an offline procedure (Tutor aziendale or Assistenza).
  ⚠ It applies to **the whole block of that edition, not to single tickets** —
  Elena Spini was explicit, and per-ticket renunciation went to Fase 2.
- **Availability is per tranche, settled in full.** _"Solo a saldo completo della
  fattura di tranche (non dell'ordine totale contenente + tranche)"_ — the
  document's `NOTE IMPORTANTI` 2, re-confirmed in the room: links unlock only
  against assets paid in full to saldo, and only on the configured send date.

**Chronological sequencing is retained** in the amended document: tranches must
be settled in date order, so an unpaid September tranche blocks November's
tickets even where November's invoice is registered. ⚠ Still attributed to
Pienissimo with **no date or meeting cited**, and
[OI-198](OI-198%20The%20asset%20does%20not%20say%20which%20tranche%20paid%20for%20it.md)
still has no tranche field on the asset to evaluate it with.

🟢 The two client-facing documents no longer disagree with each other on this
point: the Blueprint's header-level `Rinuncia` is superseded by the 06/10
ruling, which is the later evidence.

---

## 🔴 2026-12-22 - the rule is breached in production, reported by a tutor

**A Pienissimo tutor found Mastery tickets usable on an invoice that is only partially
paid**, with one instalment returned unpaid. That is the precise inverse of the rule above,
on a real customer, in production — see
[OI-463](OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md).

🔑 **The rule and the breach come from the same place.** Administration settled
_"paid in full, partial payment releases nothing"_ in the 06/08 session; administration
reported the breach on 22 December. 🔴 **This record has carried the rule as agreed for four
and a half months and nothing ever verified it against the build.**

⚠ The cause is not established and no org inspection was made. Elena Spini told the client
the scadenziario deploy will correct it; **no source states that the scadenziario scope
contains this rule.**
