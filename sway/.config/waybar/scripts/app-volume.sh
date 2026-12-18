#!/usr/bin/env bash
APP=$1
CMD=$2
SINK_INPUT_ID=$(pactl list sink-inputs | awk -v app="$APP" '/^Sink Input #/{id=$3} index($0, "application.process.binary = \"" app "\"") {print id; exit}' | tr -d '#')

if [ "$CMD" == "up" ]; then
  pactl set-sink-input-volume $SINK_INPUT_ID +5%
elif [ "$CMD" == "down" ]; then
  pactl set-sink-input-volume $SINK_INPUT_ID -5%
elif [ "$CMD" == "toggle" ]; then
  pactl set-sink-input-mute $SINK_INPUT_ID toggle
else
  muted=$(pactl list sink-inputs | awk -v id="$SINK_INPUT_ID" ' $0 ~ "^Sink Input #" id "$" {found=1} found && /Mute:/ {print $2; exit}')
  M=""
  if [ "$muted" == "yes" ]; then
    M="M"
  fi;
  V=$(pactl list sink-inputs | awk -v id="$SINK_INPUT_ID" ' $0 ~ "^Sink Input #" id "$" {found=1} found && /Volume:/ {print $5; exit}')
  echo "$M$V"
fi
