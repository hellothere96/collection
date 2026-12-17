#!/bin/bash
# build.sh - Under Defeat, hust's port of G.Rev's NAOMI game, for Pinedra's package as its author releases it.
# Nothing is built or changed here: the MiSTer package of the release in VERSION is downloaded from hust's
# archive.org item and checked by the SHA-256 pinned below (as glexcess and voodoo-lights fetch their files),
# then carried in Pinedra's package as it is, like any title's engine: update_all's database and the offline
# package bring it, and Pinedra Collection runs its own setup from it when a player installs the game
# (main_setup). Players' MiSTers download nothing from hust.
#
#     ports/underdefeat/build.sh WORKDIR
#
# Out: WORKDIR/underdefeat-mister/ with VERSION and underdefeat-mister.tar.gz, the release's package
# (underdefeat-mister-VERSION.tar.gz) under a name that does not change with the version.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$1"
W=$(cd "$1" && pwd)
V=$(cat "$HERE/VERSION")
SHA=85b5b5316ceb105ec5752292fed00d1e48d61ce5b3c9ca79d92e3e8fb9dc4071      # underdefeat-mister-0.2.tar.gz
PKG=underdefeat-mister-$V.tar.gz
[ -f "$W/$PKG" ] || curl -fsSL -m 300 -o "$W/$PKG" "https://archive.org/download/underdefeat-mister/$PKG"
echo "$SHA  $W/$PKG" | sha256sum -c --quiet
tar -tzf "$W/$PKG" | grep -qx './Scripts/underdefeat_setup.sh' || { echo "$PKG: no Scripts/underdefeat_setup.sh in it"; exit 1; }
O=$W/underdefeat-mister
rm -rf "$O"
mkdir -p "$O"
cp "$W/$PKG" "$O/underdefeat-mister.tar.gz"
cp "$HERE/VERSION" "$O/VERSION"
echo "$O: $PKG, $(du -sh "$O" | cut -f1)"
