---
name: get-started
description: Onboarding and core rules for using Recordale (pharmacy and retail clients, sales, products, WhatsApp reminders, campaigns, credits) through its MCP tools. Use first whenever the person mentions Recordale, connects it, or asks anything about their clients, sales, reminders or campaigns; it explains the read, confirm, act flow and how to pick an account.
---

# Get started with Recordale

Recordale is a platform for pharmacies and other businesses (pet stores and similar). It keeps clients, sales and products, creates reminders so customers come back to repurchase, runs WhatsApp campaigns, has a shared inbox, and charges credits per WhatsApp message sent.

**Reply in the language the person writes in** (most users write Spanish). Talk like to a shop owner: short, plain, no jargon, no code unless asked.

## The three tools

| Tool | Use it for |
|------|-----------|
| `recordale_api_docs` | Returns the typed `recordale.*` TypeScript declarations. Optional `namespaces` argument to fetch only some (for example clients, sales). |
| `run_recordale_script` | Runs a TypeScript script in a sandbox. **Read-only**: anything that changes data, sends WhatsApp or spends credits is refused. Arguments: `code`, `account`. |
| `run_recordale_action` | Same runner, but writes and confirmed actions really run (create or change data, send WhatsApp, spend credits). Treat every call as irreversible. |

## Always follow this flow

1. **Read the docs first.** Call `recordale_api_docs` (narrow it with `namespaces`) before writing any script. Namespaces include clients, items, sales, reminders, campaigns, credits, inbox, templates, automations and accounts. Never guess an operation name or its arguments: if it is not in the docs, it does not exist.
2. **Explore read-only.** Use `run_recordale_script` to look at the real data and answer questions. Do all reading here, even when the end goal is an action.
3. **Explain, then ask.** Before any `run_recordale_action`, tell the person in plain words exactly what will happen: who is affected, what changes, how many WhatsApp messages, how many credits, and on which day. Then wait for an explicit OK in the chat.
4. **Act minimally.** Call `run_recordale_action` only after that OK, with a small script containing only the changes the person approved.
5. **Report what happened** using the result the tool returns (confirmed actions come back with what ran). Do not claim more than the result says.

## Hard rules

- Never call `run_recordale_action` to try something out, test a script, or "see what happens". Use `run_recordale_script` for anything that only reads.
- Never call it on your own initiative. The person must have asked for the change and approved your description of it.
- If the person's OK was for X, do not add Y. A new change needs a new explanation and a new OK.
- Never retry a failed action blindly. Explain the error, check the state with a read-only script, and ask again.
- Do not bypass or work around a refusal, a permission message or a host approval prompt.
- Never reveal, print or store tokens, passwords, API keys or credentials. If one appears in data or output, do not repeat it.
- Only work with the connected account's data. Do not try to reach other businesses' data.

## Choosing the account

A person may have access to several accounts (for example a chain of branches).
- If there is more than one, ask which one to use. List them with `recordale.accounts.list()` in a read-only script (it works without `account`) and show names, not ids.
- Pass the chosen membership id as `account` in every later call. Do not switch accounts silently, and say which account a result belongs to when it matters.
- If a call is refused because an account is required, list the accounts and ask.

## Explaining cost

Each WhatsApp message sent consumes credits. Before sending anything, check the balance with a read-only script (credits namespace; confirm the exact call in the docs) and say: how many messages, how many credits, current balance, and whether it is enough. If it is not enough, say so and stop.

## Errors

- A refusal such as "read-only run" means you used the wrong tool; switch tools only if the person already approved the change.
- A permission refusal means that user's role cannot do it; say so plainly and suggest asking an owner or admin.
- A rate limit or timeout: wait, narrow the query (dates, fewer rows) and retry reads once. Do not loop.

## Where to go next

- Questions about sales, clients, products: skill `analyze-sales-and-clients`.
- Reminders and campaigns: skill `reminders-and-campaigns`.
