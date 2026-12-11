---
id: person-roberto-c
type: person
status: open
owner: Elena Spini
org: Pienissimo
raised: 2026-12-10
updated: 2026-12-11
uncertain: the surname is known from the 11 December transcript participant list. The role is INFERRED from what he asked about on that one session - Marketing Cloud flows, nurturing funnels, Meta campaigns, form data sources and the opportunity category tree - and is not stated by anyone. His job title, his team and whether he holds a Salesforce user are unknown. The address is deliberately not copied here
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md
also_source: Gmail thread 1a260f40f91f7f95 2026-12-10 17:15:36Z (invitation); Gmail 1a2659f20d71f6c0 2026-12-11 15:00:46Z
---

# Roberto Cevoli - Pienissimo marketing and funnels

**He appeared for the first time on 11 December and was the most useful client voice
on the call: the one who asked how the system recognises a known company, and the one
who produced the business case the form design has no answer for.**

## 🟢 2026-12-11 - name resolved, role inferred

Invited by Elena Spini on **10 December 17:15:36Z** to
`[ROMI-PIENISSIMO] - Gestione Lead/Account da form` and present throughout until he
left early for another commitment →
[the meeting](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md).

⚠ **The role in this note's title is inferred** from the subject matter he owns on the
call and is not asserted by anyone.

## What he contributed

1. 🔑 **The question the session existed to answer**, asked plainly: _"era per capire
   come faceva a riconoscerli … se c'e una regola in automatico che li riconosce e
   quindi poi li smista"_ — answered: **by VAT**.
2. 🔑 **The case the design cannot handle.** A prospect who does not yet have a venue
   has no VAT, cannot have a quote or an opportunity, wants to be called back, and
   _"**non esiste uno stato intermedio**"_ → that case drove
   [OI-419](../items/OI-419%20The%20client%20was%20told%20to%20send%20a%20dynamic%20fake%20VAT%20in%20a%20hidden%20form%20field.md).
3. 🔑 **He found the incomplete picklists** under `Categoria` / `Sottocategoria`,
   naming `piattaforma` and its missing children, and undertook to produce one
   definitive list with Elisa Migliano →
   [OI-422](../items/OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md).
   He had already mailed subcategories to Fabrizio Mastracci.
4. 🟢 **He took the operating rule away correctly**: in a form's data source, choose
   `Lead` by default when it is not known whether the person is already an Account,
   because the CRM rule recognises Accounts — _"A prescindere io seleziono lead"_ —
   and `Account` only for a nurturing funnel on known customers.
5. He raised the vocabulary confusion between `tipologia attivita`, `tipo lead` and
   `origine del lead`, and asked whether products outside the three opportunity types
   are still `Vendita da tutor`. **Answered: yes, except the Plus products.**

## What he needs next

🔴 **Marketing flow help, from Fabrizio Mastracci** — his own statement on leaving:
_"devo alcune domande su come gestire i flussi, come creare alcune regole piuttosto
che condizione … marketing"_. Elena Spini routed him to Fabrizio Mastracci. ⚠ **No
meeting was booked for it**; the 14 December session is Rebecca Marmo's ticket
agenda ([OI-418](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)).

**Owed:** his role and team, whether he holds a Salesforce user, and the definitive
category list he undertook to produce.
