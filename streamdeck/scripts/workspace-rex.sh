#!/bin/sh
# Bring Rex forward on Spaceman workspace R, where its route rule puts it.
#
# Stream Deck: "Rex"

set -e

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

open -b com.superlogical.rex
spaceman ctl switch R >/dev/null
