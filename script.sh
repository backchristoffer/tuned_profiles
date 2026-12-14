#!/bin/bash

case "$1" in
    start)
        # Force NVIDIA Max Performance
        /usr/bin/nvidia-settings -a "[gpu:0]/GPUPowerMizerMode=1" > /dev/null 2>&1

        # Force NVIDIA GPU Persistence Mode and Power Limit
        nvidia-smi -pm 1
        nvidia-smi -pl 140

        # OPTIONAL THERMAL FIX: Lock core clocks (Min 1100MHz, Max 1650MHz)
        # Prevents thermal spikes and eliminates sudden thermal throttling frame-drops.
        nvidia-smi -lgc 1100,1650

        # Force WiFi Power Management OFF
        echo 2 > /sys/class/net/wlan0/device/power_management[cite: 1]
        /usr/sbin/iw dev wlan0 set power_save off[cite: 1]

        # Force Intel WiFi Driver Power Scheme
        echo 0 > /sys/module/iwlwifi/parameters/power_save[cite: 1]
        echo 1 > /sys/module/iwlmvm/parameters/power_scheme[cite: 1]
        ;;

    stop)
        # Reset locked GPU clocks back to default dynamic scaling when profile turns off
        nvidia-smi -rgc
        ;;
esac

exit 0
