#!/usr/bin/env bash
# Runs an older Ferret against this checkout on loopback: pairing, clipboard
# and a file both ways, keepalives, reconnects, and what each one writes and
# reads for discovery. Usage: scripts/mixed_versions.sh <older commit>
# MIXED_QUICK=1 skips the 80-second keepalive wait.
#
# The older commit goes into a temporary git worktree with its own
# submodules, which is removed again at the end. Each side keeps its data in
# its own folder under the printed work folder, never in ~/.sofluffy/ferret.
set -euo pipefail
# shellcheck source=scripts/sdk.sh
. "$(dirname "${BASH_SOURCE[0]}")/sdk.sh"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ref="${1:?usage: scripts/mixed_versions.sh <older commit>}"
work="$(mktemp -d "${TMPDIR:-/tmp}/ferret-mixed.XXXXXX")"
old="$work/old"

cleanup() {
  git -C "$ROOT" worktree remove --force "$old" || true
}
trap cleanup EXIT

git -C "$ROOT" worktree add --detach "$old" "$ref" >/dev/null
git -C "$old" submodule update --init --recursive --quiet

mkdir -p "$old/apps/ferret/test/mixed"
cp "$ROOT/apps/ferret/test/mixed/mixed_peer_test.dart" "$old/apps/ferret/test/mixed/"
(cd "$old" && "${FLUTTER[@]}" pub get >/dev/null)

echo "Work folder: $work"
FERRET_FLUTTER="${FLUTTER[*]}" "${DART[@]}" "$ROOT/scripts/mixed_versions.dart" "$old" "$ROOT" "$work/run"
