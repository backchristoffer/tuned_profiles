#!/bin/bash

wifi_power_save() {
    for dev in /sys/class/net/*; do
        [ -d "$dev/wireless" ] && /usr/sbin/iw dev "${dev##*/}" set power_save "$1"
    done
}

case "$1" in
    start)
        nvidia-smi -pm 1
        nvidia-smi -lgc 1100,1650
        wifi_power_save off
        ;;
    stop)
        nvidia-smi -rgc
        wifi_power_save on
        ;;
esac

exit 0
