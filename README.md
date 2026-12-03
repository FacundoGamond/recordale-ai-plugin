# Recordale AI plugin

Connect an AI assistant to [Recordale](https://recordale.com), the platform that helps businesses of any kind bring clients back with automatic WhatsApp reminders and campaigns.

The plugin bundles:

- the Recordale remote MCP server (`https://recordale.com/mcp`, OAuth sign-in), and
- three skills that teach the assistant how to use it safely: read the API docs first, explore read-only, explain in plain words what will happen, and act only after the person says OK in the chat.

The same skills work in Claude, ChatGPT/Codex and Gemini.

## What you can do

- Compare sales between months, find lapsed clients, see top products and what is bought together.
- Review reminders and campaign results.
- Create reminders or campaign drafts, always after an explicit confirmation (who, what, how many messages, how many credits, which day).

Recordale exposes three tools: `recordale_api_docs`, `run_recordale_script` (read-only) and `run_recordale_action` (changes data, sends WhatsApp, spends credits). All behavioral guidance lives in the skills.

## Install

### Claude

- Claude directory: Customize > Plugins, search for Recordale (once listed).
- From this repo: add the repository as a plugin marketplace/source or load it locally; Claude reads `.claude-plugin/plugin.json`, the root `.mcp.json` and `skills/`.
- Without the plugin: add `https://recordale.com/mcp` as a custom connector and sign in.

### ChatGPT / Codex

- ChatGPT plugin directory: search for Recordale (once listed). The portable Agent Plugins manifest is the root `plugin.json` with `mcp.json`.
- Without the plugin: add `https://recordale.com/mcp` as a custom MCP connector/app and sign in.

### Gemini

Gemini has no plugin store, so install the pieces manually:

1. Skills: copy each folder in `skills/` into `.agents/skills/` of your project (Gemini CLI / Antigravity), or import them in Gemini in Chrome at `chrome://skills`. They are plain `SKILL.md` files.
2. MCP: add `https://recordale.com/mcp` as a remote MCP server (Streamable HTTP) in your Gemini client and sign in with your Recordale account.

## Structure

```
.claude-plugin/plugin.json   Claude manifest
.mcp.json                    Claude MCP config
plugin.json                  OpenAI portable Agent Plugins manifest
mcp.json                     OpenAI portable MCP config
skills/                      Shared SKILL.md files (all platforms)
  get-started/
  analyze-sales-and-clients/
  reminders-and-campaigns/
scripts/build-openai-zip.sh  Builds the OpenAI upload ZIP (adds logo/icon from recordale.com)
```

There are intentionally no hooks and no agents.

## Privacy and support

- Privacy policy: https://recordale.com/politica-de-privacidad
- Terms: https://recordale.com/terminos-y-condiciones
- Support: support@recordale.com
- Skills never print tokens or credentials, and every change requires explicit confirmation in the chat.

## License

MIT, see [LICENSE](LICENSE). The Recordale name and logo are not covered by the license.
