#!/bin/sh
# Starts the lab: the runaway process, then a process that keeps the container running.
mkdir -p /workspace /var/log/app
log-spammer &
exec sleep infinity
