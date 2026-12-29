#!/bin/sh
# Run Invoice Ninja worktree locally, DB on ubuntu-server via SSH tunnel.
# MySQL 8.0.46 there binds 127.0.0.1 only - never expose it, always tunnel.
# Same pattern as Mac .env pointing at remote DB (ValidZone etc).
set -eu
cd ~/dev/invoice-ninja
[ -f .env.local ] || { echo "copy .env.local.example to .env.local and fill APP_KEY/DB_*"; exit 1; }
ssh -f -N -o ExitOnForwardFailure=yes -L 0.0.0.0:13306:172.25.0.2:3306 jah@ubuntu-server.nb
echo "tunnel localhost:13306 -> ubuntu-server MySQL, app http://localhost:8000"
docker compose -f docker-compose.local.yml --env-file .env.local up
