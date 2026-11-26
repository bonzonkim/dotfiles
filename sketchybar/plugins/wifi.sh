#!/bin/bash

source "$CONFIG_DIR/icons.sh"

if ipconfig getifaddr en0 >/dev/null; then
	sketchybar --set "$NAME" icon="$WIFI_CONNECTED"
else
	sketchybar --set "$NAME" icon="$WIFI_DISCONNECTED"
fi
