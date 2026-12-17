#!/bin/bash
# build.sh - Ikaruga, hust's port of Treasure's NAOMI game, for Pinedra's package as its author releases it.
# Nothing is built or changed here: the MiSTer package of the release in VERSION is downloaded from hust's
# archive.org item and checked by the SHA-256 pinned below (as glexcess and voodoo-lights fetch their files),
# then carried in Pinedra's package as it is, like any title's engine: update_all's database and the offline
# package bring it, and Pinedra Collection runs its own setup from it when a player installs the game
# (main_setup). Players' MiSTers download nothing from hust.
#
#     ports/ikaruga/build.sh WORKDIR
#
# Out: WORKDIR/ikaruga-mister/ with VERSION and ikaruga-mister.tar.gz, the release's package
# (ikaruga-mister-VERSION.tar.gz) under a name that does not change with the version.
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$1"
W=$(cd "$1" && pwd)
V=$(cat "$HERE/VERSION")
SHA=4a0c3e56096057b24b741d55262cb5031893151690d34b0acc429199b16f506f      # ikaruga-mister-0.3.tar.gz
PKG=ikaruga-mister-$V.tar.gz
[ -f "$W/$PKG" ] || curl -fsSL -m 300 -o "$W/$PKG" "https://archive.org/download/ikaruga-mister/$PKG"
echo "$SHA  $W/$PKG" | sha256sum -c --quiet
tar -tzf "$W/$PKG" | grep -qx './Scripts/ikaruga_setup.sh' || { echo "$PKG: no Scripts/ikaruga_setup.sh in it"; exit 1; }
O=$W/ikaruga-mister
rm -rf "$O"
mkdir -p "$O"
cp "$W/$PKG" "$O/ikaruga-mister.tar.gz"
cp "$HERE/VERSION" "$O/VERSION"
echo "$O: $PKG, $(du -sh "$O" | cut -f1)"
