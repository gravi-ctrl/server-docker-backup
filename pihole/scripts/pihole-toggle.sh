#!/usr/bin/env bash
# pihole-toggle.sh pause [minutes] | resume
set -euo pipefail

read -r action mins _ <<< "${SSH_ORIGINAL_COMMAND:-$*}"

case "$action" in
  pause)
    mins=${mins:-5}
    [[ $mins =~ ^[1-9][0-9]{0,2}$ ]] || { echo "Minutes must be 1-999" >&2; exit 1; }
    docker exec pihole pihole disable "${mins}m"
    ;;
  resume) docker exec pihole pihole enable ;;
  *) echo "Usage: pause [minutes] | resume" >&2; exit 1 ;;
esac
