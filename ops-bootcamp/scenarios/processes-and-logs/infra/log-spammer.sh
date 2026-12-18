#!/bin/sh
# Writes the date to a log every second, until someone stops it.
while true; do
  date >> /var/log/app/runaway.log
  sleep 1
done
