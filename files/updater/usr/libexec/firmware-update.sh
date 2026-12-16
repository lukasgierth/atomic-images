#!/usr/bin/env bash
set -euo pipefail

if gum confirm "Refresh firmware metadata and install updates?"; then
	fwupdmgr refresh --force
	fwupdmgr update
fi
