#!/bin/sh
case $1 in
net)
    ip route show default | awk '/default/ {print $5 " Up"; exit}' | grep . || echo Offline
    ;;
ram)
    free -h | awk '/^Mem:/ {print $3 "/" $2}' | tr -d 'i'
    ;;
bat)
    cap=$(cat /sys/class/power_supply/BAT*/capacity)
    stat=$(cat /sys/class/power_supply/BAT*/status)
    if [ "$stat" = Discharging ]; then arrow='▼'; else arrow='▲'; fi
    echo "[$cap%] $arrow"
    ;;
esac