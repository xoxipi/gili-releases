#!/usr/bin/env bash
# Puts the setup in next/ back together in files/ and checks it against latest.yml
set -euo pipefail
VERSION=$(sed -n 's/^version: //p' next/latest.yml)
NAME=Gili-Setup-$VERSION.exe
rm -rf files && mkdir files
cat "next/$NAME".part-* > "files/$NAME"
cp "next/$NAME.blockmap" next/latest.yml files/
WANT=$(sed -n 's/^sha512: //p' next/latest.yml)
GOT=$(openssl dgst -sha512 -binary "files/$NAME" | base64 -w0)
[ -n "$WANT" ] && [ "$WANT" = "$GOT" ] || { echo "The setup does not match latest.yml"; exit 1; }
echo "$VERSION"
