---
name: reminders-and-campaigns
description: Review and act on Recordale reminders and WhatsApp campaigns. Use to check reminder stats and why a reminder exists, to see campaign results and recipients, preview an audience, and, only with the person's explicit OK, create reminders or campaign drafts with run_recordale_action. Sending costs credits and is never done without confirmation.
---

# Reminders and campaigns

**Reply in the language the person writes in**, in plain words for a shop owner. Follow the `get-started` skill first: read the API docs, choose the account, explore read-only, then confirm, then act.

## Vocabulary (use it exactly)

- **Reminders are CREATED by analyzing sales.** Recordale looks at what a client bought and creates a reminder for when they will probably need it again. The message is **sent later**, on the scheduled day. Never say a reminder "was sent" when it was only created, and never say "creating a reminder sends a message".
- **Campaigns** are WhatsApp messages to a chosen audience. A campaign starts as a draft; nothing reaches clients until it is launched.
- **Credits**: every WhatsApp message sent consumes credits.

## Reviewing (read-only, `run_recordale_script`)

Check exact names in `recordale_api_docs` (namespaces `reminders`, `campaigns`, `templates`, `credits`).

- **Reminders**: list them, see stats, and use the explain operation to say why a reminder was created for a client and when it will be sent.
- **Campaigns**: list them, read results (sent, delivered, replies, purchases after the message) and recipients. Present results as a small table and say which message or version performed best.
- **Audience preview**: preview who a campaign would reach before drafting it, and report the count.
- **Credits**: read the balance before proposing anything that sends.
- Compare against the previous campaign or period when useful, and be honest about small numbers.

## Acting (`run_recordale_action`)

Only when the person asks for a change. Steps:

1. **Read first** with `run_recordale_script`: find the exact clients, products, dates and the credit balance. Never act on a guess.
2. **Describe it in plain words**, covering all of these:
   - who (how many clients, and a few example names),
   - what exactly will be created or changed,
   - how many WhatsApp messages could result and how many credits that is,
   - which day or schedule applies,
   - whether anything is sent now or only prepared.
3. **Ask for an explicit OK in the chat** and wait. "Sounds good", "dale" or "yes" to your description counts; silence or a different request does not.
4. **Run a minimal action script** containing only the approved changes. If the confirmation text from the tool differs from what you described, stop and re-explain.
5. **Report the result** from what the tool returned: what ran, what did not, and what happens next (for example "the reminder will be sent on <day>").

### What each kind of action means

- Creating a campaign draft or editing its message does not reach clients and does not spend credits, but say so explicitly and describe the draft.
- Campaigns (drafts included) need the business's own WhatsApp Business number connected in Recordale. If the account has none, Recordale refuses: explain it and suggest connecting a number under Integraciones; do not retry.
- Creating a campaign message also submits its template to Meta for approval. Say so before asking for the OK.
- Launching, resuming or test-sending a campaign, sending now, replying in the inbox, and creating or rescheduling reminders can reach clients or spend credits. Treat them as confirmed actions: full description and a clear OK first, every time.
- Deleting or cancelling things is permanent; name what will disappear and how many.
- If the person approves several changes, run them in one small script only if they were all described and approved together.

### Never

- Never use `run_recordale_action` to test, to "see what happens", or to read.
- Never launch or send as a side effect of something the person asked only to prepare or review.
- Never exceed the approved audience, message or schedule, even slightly.
- Never promise results (sales, response rates); report only measured data.

## Messages and templates

WhatsApp messages with buttons or media use Meta-approved templates, which can take time to approve. When drafting message text, keep it short, friendly, in the business's own voice and in the language of its clients, and show it to the person before saving. Check the docs for what the message operations accept; do not invent fields.
