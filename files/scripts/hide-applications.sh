#!/usr/bin/env bash

set -euo pipefail

# Hide applications which should not appear as gui applications to call
for app in aerc btop nvim nvtop btrfs-assistant; do
	if [ -f "/usr/share/applications/${app}.desktop" ]; then
		echo 'Hidden=true' >>"/usr/share/applications/${app}.desktop"
	fi
done

if [ -f /usr/share/applications/org.gnome.Extensions.desktop ]; then
	echo "Detected GNOME environment, also hide the basic Extensions App"
	echo 'Hidden=true' >>/usr/share/applications/org.gnome.Extensions.desktop
fi
