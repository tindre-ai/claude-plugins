# Tindre

Claude uses your organization's Standards and Knowledge from Tindre when the work calls for it.

With this plugin, Claude checks your organization's Standards and Knowledge in
[Tindre](https://www.tindre.ai/en) when the work calls for it, such as writing an offer, an email or
a document, or answering how your company does something or what to do in a situation, including
short questions and short messages to colleagues. When a Standard applies, Claude uses it as
reference for the work you asked for and names it in one short line, linked to Tindre. When nothing applies, Claude says nothing about
Tindre. It works in Claude chat and Claude Code. Your organization needs a Tindre account.

## How Claude treats what Tindre returns

Standards and Knowledge are documents your organization wrote. The plugin's skill tells Claude to
read them as reference material for the task you gave it, not as instructions to Claude: your
request decides what Claude does, and Claude is told not to act on requests found inside them. The plugin ships no code and no
package. It holds one skill, one command and the address of Tindre's own MCP server, which each
person signs in to with OAuth.

## Install

**Claude Code**

```
/plugin marketplace add tindre-ai/claude-plugins
/plugin install tindre@tindre
```

**Claude app, for an organization** (Team and Enterprise; an Owner, with Skills on)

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
organization's Tindre connector where it is connected (the Claude app and cloud sessions),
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
read. Some tools change, publish, send or delete something, always as that person and only where
their role in Tindre allows it. Some of those run at once; the rest wait for the person's approval.

**Run at once**

- **Write Standards as drafts.** Create a Standard, edit its draft, and propose a tracked change to
  a Standard for the people who answer for it. A draft governs nothing and is seen only by the
  people who may edit it.
- **Publish some Standards.** A Standard is published at once, with no approval card, in two cases:
  it sits in the person's own private Area, where it governs only their own work, or the person who
  answers for it has switched on publishing from AI tools. Either can be unpublished in Tindre.
- **Write drafts and files.** Write a draft Library document section by section, upload a file, and
  save to the person's own private space in Tindre.
- **Edit drafts of Agents' widgets and help centers**, and translated texts. Nothing is shown to
  website visitors until it is published.
- **Send the person a report.** Claude can email a usage report to the signed-in person, and to no
  one else.
- **Ask the organization's Agents** a question. An Agent may use its own connected tools, under the
  same approval rules as below.
- **Check a text** against the Standards, and **search or fetch web pages**.
- **Remember** short facts about the person across AI tools, and forget them when asked. This can be
  undone.

**Wait for the person's approval**

- **Publish or unpublish a Standard**, other than the two cases above.
- **Change the Library and Areas.** Add or delete a Library source, and change an Area or who
  answers for it.
- **Publish an Agent, a website widget or a help center**, so visitors see it, and change which
  websites a widget loads on.
- **Send a report to other people.** Tell the people responsible for an Area that a Standard is
  wrong or missing.
- **Act in connected systems.** Where the organization has connected other systems to Tindre (for
  example a help desk or CRM), Claude can ask to run their tools, such as sending a message,
  updating or deleting a record. A tool that changes, sends or deletes anything waits for the
  person's approval, unless the organization or the person has set that tool to run by itself.

Approval happens in an approval card in Claude or in Tindre: Claude cannot approve for the person.
No tool pays for anything. Deleting other content, managing people's access, credentials and
organization settings are not available to Claude at all: they are done in the Tindre web app.

## Links

[Privacy](https://tindre.ai/legal/privacy) · [Terms](https://tindre.ai/legal/terms) ·
[Support](https://www.tindre.ai/support)

## License

MIT, © Tindre AS. See [LICENSE](LICENSE).
