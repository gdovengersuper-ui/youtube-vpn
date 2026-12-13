#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [[ ! -f .env ]]; then
  echo "Missing .env. Run: cp .env.example .env and edit it."
  exit 1
fi

if grep -q 'YOUR_NETHERLANDS_VPS_IP' .env || grep -q 'REPLACE_WITH_DOCUMENTED_PASSWORD_HASH' .env; then
  echo "Edit .env first: set WG_HOST and a wg-easy v15 password hash."
  exit 1
fi

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed. Install Docker Engine and Compose plugin first."
  exit 1
fi

docker compose version >/dev/null
mkdir -p wireguard
chmod 700 wireguard
docker compose pull
docker compose up -d
echo
echo "Started. Admin UI is bound to localhost:51821 only."
echo "Use an SSH tunnel: ssh -L 51821:127.0.0.1:51821 USER@YOUR_VPS_IP"
echo "Then open http://127.0.0.1:51821"
