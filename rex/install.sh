#!/bin/sh
#
# Rex Configuration
#
# Links rex/init.lua to ~/.config/rex/init.lua, and the rex-summon Lua module
# beside it when ~/Code/rex-summon is checked out.
#
# Usage:
#   ./install.sh          # Normal install
#   ./install.sh --force  # Back up existing files and replace with symlinks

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

REX_CONFIG_DIR="$HOME/.config/rex"
SUMMON_MODULE="$HOME/Code/rex-summon/lua/rex-summon"
mkdir -p "$REX_CONFIG_DIR"

ensure_symlink "$DOTFILES_ROOT/rex/init.lua" "$REX_CONFIG_DIR/init.lua" "rex/init.lua"

if [ -d "$SUMMON_MODULE" ]; then
  ensure_symlink "$SUMMON_MODULE" "$REX_CONFIG_DIR/rex-summon" "rex/rex-summon"
else
  log_info "rex-summon not checked out at ~/Code/rex-summon; skipping its module"
fi

if command -v rex >/dev/null 2>&1; then
  if rex config check >/dev/null 2>&1; then
    log_step "rex config check passed"
  else
    log_warn "rex config check failed"
    log_hint "Check: rex config check"
  fi
fi

log_success "Rex configuration complete!"
