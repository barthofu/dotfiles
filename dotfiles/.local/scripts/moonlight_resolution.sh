#!/bin/sh

# Sets the Moonlight client resolution to the largest active monitor.

MOONLIGHT_CONF="$HOME/.config/Moonlight Game Streaming Project/Moonlight.conf"

read -r width height fps <<EOF
$(hyprctl monitors -j | jq -r '[.[] | select((.disabled // false) | not)] | max_by(.width * .height) | "\(.width) \(.height) \(.refreshRate | round)"')
EOF

if [ -z "$width" ] || [ "$width" = "null" ] || [ ! -f "$MOONLIGHT_CONF" ]; then
    exit 1
fi

bitrate=$((width * height * fps * 17 / 100000))
[ "$bitrate" -gt 150000 ] && bitrate=150000

sed -i "/^\[General\]/,/^\[/{s/^width=.*/width=$width/;s/^height=.*/height=$height/;s/^fps=.*/fps=$fps/;s/^bitrate=.*/bitrate=$bitrate/}" "$MOONLIGHT_CONF"
