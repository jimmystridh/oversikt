#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"

case "$#:${1:-}" in
    0:) ;;
    1:clean)
        store=$(mktemp -d)
        trap 'rm -rf "$store"' EXIT
        export BLOOD_OBJ_CACHE=0
        set -- --db "$store"
        ;;
    *) echo "usage: sh build.sh [clean]" >&2; exit 2 ;;
esac

app=build/Oversikt.app
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
blood "$@" build oversikt.main -o "$app/Contents/MacOS/oversikt"
cp Info.plist "$app/Contents/"
cp NOTICE.txt "$app/Contents/Resources/"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
