#!/usr/bin/env bash

## Launch or toggle Sakura-Kiss Conky widget
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

if pgrep -f "conky -c $DIR/conky.conf" > /dev/null; then
    pkill -f "conky -c $DIR/conky.conf"
else
    conky -c "$DIR/conky.conf" &>/dev/null &
fi
