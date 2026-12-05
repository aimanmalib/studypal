#!/usr/bin/env bash
# Gerbang satu arahan untuk uba (merge_auto PR deps). Cermin CI repo ini.
set -euo pipefail
cd "$(dirname "$0")/.."
for d in $(ls -1d "$HOME"/.nvm/versions/node/v22* 2>/dev/null | sort -V | tail -1); do PATH="$d/bin:$PATH"; done   # cron PATH = node v18; repo mahu >=22
printf "\n▸ npm run lint\n" "npm run lint"; npm run lint
printf "\n▸ npm run typecheck\n" "npm run typecheck"; npm run typecheck
printf "\n▸ npm test\n" "npm test"; npm test
printf "\n▸ npm run build\n" "npm run build"; npm run build
printf "\n✓ gate lulus\n"
