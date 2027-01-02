#!/bin/sh
# Fills the checksums of a published release into the recipes, in dist/recipes/.
set -e
v=${1:?usage: packaging/hashes.sh VERSION}
base=https://github.com/glime32/circuit-spice/releases/download/v$v
work=dist/recipes
mkdir -p "$work"
cp -r packaging/. "$work/"
curl -fsSL -o "$work/src.tar.gz" "$base/circuit-spice-$v.tar.gz"
curl -fsSL -o "$work/win.zip" "$base/circuit-spice-$v-windows-x86_64.zip"
s256=$(sha256sum "$work/src.tar.gz" | cut -d' ' -f1)
s512=$(sha512sum "$work/src.tar.gz" | cut -d' ' -f1)
win=$(sha256sum "$work/win.zip" | cut -d' ' -f1)
rm "$work/src.tar.gz" "$work/win.zip" "$work/hashes.sh"
find "$work" -type f -exec sed -i "s/@SHA256@/$s256/g; s/@SHA512@/$s512/g; s/@WIN_SHA256@/$win/g" {} +
