#!/bin/bash
LABEL=com.fmorrisey.display-mode
launchctl bootout "gui/$(id -u)/$LABEL" 2>/dev/null || true   # the agent sets disablesleep back to 0 on SIGTERM
/usr/bin/sudo -n /usr/bin/pmset -a disablesleep 0 2>/dev/null || true
rm -f "$HOME/Library/LaunchAgents/$LABEL.plist" "$HOME/.local/bin/display-mode"
echo "removed (log kept at ~/Library/Logs/display-mode.log)"
echo "the sudoers rule stays; remove it with: sudo ./install-sleepguard.sh --remove"
