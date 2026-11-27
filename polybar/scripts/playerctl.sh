#!/usr/bin/env bash

# playerctl helper for Polybar sakura-kiss
status=$(playerctl status 2>/dev/null)
if [[ -z "$status" ]]; then
    exit 0
fi

artist=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)

if [[ -n "$title" ]]; then
    if [[ -n "$artist" ]]; then
        echo "$artist - $title"
    else
        echo "$title"
    fi
fi
