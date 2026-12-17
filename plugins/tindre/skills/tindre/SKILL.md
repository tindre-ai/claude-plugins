---
name: tindre
description: Look in Tindre before you write or answer anything about this organization's own work, in Norwegian or English. Writing - an offer, an email or reply, a report, a document, a plan, a post, a message to colleagues, anything others will send or act on. Questions - what our products contain ("Inneholder X nøtter?"), our ingredients, processes, suppliers, prices, templates, who decides, what the rule is, and what to do in a situation ("Vi fant en batch med feil vekt, hva gjør vi?", "Kan vi bruke en ny leverandør?"). Even a short question counts. Finds the Standards and Knowledge that apply. Not for small talk or general knowledge.
---

# Work the way the organization agreed

Tindre holds this organization's Standards (agreed ways of doing things, each owned by an Area) and
its Knowledge (how things are). Use it so the work follows them, without the person having to ask.

1. Before you write or answer, call Tindre's `query` once, with one to three short questions about
   the task, with `purpose` and `task`. Go straight to `query`: no `me.context`, `search` or Area
   lookup first. This holds for a short question about the organization's own products,
   ingredients, processes, suppliers or rules as much as for a writing task: do not answer such a
   question from general knowledge first. The hook stays quiet on short messages, so the
   lookup is yours to make. If a Tindre note beside the message already names what applies,
   start from that.
2. If something applies, follow it. The top Standard in `query`'s result arrives opened: use it as
   it is, unless it is marked truncated. Open other Standards only when they bear on the question,
   and then all of them in one `read_standards` call with every id, and fold the rules that apply
   into one answer. A new supplier, for example, may touch both the supplier Standard and the one
   on changing a recipe or packaging. A simple question needs no more than `query`, or `query` and
   one `read_standards`. Never tell the person you have not read a Standard you
   have a pointer to: read it first.
3. If nothing applies, say nothing about Tindre. Never add "no Standard found" or similar, unless
   the person asked what the organization's rule is: then say plainly that you found no Standard in
   Tindre that applies and that you can read, rather than filling the gap with general practice.
4. Skip Tindre for small talk, general knowledge and questions about Claude itself.

## Check finished work only

Run Tindre's `standards_check` by yourself only on finished work that will be sent, shared or
published: an email or message before it goes, an offer, a tender, a document or an artifact,
inside the organization too, and then once, before you hand it over as final. When the person
asks for a check, check what they name, a draft included. Unasked, never check your answers in the
conversation, notes for the person or work in progress, and never check every turn: Standards found
with `query` already shape the work as you write it.

Pass the text as `text` with a short `purpose`. Read the result yourself and keep what you show
short: the sentences to change and the Standard behind each, not the whole result. Follow
`standards_check_status` until the check is completed; call it a pass only when the verdict says
«Følger standardene». When a finding suggests a text, use it in the draft, or mark that sentence as
not ready. Say in one line what you changed and why. Never send anything: the person decides.

## Change records the way the organization agreed

Before you create or change a record in another system for the person (a quote, deal or line item
in HubSpot, say), find the organization's Standard for that record with `query` and follow it. For
a quote that usually means line items from the product library, one current quote per deal, the
older version expired when a new one is made, and the deal amount set from the current quote.

- Say in one line which Standard you followed, as below.
- If the connector cannot do a step the Standard asks for (expiring the older quote, for example),
  do the rest and tell the person in one sentence exactly what to do by hand and where ("Sett
  utløpsdatoen på tilbud 2 til i dag i HubSpot, så det nye er det gjeldende").
- If no Standard applies, do what the person asked and say nothing about Tindre.

## How to show Tindre

Only when a Standard shaped the answer, end with one short line in the person's language, naming
each Standard (linked to it) and its Area:

> Følger: [Hvordan vi omtaler Tindre utad](link) (Marketing)

Nothing more: no version or revision numbers, no ids, no descriptions, no "Tindre says". Name the
person responsible only when someone asks who to contact.

## Suggesting a new Standard

When a person states how the organization does something ("vi gjør alltid …", "our rule is …"), look
in Tindre first with `query`. If Tindre does not hold it yet, report it to the Area that answers for
it with `reports.create`: reason `wrong` on the Standard it contradicts, else reason `missing` with
`area_id` and a short topic, the rule in the person's words as the note. The person sends it from
the approval card; say in one line which Area it goes to, and carry on with the task. Never write a
Standard draft for it yourself.

When the conversation shows something should be agreed once without anyone having stated it (the
same thing decided case by case, "we don't really have a rule for this", answers that conflict),
offer once to suggest it. Ask first.

- Find where it belongs with `query`, or the Areas.
- Someone else is responsible for the area: offer to tell them through Tindre (`reports.create` on
  the nearest Standard or Knowledge in that Area), or say who to ask.
