# Under Defeat (hust's port)

hust's port of G.Rev's 2005 NAOMI shooter: the arcade version's program turned back from its machine code into C
and built to run natively, without emulating the arcade board. On the MiSTer it runs on the ARM and draws through
the Pinedra driver. hust maintains it and releases its MiSTer package on archive.org; Pinedra Collection carries
that package as released, unchanged, in its own release, like any title's engine, the same way as hust's Ikaruga
(`ports/ikaruga`). Nothing of it is built or changed here.

## Upstream

- <https://archive.org/details/underdefeat-mister>, by hust. Licence: AGPL 3.
- The release Pinedra Collection carries: `VERSION` here (0.2), its MiSTer package
  `underdefeat-mister-VERSION.tar.gz` from that item, pinned by its SHA-256 in `build.sh`.
- The package also installs `games/underdefeat/bin/underdefeat-music`, which plays the game's music (the disc's
  ADX tracks, with their loops, as the game plays them) without the game: the Music Player runs it for Under
  Defeat's tracks as it runs Ikaruga's `ikaruga-music` (`ports/config/music.c`, `scan_ika`).

## This folder

| File | What |
|---|---|
| `VERSION` | The version of the release that the catalogue names |
| `build.sh` | Downloads the release's MiSTer package, checked by the SHA-256 it pins |

## Building

`build.sh WORKDIR` (or `./build.sh work underdefeat` from the repository's top) downloads
`underdefeat-mister-VERSION.tar.gz` from the archive.org item and checks it against the pinned SHA-256; a
different file stops the build. Out: `WORKDIR/underdefeat-mister/` with `VERSION` and the package as
`underdefeat-mister.tar.gz`, for `/media/fat/pinedra/underdefeat/` on the MiSTer.

To carry a new release: its version in `VERSION`, its package's SHA-256 (the item's
`underdefeat-mister-VERSION.sha256`) in `build.sh`.

## How Pinedra Collection installs and starts it

As Ikaruga (`ports/ikaruga/README.md`):

- **Install.** The package comes to `pinedra/underdefeat/` as any title's engine does. Pinedra Collection runs
  the setup inside it (`Scripts/underdefeat_setup.sh`, `UNDERDEFEAT_FAT` for test trees); nothing is downloaded
  from hust. Before the first run it asks the player whether the setup may add its section to `MiSTer.ini`.
- **The setup** installs the port's MiSTer main program (`/media/fat/MiSTer_UNDERDEFEAT`), the game in
  `/media/fat/games/underdefeat`, a menu entry under `_Other`, and the section `[Under Defeat Pinedra]` with
  `main=MiSTer_UNDERDEFEAT` in `MiSTer.ini`, of which it keeps a dated copy. It writes only the files its
  package lists (`games/underdefeat/MANIFEST`) and never touches the game data, `env.txt` or the saves.
- **Launch.** Pinedra Collection hands the daemon the game's shortcut, which loads Pinedra's core as
  "Under Defeat Pinedra"; the port's main program starts the game. `cores.txt` names it with the script `main`.
- **Updates.** A new version comes with a Pinedra release: update_all brings the new `VERSION` and package, and
  the game's page shows Update.
- **Settings.** One version (the arcade game), so no Version row. The page has Ikaruga's rows but the chain box:
  Resolution, Analog video, 3D textures, Mipmaps, Rotate, Flip and HDMI integer scale, kept in
  `games/underdefeat/options.txt`, which the port's MiSTer main reads and writes as Ikaruga's does. The OSD's
  NAOMI BIOS is the port's own (`games/underdefeat/naomi.on`).
- **Picture.** The title screen libretro-thumbnails has for the arcade game (its own title is in a `.PVK`, which
  Pinedra Collection's pictures do not read).

## The game data

The player's own: the arcade game's GD-ROM as MAME's `undefeat` set has it, `gdl-0035.chd` and `undefeat.zip`
(which holds the DIMM board's PIC, `317-5117-jpn.pic`, whose key decrypts the disc, and the NAOMI's BIOS and
default settings EEPROM for the boot through the BIOS), in `games/underdefeat/roms/undefeat/` on the SD card, a
USB drive or the network share. Pinedra Collection's Install game files puts them there from its install folder.
The game's first start unpacks the GD-ROM into `games/underdefeat/data/` beside it (about 160 MB, a minute or
two, with a bar on the OSD).

## Credits

The port and its MiSTer package are hust's work; report problems with the game itself to hust.
