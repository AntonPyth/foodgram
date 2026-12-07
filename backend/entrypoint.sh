#!/bin/sh
set -eu

mkdir -p /app/media /backend_static/static
find /app/media -type d -exec chown appuser:appuser {} +
chown -R appuser:appuser /backend_static/static

exec setpriv --reuid=appuser --regid=appuser --init-groups "$@"
