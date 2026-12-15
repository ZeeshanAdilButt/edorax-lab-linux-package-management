#!/usr/bin/env bash
# Runs every time the Codespace starts: start the lab machine, then the step reporter, both detached.
cd "$(dirname "$0")/../.."
setsid -f bash -c 'lab up > /tmp/edorax-lab-up.log 2>&1; exec lab watch >> /tmp/edorax-lab-watch.log 2>&1'
