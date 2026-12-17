# Tindre

Claude follows your organization's Standards and Knowledge from Tindre when the work calls for it.

With this plugin, Claude checks your organization's Standards and Knowledge in
[Tindre](https://www.tindre.ai/en) when the work calls for it, such as writing an offer, an email or
a document, or answering how your company does something or what to do in a situation, including
short questions and short messages to colleagues. When a Standard applies, Claude follows it and
names it in one short line, linked to Tindre. When nothing applies, Claude says nothing about
Tindre. It works in Claude chat, Cowork and Claude Code. Your organization needs a Tindre account.

## Install

**Claude Code**

```
/plugin marketplace add tindre-ai/claude-plugins
/plugin install tindre@tindre
```

**Claude app, for an organization** (Team and Enterprise; an Owner, with Cowork and Skills on)

1. Download [`tindre.zip`](https://github.com/tindre-ai/claude-plugins/releases/latest/download/tindre.zip).
2. **Organization settings → Plugins & skills → Add → Upload a plugin**, and upload the zip.
3. In the **Inventory** tab, open the plugin's menu → **Default access**, and choose **Required** or
   **Installed by default**.
4. Add Tindre under the organization's **Connectors** (`https://api.tindre.app/mcp`), if it is not
   there already.

**Claude app, just for you**: **Customize → Plugins → Add**, and upload the zip or add this
repository's URL as a marketplace.

## Sign in

Each person signs in to Tindre once, with their own Tindre account, through Tindre's own sign-in. In
Claude Code, sign in to the plugin's Tindre server under `/mcp`; in the Claude app, connect Tindre
from the Connectors tab. Claude sees only what that person may read in Tindre.

## How it connects

The plugin's Tindre server is `https://api.tindre.app/mcp`, set in `.mcp.json`. Claude uses the
organization's Tindre connector where it is connected (the Claude app, Cowork and cloud sessions),
and the plugin's own Tindre server in Claude Code once you have signed in under `/mcp`. A cloud environment that should use the plugin's own server must allow `api.tindre.app` in
its network settings.

## Checking a text

`/tindre:check` checks the text or file you name, or Claude's latest draft, against your Standards.
Claude runs a check by itself only on finished work that will be sent, shared or published, such as
an email before it goes, an offer, a tender or a document shared with colleagues, and then once. It
never checks its answers in the conversation or work in progress. A check never blocks: Claude fixes
the text or tells you which sentence is not ready.

## What the Tindre server's tools can do

Most tools only read: they search and open the Standards and Knowledge the signed-in person may
read. Some tools change things or send something, always as that person and only where their role in
Tindre allows it:

- **Write and publish Standards.** Claude can create or edit a Standard's draft, which governs
  nothing and is seen only by the people who may edit it. Publishing a Standard, so that it governs
  answers, waits for the person's approval.
- **Change the Library and Areas.** Adding, changing or deleting a Library source, and changes to
  Areas, wait for the person's approval.
- **Edit Agents** and their chat widgets, where the person's role in Tindre allows it.
- **Send reports.** Claude can propose a report to the people responsible for an Area, for example
  when a Standard is wrong or missing. It is sent only when the person approves it.
- **Act in connected systems.** Where the organization has connected other systems to Tindre (for
  example a help desk or CRM), Claude can ask to run their tools, such as sending a message or
  updating a record. A tool that changes or sends anything waits for the person's approval, unless
  the organization or the person has set it to run by itself.
- **Ask the organization's Agents** a question, and **check a text** against the Standards.
- **Remember** short facts about the person across AI tools, and forget them when asked. This runs
  at once and can be undone.

Approval happens in an approval card in Claude or in Tindre: Claude cannot approve for the person.
No tool pays for anything. Deleting other content, managing people's access, credentials and
organization settings are not available to Claude at all: they are done in the Tindre web app.

## Links

[Privacy](https://tindre.ai/legal/privacy) · [Terms](https://tindre.ai/legal/terms) ·
[Support](https://www.tindre.ai/support)

## License

MIT, © Tindre AS. See [LICENSE](LICENSE).
