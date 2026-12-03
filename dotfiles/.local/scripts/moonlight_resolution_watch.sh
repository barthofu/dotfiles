#!/bin/sh

# Applies the Moonlight resolution at login, then on every HDMI/DRM hotplug.

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"

"$SCRIPT_DIR/moonlight_resolution.sh"

udevadm monitor --udev --subsystem-match=drm | while read -r line; do
    case "$line" in
        *change*)
            sleep 2
            "$SCRIPT_DIR/moonlight_resolution.sh"
            ;;
    esac
done
