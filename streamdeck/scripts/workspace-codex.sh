#!/bin/sh
# Open Codex and show Spaceman workspace C, where its route rule puts it.
#
# Stream Deck: "Codex"

set -e

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

open -b com.openai.codex
spaceman ctl switch C >/dev/null
