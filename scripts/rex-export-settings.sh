#!/usr/bin/env bash
# Save current Rex app settings (Settings UI) into the repo as XML plist.
set -euo pipefail
DOT="$(cd "$(dirname "$0")/.." && pwd)"
defaults export com.superlogical.rex - | plutil -convert xml1 -o "$DOT/rex/settings.plist" -
echo "wrote rex/settings.plist — review the diff before committing (window positions etc. may change often)"
