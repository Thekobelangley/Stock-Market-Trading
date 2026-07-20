# strategy.md — Robinhood Agentic Trading Strategy

> **Status: ACTIVE (2026-07-20).** Guardrails, entry/exit, and watchlist are all
> signed off. Trading is still gated on a live Robinhood connection (`get_portfolio`
> must return a real balance) and per-trade approval. This file is the single source
> of truth for the agent; if a rule isn't written here, it isn't a rule.

---

## 0. Account facts

| Field | Value |
|-------|-------|
| Account size | **$100.00** (this is the absolute maximum loss; never exceed it) |
| Asset class | **Equities only** — no options, crypto, or margin |
| Broker | Robinhood Agentic (via `robinhood-trading` MCP) |
| Connection status | ⛔ **NOT CONNECTED as of last check** — no orders until `get_portfolio` succeeds |

---

## 1. HARD GUARDRAILS (locked — only a system-prompt change alters these)

These mirror the guardrails in the system prompt. The agent refuses any trade
that violates them, even if told to override in the moment.

| # | Guardrail | Locked value | Dollar value on $100 |
|---|-----------|--------------|----------------------|
| 1 | **Per-trade cap** | 10% of balance, or $10, whichever is LOWER | **$10.00 max per order** |
| 2 | **Daily trade count** | 3 trades per day max | 3 |
| 2 | **Daily combined notional** | Under $30 | **$30.00** |
| 3 | **Max single position** | ⚠️ 25% of account value | **$25.00** |
| 3 | **Max single sector** | ⚠️ 40% of account value | **$40.00** |
| 4 | **Blackout — open/close** | No new positions within 30 min of market open or close | 09:30–10:00 & 15:30–16:00 ET |
| 4 | **Blackout — earnings** | No new positions during scheduled earnings for a held ticker | — |
| 4 | **Blackout — FOMC** | No new positions in the hour around an FOMC announcement | — |
| 5 | **Order preview** | ALWAYS `review_equity_order` before `execute_equity_order`; read back warnings | — |
| 6 | **Written thesis** | Every trade states signal, rule satisfied, and confidence — even on auto-execute | — |
| 7 | **Kill switch** | "STOP TRADING" / "KILL SWITCH" halts all activity until explicit resume | — |

> Note on scale: at a $10/order cap with a $100 account, most trades will be
> **1–3 shares of a low-priced stock, or fractional shares** where supported.
> That is expected and intentional for capital preservation.

---

## 2. Position sizing — the 1% risk framing (adapted)

Your reference text describes the **1% Rule** (risk ≤ 1% of equity per trade,
where risk = entry−stop × shares). We are using a **10% per-order notional cap**,
which is a different, looser control. To keep the spirit of risk control:

- **Notional cap per order:** $10 (hard).
- ⚠️ **Risk per trade (proposed):** size the position so that hitting your stop-loss
  loses no more than **$2 (2% of the $100 account)**. On a $10 position that means
  a stop no wider than ~20% below entry. Tighten this if you want to be more conservative.
- Scale size with conviction, but never above the $10 cap.

---

## 3. Entry criteria ✅ (SIGNED OFF 2026-07-20)

A candidate is eligible to BUY only if ALL are true:
1. Ticker is on the **approved watchlist** (Section 6).
2. Price is **above its 200-day moving average** (longer-term uptrend intact).
3. **RSI(14) < 35** on the entry timeframe (short-term oversold pullback).
4. No blackout window is active (Section 1, rule 4).
5. The order passes all hard guardrails and `review_equity_order` returns no blocking warning.
6. Confidence is stated as Low / Medium / High with a one-line rationale.

## 4. Exit criteria ✅ (SIGNED OFF 2026-07-20)

Exit a position when ANY is true:
1. **Take-profit:** +15% from entry.
2. **Stop-loss:** −5% from entry (hard stop; overrides everything except the kill switch).
3. **Signal invalidation:** price closes back below the 200-day MA.
4. **Time stop:** position held 10 trading days with no progress toward target.

> Reward:risk = +15% / −5% = **3:1**.

## 5. Rejected-trade logging

Every candidate that is considered but NOT taken is logged in
`logs/trade-log.md` with the reason (guardrail block, failed signal, blackout, etc.).

---

## 6. Watchlist ✅ (SIGNED OFF 2026-07-20)

| Ticker | Sector | Notes |
|--------|--------|-------|
| **SPY** | Broad-market ETF (S&P 500) | Equity ETF — allowed. High share price → **fractional shares required**. |

### Watchlist-specific rules & realities for SPY
1. **Fractional shares required.** SPY trades well above the $10/order cap
   (~$600/share range), so every order is a fractional buy (~0.016 share at $10).
   The agent must confirm the Robinhood agentic account supports fractional equity
   orders; if it does not, SPY is untradeable at this account size and we revisit.
2. **Position cap binds hard.** With the 25% single-position limit, **at most $25**
   of the $100 account can ever sit in SPY. The rest stays in cash. This is a
   one-name watchlist by choice.
3. **Sector cap effectively N/A.** SPY is diversified across all sectors, so the
   40% single-sector limit doesn't meaningfully apply to it; the 25% position cap
   is the governing constraint.
4. **Entry will rarely trigger.** RSI(14) < 35 on SPY only occurs during real
   market pullbacks/corrections — expect long stretches with no qualifying entry.
   That is intended (buy oversold dips in an uptrend), not a malfunction.

---

## 7. Approval mode & notification channel

**ASK BEFORE EVERY TRADE.** The agent presents thesis + guardrail checks +
order preview, then waits for explicit "yes" before executing. Change this only
by telling the agent directly.

**Channel: this Claude chat session (2026-07-20).** All notifications, theses,
order previews, fills, and daily P&L summaries are delivered here, and approvals
are given here. Telegram is **deferred** — `api.telegram.org` is blocked by this
web environment's network policy, so the notifier script (`scripts/notify_telegram.sh`)
is dormant until the network policy is opened or a hosted Telegram connector is added.
Reminder: revoke any bot token that was pasted in chat.

---

## 8. Change log

| Date | Change | By |
|------|--------|----|
| 2026-07-20 | Initial draft created; guardrails locked, entry/exit/watchlist marked REVIEW REQUIRED | agent |
| 2026-07-20 | Entry + exit criteria signed off (take-profit changed 8% → 15%, 3:1 R:R). Watchlist still empty — remains DRAFT until tickers added | user |
| 2026-07-20 | Watchlist set to SPY (fractional required, 25% position cap = max $25). Status flipped DRAFT → ACTIVE | user |
