#!/bin/sh
# KaliopOS grafik sessiyasi
xset s off -dpms s noblank 2>/dev/null
matchbox-window-manager -use_titlebar no -use_cursor yes &
exec /opt/KaliopOS/kaliopos --os
