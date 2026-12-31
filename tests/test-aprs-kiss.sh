#!/bin/bash
# Author   : William McKeehan
# Date     : 31 December 2026
# Purpose  : Test APRS & Packet (aprs-kiss) installation

[[ -x /opt/aprs-kiss/aprs-kiss ]] || exit 1

# Ensure that all shared libraries can be resolved on this release
! ldd /opt/aprs-kiss/aprs-kiss 2>&1 | grep -q "not found"
exit $?
