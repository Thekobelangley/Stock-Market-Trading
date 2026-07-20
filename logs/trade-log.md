# Trade Log

Running log of every trade **executed**, **considered-and-rejected**, and every
**guardrail/kill-switch event**. One entry per trade. Newest at the top of each section.

Account baseline: **$100.00** · Per-trade cap: **$10** · Daily: **3 trades / $30 notional**
· Max position: **25%** · Max sector: **40%** · Mode: **ask-before-every-trade**

> No trades have occurred yet.

## Baseline

| Field | Value |
|-------|-------|
| First `get_portfolio` (Agentic acct ••••1155) | 2026-07-20 |
| Account value | $100.00 |
| Cash | $100.00 |
| Buying power | $100.00 |
| Open positions | None |
| Account type | Cash (no margin) |

Connection confirmed live via `get_portfolio`. Starting P&L reference: **$100.00**.

---

## Entry template (copy for each executed trade)

```
### [YYYY-MM-DD HH:MM ET] TICKER — BUY/SELL — Qty @ $Price
- Notional: $___  (___% of account)
- Signal / trigger: ___
- Strategy rule satisfied (entry/exit §): ___
- Confidence: Low / Medium / High
- Guardrail checks: per-trade ✔/✘ | daily-count ✔/✘ | daily-notional ✔/✘ | concentration ✔/✘ | sector ✔/✘ | blackout ✔/✘
- review_equity_order warnings read back: ___
- User approval: yes/no (mode: ask-before-every-trade)
- Outcome (filled on close): P&L $___ / ___%  |  exit reason: ___
```

---

## Executed trades

_(none yet)_

---

## Considered & rejected

### [2026-07-20 ~03:10 ET] SPY — NO ENTRY (signal check)
- What I saw: price $743.18, 200-day SMA $696.69 (price above MA ✔), RSI(14) daily = 48.4.
- Why no trade: entry requires RSI(14) < 35; 48.4 is mid-range, not oversold. Trend
  filter met but momentum trigger not met. Market also closed (pre-open).
- Action: standing by. No order placed.

Template:
```
### [YYYY-MM-DD HH:MM ET] TICKER — REJECTED
- What I saw: ___
- Why rejected: (guardrail block / failed entry signal / blackout / low confidence / other)
```

---

## Guardrail & kill-switch events

_(none yet)_
