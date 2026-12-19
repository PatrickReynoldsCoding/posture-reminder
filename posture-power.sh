#!/usr/bin/env bash
# Usage: posture-power.sh on | off | status
# "off" also disables the launch agent, so it stays off after a login or restart.
set -euo pipefail

label="com.paddymac.posture-reminder"
domain="gui/$(id -u)"
script_dir="$(cd "$(dirname "$0")" && pwd)"

is_running() {
    launchctl print "${domain}/${label}" >/dev/null 2>&1
}

case "${1:-}" in
    status)
        is_running && echo on || echo off
        ;;
    on)
        launchctl enable "${domain}/${label}"
        "${script_dir}/install.sh" >/dev/null
        ;;
    off)
        launchctl bootout "${domain}/${label}" 2>/dev/null || true
        launchctl disable "${domain}/${label}"
        ;;
    *)
        echo "Usage: $0 on|off|status" >&2
        exit 1
        ;;
esac
