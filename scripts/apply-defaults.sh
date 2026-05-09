#!/bin/bash
set -e

echo "Applying GNOME defaults..."
glib-compile-schemas /usr/share/glib-2.0/schemas

echo "Applying performance tuning..."
cp performance/sysctl.conf /etc/sysctl.d/99-arexos.conf
cp performance/zram.conf /etc/default/zram
cp performance/scheduler.conf /etc/udev/rules.d/60-arexos-scheduler.rules

echo "Applying GDM branding..."
mkdir -p /usr/share/backgrounds/arexos
cp branding/wallpaper.png /usr/share/backgrounds/arexos/
cp branding/gdm-background.css /usr/share/gnome-shell/theme/

echo "System defaults applied."
