#!/bin/bash

killall swaync 2>/dev/null
killall waybar 2>/dev/null

while pgrep -x waybar >/dev/null; do
	sleep 0.1
done

while pgrep -x swaync >/dev/null; do
	sleep 0.1
done

swaync &
waybar &
