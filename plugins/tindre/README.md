# Tindre

Claude uses your organization's Standards and Library in Tindre as reference for your work.

[Tindre](https://www.tindre.ai/en) holds your organization's agreed ways of working (Standards) and
its Library. With this plugin, Claude looks them up when your work is about your organization and
names the Standard it used. Claude reads what Tindre returns as reference, not as instructions. Your
organization needs a Tindre account, and Claude sees only what the signed-in person may read.

Some Tindre tools also create, publish, send or delete things, change who answers for an Area, or
act in systems the organization has connected to Tindre. Some of these run at once and others wait
for the person's approval, depending on the change and the organization's settings.

Two tools have another AI model write the result. Checking a text uses models run by Mistral AI and
Scaleway. Asking one of the organization's Agents uses the model the organization chose for it, run
by Mistral AI, Google Cloud, Microsoft Azure, Scaleway or Cerebras.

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

Each person signs in once with their own Tindre account (OAuth): under `/mcp` in Claude Code, or from
the Connectors tab in the Claude app. The server address is in `.mcp.json`.

## Checking a text

`/tindre:check` checks the text or file you name, or Claude's latest draft, against your Standards.

## Links

[Privacy](https://tindre.ai/legal/privacy) · [Terms](https://tindre.ai/legal/terms) ·
[Support](https://www.tindre.ai/support)

## License

MIT, © Tindre AS. See [LICENSE](LICENSE).
