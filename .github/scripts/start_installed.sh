#!/usr/bin/env bash
# Starts the installed Hoarder on a headless Sway and checks that it does its
# work: a copy reaches the clipboard and History, and a Capture is an image.
#
#   start_installed.sh VERSION
set -euo pipefail

[ "$(hoarder --version)" = "hoarder $1" ]
# shellcheck source=desktop.sh
source "$(dirname "${BASH_SOURCE[0]}")/desktop.sh"

hoarder daemon > "$dir/daemon.log" 2>&1 &
daemon=$!
eventually hoarder status

echo "from the package" | hoarder copy
pasted() { [ "$(hoarder paste --no-newline)" = "from the package" ]; }
eventually pasted
recorded() { grep -q "from the package" <<< "$(hoarder history list)"; }
eventually recorded

hoarder shot output --no-save --no-copy -o "$dir/shot.png"
[ "$(head -c 4 "$dir/shot.png" | tail -c 3)" = PNG ]

kill -0 "$daemon"
echo "hoarder $1 copies, remembers and captures"
