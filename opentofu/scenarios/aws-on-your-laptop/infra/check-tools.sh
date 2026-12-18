#!/bin/sh
# The local profile runs tofu and gopherstack from your computer.
set -eu
missing=""
for program in tofu gopherstack; do
  command -v "$program" >/dev/null 2>&1 || missing="$missing $program"
done
if [ -n "$missing" ]; then
  echo "This profile runs on your computer and needs:$missing." >&2
  echo "Install them outside your home folder, for example in /usr/local/bin or with Homebrew:" >&2
  echo "the sandbox doesn't run programs from your home folder. Or choose the docker profile." >&2
  exit 1
fi
