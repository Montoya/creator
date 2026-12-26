#!/bin/sh
# Finder may start in the user's home directory.
case "$0" in
    */*) cd "${0%/*}" || exit 1 ;;
esac
exec python3 -I -S scripts/serve.py "$@"
