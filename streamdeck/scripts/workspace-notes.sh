#!/bin/sh
# Open the Moja Glava notes project in Zed on Spaceman workspace N.
#
# Zed has no route rule (it serves every project), so this moves the notes
# window itself: Zed focuses the project's window, then Spaceman moves the
# focused window to N and follows it.
#
# Stream Deck: "Moja Glava"

set -e

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

PROJECT="$HOME/Code/moja-glava"
WORKSPACE="N"

zed_pid() {
  lsappinfo info -only pid "$(lsappinfo find bundleid=dev.zed.Zed)" 2>/dev/null \
    | sed -n 's/.*pid = \([0-9][0-9]*\).*/\1/p' | head -1
}

frontmost_pid() {
  spaceman ctl debug 2>/dev/null | jq -r '.frontmost.pid // empty'
}

zed "$PROJECT" >/dev/null 2>&1

# Wait up to 10 seconds for Zed to take focus before moving its window. The
# first pause lets an already-frontmost Zed raise the project's window.
i=0
while [ $i -lt 20 ]; do
  sleep 0.5
  pid=$(zed_pid)
  if [ -n "$pid" ] && [ "$pid" = "$(frontmost_pid)" ]; then
    spaceman ctl move "$WORKSPACE" --follow >/dev/null
    exit 0
  fi
  i=$((i + 1))
done

spaceman ctl switch "$WORKSPACE" >/dev/null
