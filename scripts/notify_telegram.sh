#!/usr/bin/env bash
# One-way Telegram notifier for the trading agent.
# Reads secrets from the environment (never hard-code them here / never commit them):
#   TELEGRAM_BOT_TOKEN  - from @BotFather
#   TELEGRAM_CHAT_ID    - your chat id (the agent can auto-detect this the first time)
#
# Usage:  ./scripts/notify_telegram.sh "your message text"
set -euo pipefail

MSG="${1:-}"
if [[ -z "$MSG" ]]; then
  echo "usage: notify_telegram.sh \"message\"" >&2
  exit 2
fi
if [[ -z "${TELEGRAM_BOT_TOKEN:-}" ]]; then
  echo "TELEGRAM_BOT_TOKEN is not set in the environment." >&2
  exit 3
fi
if [[ -z "${TELEGRAM_CHAT_ID:-}" ]]; then
  echo "TELEGRAM_CHAT_ID is not set in the environment." >&2
  exit 4
fi

curl -sS --fail \
  "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
  --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" \
  --data-urlencode "text=${MSG}" \
  --data-urlencode "disable_web_page_preview=true" \
  >/dev/null && echo "sent"
