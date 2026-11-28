#!/bin/bash
# One-time, needs sudo: lets the display-mode agent run `pmset -a disablesleep 0|1` without a password, so the
# lid-closed Mac stays awake across a TV link blink instead of entering Clamshell Sleep.
#   sudo ./install-sleepguard.sh            install the rule
#   sudo ./install-sleepguard.sh --remove   remove it and set disablesleep back to 0
set -euo pipefail
RULE=/etc/sudoers.d/display-mode-sleepguard
USER_NAME="${SUDO_USER:-$(id -un)}"
if [ "$(id -u)" -ne 0 ]; then echo "run it with sudo:  sudo $0 ${*:-}"; exit 1; fi
if [ "${1:-}" = "--remove" ]; then
  rm -f "$RULE"; /usr/bin/pmset -a disablesleep 0
  echo "removed $RULE; disablesleep is 0 again"; exit 0
fi
TMP=$(mktemp)
printf '%s ALL=(root) NOPASSWD: /usr/bin/pmset -a disablesleep 0, /usr/bin/pmset -a disablesleep 1\n' "$USER_NAME" > "$TMP"
/usr/sbin/visudo -cf "$TMP" >/dev/null
install -m 0440 -o root -g wheel "$TMP" "$RULE"; rm -f "$TMP"
echo "installed $RULE for $USER_NAME"
if su "$USER_NAME" -c "/usr/bin/sudo -n /usr/bin/pmset -a disablesleep 0" >/dev/null 2>&1; then
  echo "verified: $USER_NAME can toggle it without a password; the agent arms it the next time the TV is present"
else
  echo "WARNING: verification failed; check that /etc/sudoers has '#includedir /etc/sudoers.d'"
fi
