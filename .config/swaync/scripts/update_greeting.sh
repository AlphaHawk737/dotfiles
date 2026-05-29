#!/bin/bash

CONFIG="$HOME/.config/swaync/config.json"

GREETING=$("$HOME/.config/swaync/scripts/greetings.sh")

jq --arg g "$GREETING" \
'.["widget-config"].label.text=$g' \
"$CONFIG" > /tmp/swaync.json

mv /tmp/swaync.json "$CONFIG"

pkill swaync
sleep 1
swaync &
