#!/bin/bash

sketchybar --add item wifi right \
	--set wifi script="$PLUGIN_DIR/wifi.sh" \
	label.drawing=off \
	padding_left=5 \
	--subscribe wifi wifi_change system_woke
