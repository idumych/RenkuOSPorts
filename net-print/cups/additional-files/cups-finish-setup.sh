#!/bin/sh

# cupsd creates its own spool, cache and run directories, but only one
# level deep, so make sure their parents exist.
varDir=`finddir B_SYSTEM_VAR_DIRECTORY`
install -d -m 755 $varDir/cache $varDir/log $varDir/run $varDir/spool
install -d -m 755 $varDir/log/cups
