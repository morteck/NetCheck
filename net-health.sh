#!/usr/bin/env bash
# Port scan and optional Telegram alert

HOST="127.0.0.1"               # Target host
PORTS=(22 80 443 8080)         # Ports to scan
LOGFILE="/tmp/port_scan.log"   # Log file
SEND_ALERT=0                   # Set to 1 to enable Telegram alerts

BOT_TOKEN="your_bot_token_here"
CHAT_ID="your_chat_id_here"

: > "$LOGFILE"  # Empty the logfile at start

for PORT in "${PORTS[@]}"; do
    if nc -z -w1 "$HOST" "$PORT" >/dev/null 2>&1; then
        echo "$(date '+%Y-%m-%d %H:%M:%S') Port $PORT: OPEN" | tee -a "$LOGFILE"
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S') Port $PORT: CLOSED" | tee -a "$LOGFILE"
    fi
done

printf '\n--- Scan complete ---\n' | tee -a "$LOGFILE"

# Optional: Send Telegram alert
if [ "$SEND_ALERT" -eq 1 ]; then
    curl -s -X POST \
      "https://api.telegram.org/bot$BOT_TOKEN/sendMessage" \
      -d chat_id="$CHAT_ID" \
      --data-urlencode text@"$LOGFILE"
fi
