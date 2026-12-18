#!/usr/bin/env bash
# Deploy the static site to https://sahaba-kids.elwazir.org (self-hosted Caddy).
# Plain HTML: no build step. Ships only runtime files (no README, tools, docs, dotfiles).
set -euo pipefail
cd "$(dirname "$0")/.."

SLUG="sahaba-kids"
REMOTE="admin@ssh.elwazir.org"
DEST="/mnt/ZFS/elwazir-apps/www/${SLUG}"
SSH='ssh -o ProxyCommand="cloudflared access ssh --hostname %h"'

OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT

cp ./*.html ./*.js ./*.png manifest.json "$OUT"/
cp -R audio "$OUT"/audio
find "$OUT" -name '.*' -exec rm -rf {} +

chmod -R u=rwX,go=rX "$OUT"
[ -f "$OUT/index.html" ] || { echo "index.html missing; refusing to deploy" >&2; exit 1; }

eval "$SSH" "$REMOTE" "mkdir -p '$DEST'"
rsync -az --delete -e "$SSH" "$OUT"/ "$REMOTE:$DEST/"
echo "Deployed to https://${SLUG}.elwazir.org/"
