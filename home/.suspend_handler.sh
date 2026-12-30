#!/bin/bash
# this script is run when i press power button on my laptop or close the lid

systemd-run --user --machine=meow@ swaylock -c 000000
systemctl suspend
systemd-run --user --machine=meow@ bash -c "
sleep 5
killall -9 bongocat
rm /tmp/bongocat.pid
~/.local/bin/bongocat --config ~/.config/bongocat/bongocat.conf --watch-config
"
