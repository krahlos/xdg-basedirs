#!/usr/bin/env bash

# Define XDG base directories
export XDG_BIN_HOME="$HOME/.local/bin"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
# XDG_RUNTIME_DIR must be managed by systemd/PAM (tmpfs, session-scoped).
# Only fall back if not already set (e.g. non-systemd environment or macOS).
if [ -z "${XDG_RUNTIME_DIR:-}" ]; then
  if [ -d "/run/user/$(id -u)" ]; then
    XDG_RUNTIME_DIR="/run/user/$(id -u)"
  elif [ -n "${TMPDIR:-}" ]; then
    # macOS: per-user, mode 0700, cleared at reboot
    XDG_RUNTIME_DIR="${TMPDIR%/}"
  else
    XDG_RUNTIME_DIR="$HOME/.local/run"
  fi
fi
export XDG_RUNTIME_DIR
export XDG_STATE_HOME="$HOME/.local/state"

create_xdg_basedirs() {
  # ANSI color codes
  local green='\033[0;32m' # Green
  local cyan='\033[0;36m'  # Cyan
  local red='\033[0;31m'   # Red
  local nc='\033[0m'       # No Color

  local entry var dir
  for entry in \
    "XDG_BIN_HOME=$XDG_BIN_HOME" \
    "XDG_CACHE_HOME=$XDG_CACHE_HOME" \
    "XDG_CONFIG_HOME=$XDG_CONFIG_HOME" \
    "XDG_DATA_HOME=$XDG_DATA_HOME" \
    "XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR" \
    "XDG_STATE_HOME=$XDG_STATE_HOME"; do

    var="${entry%%=*}"
    dir="${entry#*=}"

    # Only under $HOME and not already existing
    if [[ $dir == "$HOME/"* && ! -d $dir ]]; then
      if mkdir -p "$dir"; then
        printf '[%b%s%b] Created directory: %b%s%b\n' \
          "$green" "$var" "$nc" \
          "$cyan" "$dir" "$nc"
      else
        printf '[%b%s%b] Failed to create directory: %b%s%b\n' \
          "$red" "$var" "$nc" \
          "$cyan" "$dir" "$nc" >&2
      fi
    fi
  done
}
