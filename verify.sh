#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"

# Check the app and its tests without traversing unused objc class builders.
set --
for source in ./*.blood; do
    if [ "$source" != ./package.blood ]; then set -- "$@" "$source"; fi
done
blood check "$@"
blood lint "$@"
BLOOD_NO_VERDICT_CACHE=1 blood test
sh build.sh clean

bin=build/Oversikt.app/Contents/MacOS/oversikt
"$bin" --snapshot build/preview.png
"$bin" --demo --seconds 3
"$bin" --cache-only --seconds 3
git diff --check
echo "Översikt checks passed"
