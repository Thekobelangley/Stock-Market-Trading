# SETUP.md — Connecting the trading agent

This agent runs in the **Claude Code web environment**. Two external connectors
must be added to the environment (not committed to this repo): the Robinhood
Trading MCP and a two-way Telegram MCP.

> 🔒 **Secrets rule:** OAuth tokens and bot tokens are configured in the
> environment's connector/secret settings, **never** in a file that gets pushed
> to git. `.mcp.json.example` in this repo is a *reference template only* —
> it contains no real secrets.

---

## A. Robinhood Trading MCP

**Endpoint:** `https://agent.robinhood.com/mcp/trading` (transport: HTTP)

1. In Robinhood, open a **dedicated Agentic Trading account** (separate from your
   main portfolio) and fund it with **exactly $100** — nothing more. This account
   boundary is your true maximum loss.
2. In the Claude Code **web** environment, add a custom MCP connector pointing to
   the endpoint above. See: https://code.claude.com/docs/en/claude-code-on-the-web
3. Complete the **OAuth login** to Robinhood when prompted. You do this — the agent
   cannot authenticate on your behalf.
4. Verify: once connected, the agent can call `get_portfolio`,
   `review_equity_order`, and `execute_equity_order`. First action will be
   `get_portfolio` to read back the real balance.

> For reference, the local-CLI equivalent (a *different* Claude instance, not the
> web session) is:
> `claude mcp add robinhood-trading --transport http https://agent.robinhood.com/mcp/trading`

---

## B. Telegram MCP (two-way)

Purpose: send trade theses/previews to your phone and receive your approval back —
pairs with **ask-before-every-trade** mode.

**Recommended server:** [`mcp-communicator-telegram`](https://github.com/qpd-v/mcp-communicator-telegram)
(ask-a-question / get-a-reply over a Telegram bot). ⚠️ **Vet any third-party MCP
before giving it your bot token** — it will be able to send/receive on that bot.

1. Message **@BotFather** on Telegram → `/newbot` → save the **bot token**.
2. Get your **chat ID**: message @userinfobot, or start your bot and read the
   `chat.id` from `https://api.telegram.org/bot<TOKEN>/getUpdates`.
3. Add the Telegram MCP as a connector in the web environment, with
   `TELEGRAM_TOKEN` and `CHAT_ID` supplied as **environment secrets**.
4. Verify: the agent can send you a message and receive your typed reply.

---

## C. Reality check on "always-on"

The web session is **ephemeral** and only acts while a session is live. It does
**not** watch the market 24/7 by itself. Unattended/scheduled operation is a
separate setup (scheduled triggers) — decide later, not required to start.

---

## D. First-run checklist

- [ ] Robinhood agentic account funded at $100, connector added, OAuth done
- [ ] `get_portfolio` returns a real balance (logged as baseline in `logs/trade-log.md`)
- [ ] Telegram MCP connected, test message + reply confirmed
- [ ] `strategy.md` watchlist filled and entry/exit rules signed off (no longer DRAFT)
- [ ] Approval mode confirmed: ask-before-every-trade
