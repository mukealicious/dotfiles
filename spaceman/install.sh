#!/bin/sh
#
# Spaceman Configuration
#
# Links the tracked Spaceman config into Application Support.
#
# Spaceman 0.3.3 saves Settings edits with an atomic rename, which replaces the
# symlink with a plain file. When that happens, this installer adopts the edited
# file into the repository (so git shows the change) and relinks it, unless the
# tracked copy has uncommitted edits of its own.
#
# Usage:
#   ./install.sh          # Normal install / resync
#   ./install.sh --force  # Replace a misdirected symlink

set -e

FORCE=false
for arg in "$@"; do
  case "$arg" in
    --force) FORCE=true ;;
  esac
done

DOTFILES_ROOT="$(cd "$(dirname "$0")/.." && pwd -P)"

. "$DOTFILES_ROOT/lib/symlink.sh"

if [ "$FORCE" = "true" ]; then
  log_force_enabled
fi

SRC="$DOTFILES_ROOT/spaceman/config.toml"
SPACEMAN_CONFIG_DIR="$HOME/Library/Application Support/Spaceman"
TARGET="$SPACEMAN_CONFIG_DIR/config.toml"
mkdir -p "$SPACEMAN_CONFIG_DIR"

if [ -f "$TARGET" ] && [ ! -L "$TARGET" ]; then
  if cmp -s "$TARGET" "$SRC"; then
    log_info "Spaceman/config.toml matches the repository; relinking"
    rm "$TARGET"
  elif git -C "$DOTFILES_ROOT" diff --quiet -- spaceman/config.toml; then
    if command -v spaceman >/dev/null 2>&1 && ! spaceman config-check "$TARGET" >/dev/null 2>&1; then
      log_warn "Spaceman/config.toml was edited but is invalid; leaving it in place"
      log_hint "Check: spaceman config-check \"$TARGET\""
    else
      log_info "Adopting Spaceman Settings edits into spaceman/config.toml"
      cp "$TARGET" "$SRC"
      rm "$TARGET"
    fi
  else
    log_warn "Spaceman/config.toml and spaceman/config.toml both have edits"
    log_hint "Merge by hand, then: rm \"$TARGET\" && $DOTFILES_ROOT/spaceman/install.sh"
  fi
fi

ensure_symlink "$SRC" "$TARGET" "Spaceman/config.toml"

log_success "Spaceman configuration complete!"
