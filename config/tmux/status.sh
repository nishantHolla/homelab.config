#!/bin/sh
# CPU temperature (millidegrees -> °C)
temp=$(awk '{printf "%.1f°C", $1/1000}' /sys/class/thermal/thermal_zone0/temp)

# Memory used / total
mem=$(free -m | awk '/^Mem:/ {printf "%d/%dMB (%d%%)", $3, $2, $3*100/$2}')

echo "CPU ${temp} | RAM ${mem}"
