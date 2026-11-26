#!/bin/bash

source "$CONFIG_DIR/icons.sh"

# volume_change passes the level in INFO; the forced first run does not
VOLUME="$INFO"
if [ "$SENDER" != "volume_change" ]; then
	VOLUME=$(osascript -e 'output volume of (get volume settings)')
fi
if [ "$(osascript -e 'output muted of (get volume settings)')" = "true" ]; then
	VOLUME=0
fi

case "$VOLUME" in
[7-9][0-9] | 100) ICON="$VOLUME_100" ;;
[4-6][0-9]) ICON="$VOLUME_66" ;;
[1-3][0-9]) ICON="$VOLUME_33" ;;
[1-9]) ICON="$VOLUME_10" ;;
*) ICON="$VOLUME_0" ;;
esac

sketchybar --set "$NAME" icon="$ICON"
