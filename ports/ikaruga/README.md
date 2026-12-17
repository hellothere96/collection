# Ikaruga (hust's port)

hust's port of Treasure's 2001 NAOMI shooter: the arcade version's program turned back from its machine code
into C and built to run natively, without emulating the arcade board. On the MiSTer it runs on the ARM and
draws through the Pinedra driver. hust maintains it and releases its MiSTer package on archive.org; Pinedra
Collection carries that package as released, unchanged, in its own release, like any title's engine. Nothing
of it is built or changed here.

## Upstream

- <https://archive.org/details/ikaruga-mister>, by hust. Licence: AGPL 3.
- The release Pinedra Collection carries: `VERSION` here (0.3), its MiSTer package
  `ikaruga-mister-VERSION.tar.gz` from that item, pinned by its SHA-256 in `build.sh`.
- From 0.2.2 the package also installs `games/ikaruga/bin/ikaruga-music`, which plays the game's music without
  the game: the Music Player runs it for Ikaruga's pieces (`ports/config/music.c`, `scan_ika`).
- From 0.3 the game can boot through the NAOMI's own BIOS (the OSD's NAOMI BIOS, kept in
  `games/ikaruga/naomi.on`, not in `options.txt`).

## This folder

| File | What |
|---|---|
| `VERSION` | The version of the release that the catalogue names |
| `build.sh` | Downloads the release's MiSTer package, checked by the SHA-256 it pins |

## Building

`build.sh WORKDIR` (or `./build.sh work ikaruga` from the repository's top) downloads
`ikaruga-mister-VERSION.tar.gz` from the archive.org item and checks it against the pinned SHA-256, as
`ports/glexcess` and `ports/voodoo-lights` fetch their files; a different file stops the build. Out:
`WORKDIR/ikaruga-mister/` with `VERSION` and the package as `ikaruga-mister.tar.gz` (a name that stays the
same from one version to the next), for `/media/fat/pinedra/ikaruga/` on the MiSTer.

To carry a new release: its version in `VERSION`, its package's SHA-256 (the item's
`ikaruga-mister-VERSION.sha256`) in `build.sh`.

## How Pinedra Collection installs and starts it

As gibletto's ports (`ports/mvc2/README.md`), but from the package Pinedra carries:

- **Install.** The package comes to `pinedra/ikaruga/` as any title's engine does (`pinedra_engine.py`, from
  update_all's database or the offline package). Pinedra Collection runs the setup inside it
  (`Scripts/ikaruga_setup.sh`, `IKARUGA_FAT` for test trees); nothing is downloaded from hust. Before the
  first run it asks the player whether the setup may add its section to `MiSTer.ini`.
- **The setup** installs the port's MiSTer main program (`/media/fat/MiSTer_IKARUGA`), the game in
  `/media/fat/games/ikaruga`, a menu entry under `_Other`, and the section `[Ikaruga Pinedra]` with
  `main=MiSTer_IKARUGA` in `MiSTer.ini`, of which it keeps a dated copy. It writes only the files its
  package lists (`games/ikaruga/MANIFEST`) and never touches the game data, `env.txt` or the saves.
- **Launch.** Pinedra Collection hands the daemon the game's shortcut, which loads Pinedra's core as
  "Ikaruga Pinedra"; the port's main program starts the game. `cores.txt` names it with the script `main`.
- **Updates.** A new version comes with a Pinedra release: update_all brings the new `VERSION` and package,
  and the game's page shows Update. Pinedra Collection does not ask GitHub about it.
- **Settings.** One version (the arcade game), so no Version row: the page has Analog video. The game's own
  options (Resolution, Mipmaps, 3D textures, the buttons) are in the core's OSD. Its folder has no Move or
  Delete: the program and the saves stay in `games/ikaruga` on the SD card.

## The game data

The player's own: the arcade game's GD-ROM as MAME's `ikaruga` set has it, `gdl-0010.chd` and `ikaruga.zip`
(which holds the DIMM board's PIC, `317-5081-jpn.pic`, whose key decrypts the disc), in
`games/ikaruga/roms/ikaruga/` on the SD card, a USB drive or the network share. Pinedra Collection's Install
game files puts them there from its install folder. The game's first start unpacks the GD-ROM into
`games/ikaruga/data/` beside it (under a minute, with a bar on the OSD).

## Credits

The port and its MiSTer package are hust's work; report problems with the game itself in its repository.
