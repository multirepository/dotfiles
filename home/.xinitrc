#!/bin/sh

export QT_QPA_PLATFORMTHEME=qt5ct
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY QT_QPA_PLATFORMTHEME

xrandr --output HDMI-A-0 --set "Broadcast RGB" Full
setxkbmap us,ru -option grp:alt_shift_toggle

/usr/libexec/xfce-polkit &
dunst &
slstatus &

exec dwm
