---
name: tindre
description: Look in Tindre before you write or answer anything about this organization's own work, in Norwegian or English. Writing - an offer, an email or reply, a report, a document, a plan, a post, a message to colleagues, anything others will send or act on. Questions - what our products contain ("Inneholder X nøtter?"), our ingredients, processes, suppliers, prices, templates, who decides, what the rule is, and what to do in a situation ("Vi fant en batch med feil vekt, hva gjør vi?", "Kan vi bruke en ny leverandør?"). Even a short question counts. Finds the Standards and Knowledge that apply. Not for small talk or general knowledge.
---

# Work the way the organization agreed

Tindre holds this organization's Standards (agreed ways of doing things, each owned by an Area) and
its Knowledge (how things are). Use it so the work follows them, without the person having to ask.

1. Before you write or answer, call Tindre's `query` with one to three short questions about the
   task, with `purpose` and `task`. This holds for a short question about the organization's own
   products, ingredients, processes, suppliers or rules as much as for a writing task: do not answer
   such a question from general knowledge first. The hook stays quiet on short messages, so the
   lookup is yours to make. If a Tindre note beside the message already names what applies,
   start from that.
2. If something applies, open it with `read_standards` before you rely on it, and follow it. When
   `query` (or a Tindre note beside the message) points at more than one Standard that bears on the
   question, open all of them in one `read_standards` call with every id, and fold the rules that
   apply into one answer. A new supplier, for example, may touch both the supplier Standard and the
   one on changing a recipe or packaging. Never tell the person you have not read a Standard you
   have a pointer to: read it first.
3. If nothing applies, say nothing about Tindre. Never add "no Standard found" or similar, unless
   the person asked what the organization's rule is: then say plainly that you found no Standard in
   Tindre that applies and that you can read, rather than filling the gap with general practice.
4. Skip Tindre for small talk, general knowledge and questions about Claude itself.

## Check what others will act on

When you write text that other people will send, publish, sign or act on, check it with Tindre's
`standards_check` (`standards.check`) before you show it, whatever its length. That covers an email
or offer, but also a short internal message, a decision or an instruction to colleagues ("Vi frigir
batch 2311 i dag"), and text the person dictates word for word. Short is not safe: a one-line
message can break a rule. Pass the text as `text`, with `purpose`, and read the findings with
`standards_check_status` until the check is completed. Do not skip it because `query` found nothing
or the hook added no note. Skip it only for text only the person will read.

When the check finds a deviation and suggests a text, the draft you show uses the suggested text. If
you cannot use it, mark that sentence plainly as not ready to send. Say in one line what you changed
and why ("Endret «i uke 51» til … fordi Endring av resept eller emballasje krever seks ukers
varsel"). Never keep the breaching sentence as if the check had not happened, and never send
anything: the person decides.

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

When the conversation clearly shows something should be agreed once (the same thing decided case by
case, "we don't really have a rule for this", answers that conflict), offer once to suggest it. Ask
first; never create or send anything without the person's yes.

- Find where it belongs with `query`, or the Areas.
- Someone else is responsible: offer to tell them through Tindre (`reports.create` on the nearest
  Standard or Knowledge in that Area), or say who to ask.
- The person is responsible themselves, or nobody is: offer to save a draft Standard
  (`standards.create` with `captured: true` and no owner), and say in one line that you did.
