#!/bin/bash

hour=$(date +%H)

if [ "$hour" -ge 5 ] && [ "$hour" -lt 11 ]; then
    greetings=(
        "☀ Rise and rice"
        "🌸 Morning glow"
        "☕ Coffee and keybinds"
        "🌅 New pixels, new day"
    )

elif [ "$hour" -ge 11 ] && [ "$hour" -lt 17 ]; then
    greetings=(
        "🌤 Flow state engaged"
        "💻 Building something?"
        "⚡ Productivity arc"
        "🌺 Afternoon vibes"
    )

elif [ "$hour" -ge 17 ] && [ "$hour" -lt 22 ]; then
    greetings=(
        "🌆 Neon evening"
        "🎵 Sunset and synths"
        "🌙 Hyprland hours"
        "✨ Evening energy"
    )

else
    greetings=(
        "🌌 Midnight session"
        "🌙 Night owl mode"
        "✨ Pixels after dark"
        "🎧 Late-night focus"
    )
fi

count=${#greetings[@]}
index=$((RANDOM % count))

echo "${greetings[$index]}"
