# Trade Log

Running log of every trade **executed**, **considered-and-rejected**, and every
**guardrail/kill-switch event**. One entry per trade. Newest at the top of each section.

Account baseline: **$100.00** · Per-trade cap: **$10** · Daily: **3 trades / $30 notional**
· Max position: **25%** · Max sector: **40%** · Mode: **ask-before-every-trade**

> No trades have occurred. Robinhood MCP is not yet connected, so no `get_portfolio`
> baseline has been recorded.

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

_(none yet)_

Template:
```
### [YYYY-MM-DD HH:MM ET] TICKER — REJECTED
- What I saw: ___
- Why rejected: (guardrail block / failed entry signal / blackout / low confidence / other)
```

---

## Guardrail & kill-switch events

_(none yet)_
