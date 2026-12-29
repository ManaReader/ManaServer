#!/usr/bin/env bash
# Only publish the generated Compose file. Never include a .env or host mounts.
set -euo pipefail
[[ "$1" =~ ^compose(-[0-9]+\.[0-9]+\.[0-9]+)?$ ]]
cd "$RUNNER_TEMP/quick"
export DOCKER_CONFIG="$(mktemp -d /dev/shm/manaserver.XXXXXXXX)"
trap 'docker logout ghcr.io >/dev/null' EXIT
printf '%s' "$REGISTRY_TOKEN" | docker login ghcr.io -u "$GITHUB_ACTOR" --password-stdin
unset REGISTRY_TOKEN
docker compose -f compose.yaml publish -y "ghcr.io/manareader/manaserver:$1"
