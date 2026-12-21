---
id: OI-460
type: open-item
status: open
owner: Elisa Migliano
with: Fabrizio Paganelli, Elena Spini, Aurel Mrruku
org: both
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-445]
blocks: []
severity: medium
uncertain: the mapping itself does not exist - Elisa Migliano owes which macrocode selects which template, with no date given. Whether "macrocodice prodotto" means Categoria_Prodotto__c, the article-code prefix under the Regole Codifica rules, or a third thing was not stated in the room. Whether the design is custom metadata plus a flow, as Elena Spini proposed, or something Aurel Mrruku would build differently, was left as "ce lo vediamo poi noi". The count of templates is "massimo tre" per Fabrizio Paganelli and "tre modelli di vendita" per Elisa Migliano, not an enumerated list
source: meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md 00:38:08-00:48:52
---

# OI-460 - The acceptance email template must be chosen by product macrocode

**Pienissimo sends a different quote-acceptance email for courses, for the platform and
for Performance. Salesforce sends one. The 21 December call agreed the system must pick
the template automatically, and keyed that choice to the product macrocode rather than
to the quote type - because the same service is sold through several channels.**

## What was agreed

Fabrizio Paganelli, 00:38:08:

> _"per ogni preventivo o per ogni macrovendita noi mandiamo una tipologia di mail
> diversa … diciamo che massimo sono tre mail diverse."_

Aurel Mrruku's constraint, 00:40:47:

> _"Puoi creare n test email, ma in qualche modo in automatico il sistema deve capire
> sempre in modo dinamico quale di questi testi vuoi utilizzare per quel preventivo … e
> come fai poi il legame col prodotto? Adesso non c'e niente, non c'e una logica del
> genere … e fattibile, non sto dicendo che non e fattibile, ma adesso per come sono
> messe le cose in produzione non e gestita in questo modo."_

Elisa Migliano first suggested keying on the quote type, then **rejected her own
suggestion with the reason that matters** (00:47:53):

> _"io andrei piu con il codice del **il macrocodice del prodotto** perche il servizio
> performance lo possiamo vendere anche con Wo-Commerce e un anno con Pienissimo lo
> possono vendere con Wcommerce, con i tutor, cioe non e una legge, diciamo, una
> tipologia di vendita."_

So the channel does not determine the document; the product does. Elena Spini named the
mechanism (00:48:52):

> _"Un casso metadata che mi dice quale email template devo usare e poi ci sara un flusso
> che mi dice se e cosi usa quello, usa quell'altro."_

Aurel Mrruku confirmed the reading - _"quindi intende proprio in base all'offerta quale
email template andare a pescare … una tabella"_ - and Elena Spini closed it with
_"idealmente e cosi"_.

## What is owed, and by whom

- **Elisa Migliano** owes the **mapping**: which macrocode selects which template. She
  said she would settle it with Fabrizio Paganelli straight after the call
  (_"parlo un attimo con Fabrizio, posto riunione e capiamo un attimo prima di darvi
  soluzioni affrettate"_, 00:47:53). ⚠ Nothing in mail or Slack shows it arriving.
- **Elisa Migliano** also owes a re-read of the three example mails the client supplied
  months ago: Elena Spini asked _"valgono ancora quelle o avete cambiato qualcosa?"_ and
  got _"le riguardo perche sono passati un tot di mesi"_ (00:44:39). Elena Spini was to
  re-send the Performance example.
  🟢 The source file `Esempi Email - CONTRATTI PIENISSIMO PER TIPOLOGIE DI ORDINI.pdf`
  (Drive `1CSumLzbRiQ21iJwV8Kz4GR8ErtcvzMS3`) **was touched at 21/12 11:49:02Z**, during
  the call, consistent with that exchange. 🔒 It was not opened by this sweep.
- **ROMI** owes the transcoding table and the flow. No date, no estimate, no priority was
  set on it; the sheet carries row 8 with a blank priority and the note _"Elisa ci fa
  sapere il mapping prodotti-tipologia Email Templae"_.

## What this does not cover

The separable half - that the client can edit the **text** of `Quote Acceptance Request`
themselves in Classic email templates - was settled in the same stretch and belongs to
[OI-445](OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md).

## Related

- [OI-183 The checkout email template choice is with the client](OI-183%20The%20checkout%20email%20template%20choice%20is%20with%20the%20client.md)
- [How the Quote acceptance email action works](../How%20the%20Quote%20acceptance%20email%20action%20works.md)
- [The Regole Codifica Codici Articolo workbook](../The%20Regole%20Codifica%20Codici%20Articolo%20workbook.md)
