---
name: analyze-sales-and-clients
description: Read-only analysis of a Recordale account with run_recordale_script. Use for monthly or period comparisons, lapsed or lost clients, best-selling products, products bought together, repurchase cycles and client insights, and for presenting the results as tables or charts. Never changes data.
---

# Analyze sales and clients (read-only)

Everything here uses `run_recordale_script` only. Nothing is written, sent or charged. **Reply in the language the person writes in**, in plain words for a shop owner.

## Before you start

1. If you have not yet, follow the `get-started` skill: call `recordale_api_docs` (narrow with `namespaces`, for example `["sales","clients","items"]`) and choose the account if there are several.
2. Check exact operation names and arguments in the docs. Relevant namespaces:
   - `sales`: listing, aggregation, products bought together (co-purchases), repurchase cycle.
   - `clients`: list, get, categories, insights.
   - `items`: products, categories, brands.
   - `reminders` and `credits` for context when asked.
3. Confirm the period and scope if the question is vague (which months, whole account or one branch). If it is cheap, pick a sensible default and state it.

## Common questions and how to approach them

**Compare months or periods.** Aggregate sales for each period (by total, ticket count, average ticket, optionally by category or branch), compute differences and percentages in the script, and show a small table plus a one-line takeaway. Mention if a period is incomplete (current month so far).

**Lapsed clients.** Define "lapsed" with the person (for example no purchase in 6 months but at least N purchases before). Query clients and their last purchase, filter in the script, return the count and the top rows (name, last purchase date, number of purchases). Do not dump thousands of rows; offer the full list in parts.

**Top products.** Aggregate sales by product for the period, sort by units or revenue, return the top N. Offer to split by category or brand.

**Products bought together.** Use the co-purchase operation for the products that matter and show pairs with how often they appear together. Explain it as "people who buy A also buy B".

**Repurchase cycle.** Use the repurchase-cycle operation to see how often clients buy a product again; useful to judge when a reminder makes sense.

## Writing good scripts

- The script is the body of an async function; top-level `await` works. Only what you `emit` or return comes back.
- Page through results and respect budgets (row and call limits). Filter and aggregate inside the script, not in your head: return summaries, not raw dumps.
- Use `emit.table(...)` for tables, `emit.chart(...)` for charts, `emit.metric(...)` for single numbers and `emit.text(...)` for short notes. Check their exact signatures in the docs.
- Keep each script focused on one question. If it fails, read the error, fix it and rerun once.

## Presenting results

- Lead with the answer in one or two sentences, then the table or chart.
- Round money and percentages; state the period and currency basis you used.
- Say what you could not measure (missing data, partial month) rather than guessing.
- Personal data: show only what the question needs. Phone numbers and similar details come back masked or partial in some operations; keep them that way and never invent them.
- End with a useful next step, such as "I can prepare a reminder or campaign for these clients" (see `reminders-and-campaigns`), but do not start it without being asked.
