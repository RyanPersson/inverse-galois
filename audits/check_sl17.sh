#!/usr/bin/env bash
# Run from a checkout of the version of TruthMines discussed in docs/sl2-17.md.
set -eu

atlas=$(cd "$(dirname "$0")/.." && pwd)
if [ "$(git rev-parse HEAD)" != 93b584268c568710cf45c22c78812c9a8580bd69 ]; then
    echo 'Expected TruthMines at 93b584268c568710cf45c22c78812c9a8580bd69' >&2
    exit 1
fi
git diff --exit-code HEAD -- TruthMines/InverseGaloisOverQ{,.lean} lean-toolchain lakefile.toml lake-manifest.json

# Keep the atlas build separate from both default Lake packages.
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT
mkdir "$out/GaloisAtlas"
lake build TruthMines.InverseGaloisOverQ
lake env bash -eu -c '
    export LEAN_PATH="$1:$LEAN_PATH"
    cd "$2"
    for module in Basic Variants RealTwist Projective; do
        lean -o "$1/GaloisAtlas/$module.olean" "GaloisAtlas/$module.lean"
    done
    lean audits/SL17.lean
' bash "$out" "$atlas"
