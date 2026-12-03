#!/usr/bin/env bash
# Builds the ZIP uploaded to the OpenAI plugin portal.
# The repository carries no image files (the Claude directory rejects images it
# cannot check), so the logo and icon are fetched from recordale.com at build time.
set -euo pipefail

ICON_URL="https://recordale.com/app/icons/icon-512.png"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/recordale-openai-plugin.zip}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

git -C "$ROOT" archive --format=tar HEAD | tar -x -C "$WORK"
rm -rf "$WORK/scripts"

mkdir -p "$WORK/assets"
curl -fsSL "$ICON_URL" -o "$WORK/assets/logo.png"
cp "$WORK/assets/logo.png" "$WORK/assets/icon.png"

rm -f "$OUT"
(cd "$WORK" && zip -qr "$OUT" .)
echo "Built $OUT"
