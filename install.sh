#!/usr/bin/env bash
set -euo pipefail

label="com.paddymac.posture-reminder"
source_plist="$(cd "$(dirname "$0")" && pwd)/${label}.plist"
target_plist="${HOME}/Library/LaunchAgents/${label}.plist"
domain="gui/$(id -u)"

mkdir -p "${HOME}/Library/LaunchAgents"
cp "${source_plist}" "${target_plist}"

# bootout fails when the job is not loaded yet, which is fine on a first install.
launchctl bootout "${domain}/${label}" 2>/dev/null || true
launchctl bootstrap "${domain}" "${target_plist}"

echo "Installed ${label}. It runs now, every 30 minutes, and at every login."

swiftbar_plugin_dir="$(defaults read com.ameba.SwiftBar PluginDirectory 2>/dev/null || true)"
if [[ -n "${swiftbar_plugin_dir}" && -d "${swiftbar_plugin_dir}" ]]; then
    ln -sf "$(cd "$(dirname "$0")" && pwd)/posture-menubar.1m.sh" "${swiftbar_plugin_dir}/posture-menubar.1m.sh"
fi
