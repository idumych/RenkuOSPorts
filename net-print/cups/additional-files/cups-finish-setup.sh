#!/bin/sh

# cupsd creates its own spool, cache and run directories, but only one
# level deep, so make sure their parents exist.
varDir=`finddir B_SYSTEM_VAR_DIRECTORY`
install -d -m 755 $varDir/cache $varDir/log $varDir/run $varDir/spool
install -d -m 755 $varDir/log/cups

# The launch_daemon reads its jobs at boot only. When the package is
# installed on a running system, start cupsd once now, so that printing
# works without a reboot; from the next boot on, the launch job starts it.
if launch_roster info x-vnd.cups-cupsd 2>&1 | grep -q "Name not found" \
		&& [ -z "`ps | grep '/cupsd' | grep -v grep`" ]; then
	`finddir B_SYSTEM_BIN_DIRECTORY`/cupsd
fi
