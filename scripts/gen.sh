#!/usr/bin/env bash
# Generates Dart from proto/ into packages/protocol and rewrites its barrel.
# Needs buf, and protoc_plugin from the same Dart the scripts use. What is
# there stays as it is unless all of it could be generated.
set -euo pipefail
# shellcheck source=scripts/sdk.sh
. "$(dirname "${BASH_SOURCE[0]}")/sdk.sh"

if [ -z "${FERRET_GEN_LOCKED:-}" ]; then
  FERRET_GEN_LOCKED=1 exec "$(dirname "${BASH_SOURCE[0]}")/with_lock.sh" gen "${BASH_SOURCE[0]}" "$@"
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUF="${BUF:-$(command -v buf || echo "$HOME/.local/bin/buf")}"

GENERATED="$ROOT/packages/protocol/lib/src/generated"

# Puro keeps a pub cache of its own, so the protoc-gen-dart on PATH may
# belong to another Dart and be too old to run.
if ! "${DART[@]}" pub global run protoc_plugin:protoc_plugin </dev/null >/dev/null; then
  echo "protoc_plugin doesn't run. Install it with: ${DART[*]} pub global activate protoc_plugin" >&2
  exit 1
fi

work="$(mktemp -d "${TMPDIR:-/tmp}/ferret-gen.XXXXXX")"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin" "$work/proto"
cat > "$work/bin/protoc-gen-dart" <<EOF
#!/usr/bin/env bash
exec ${DART[*]} pub global run protoc_plugin:protoc_plugin "\$@"
EOF
chmod +x "$work/bin/protoc-gen-dart"

cd "$ROOT/proto"
"$BUF" lint
"$BUF" format -w
PATH="$work/bin:$PATH" "$BUF" generate --output "$work/proto"

mkdir -p "$GENERATED"
find "$GENERATED" -name '*.dart' -delete
cp -R "$work/packages/protocol/lib/src/generated/." "$GENERATED/"

# One barrel per proto package: ferret/v1 -> protocol.dart, ferret/<feature>/v1 -> <feature>.dart.
find "$ROOT/packages/protocol/lib" -maxdepth 1 -name '*.dart' -delete
for dir in $(cd "$GENERATED" && find ferret -name '*.pb.dart' -exec dirname {} \; | sort -u); do
  case "$dir" in
    ferret/v1) name=protocol ;;
    ferret/*/v*) name="$(basename "$(dirname "$dir")")" ;;
    *) continue ;;
  esac

  {
    echo "/// Generated from proto/$dir by scripts/gen.sh. Do not edit."
    echo 'library;'
    echo
    (cd "$ROOT/packages/protocol/lib" && find "src/generated/$dir" -maxdepth 1 \( -name '*.pb.dart' -o -name '*.pbenum.dart' \) | sort) |
      while read -r file; do
        echo "export 'package:protocol/$file';"
      done
    if [ "$name" = protocol ]; then
      echo "export 'package:protocol/src/payload.dart';"
    fi
  } > "$ROOT/packages/protocol/lib/$name.dart"
done

echo "Generated $(find "$GENERATED" -name '*.pb.dart' | wc -l | tr -d ' ') proto files."
"${DART[@]}" format "$ROOT/packages/protocol/lib"/*.dart >/dev/null
