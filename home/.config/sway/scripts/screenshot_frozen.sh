#!/usr/bin/env bash

output=$(swaymsg -t get_outputs | jq -r '.[] | select(.focused) | .name')
FILE=~/Pictures/Screenshots/shot_$(date +%Y_%m_%d_%H_%M_%S).png
grim -o "$output" $FILE
wl-copy < $FILE
