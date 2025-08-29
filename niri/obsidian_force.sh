#!/bin/sh
# Launch Obsidian with Wayland flags, which may fix issues on some setups.
exec obsidian --enable-features=UseOzonePlatform --ozone-platform=wayland "$@"
