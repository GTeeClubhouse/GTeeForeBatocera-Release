# GTee Fore Batocera

**Latest Update:** [Added support for Intel iGPUs.](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest)

## What It Is & Main Features

Play [40 GT editions](GAMES.md) from one Batocera menu, including GT LIVE, PGA TOUR, Arcade Collection, Power Putt, Silver Strike and Target Toss Pro.

- Automatic game detection and artwork
- Trackball, mouse and controller support
- Offline play for every game and optional GTeeNET for four titles

## Support Development

[Buy me Coffee](https://ko-fi.com/N4N32AC2LY) to help fund development and hardware testing.

## Original File Disclaimer

> **You must supply your own games.** Use only backups you legally own and have the right to use. No games, game data or original databases are included. GTee is independent of Incredible Technologies and the Batocera project.

<a id="game-files"></a>

## Requirements & Folder Structure

**Batocera 44** on a 64-bit x86 PC · **ext4** data partition · **4 GiB free** beyond your games

[Hardware compatibility](GAMES.md#hardware-and-known-issues) · [Exact game folder names](GAMES.md#folder-structure)

Open `/userdata/` on Batocera or `\\BATOCERA\share\` from Windows.

```text
roms/
├── ports/
│   └── GTeeForeBatocera.sh
└── goldentee/
    ├── cabinetID/                   Optional .cid file
    └── Golden Tee Live 2017 v12.04.05/
        ├── game.bin
        └── pg_backup/
```

Install first to create `goldentee/` and `cabinetID/` automatically. Copy complete, extracted game folders into `goldentee/`. After copying, select **Scan for Games** in Control Center and refresh game lists.

<a id="online-install-recommended"></a>
<a id="install-manually"></a>
<a id="install-through-ports"></a>

## Online Install

1. Save [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) in `roms/ports/`.
2. Select **Game Settings → Update Games Lists**.
3. Open **Ports → GTeeForeBatocera → Install / Update** and confirm.
4. Update game lists again. Launch a game from **GTee Fore Batocera**.

**v158 or earlier?** Replace the old script, follow steps 2–4 and restart once. Keep your games and saves.

<a id="ssh-or-local-terminal"></a>
<a id="install-through-ssh-or-the-batocera-terminal"></a>

Prefer the terminal? [SSH instructions](GUIDE.md#ssh-or-local-terminal) · [View install.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh)

<a id="offline-install"></a>

## Offline Installer

Copy all three files from the [same release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest) into `roms/ports/`. **Leave the ZIP compressed.** Follow steps 2–4 above.

- [GTeeForeBatocera.sh](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTeeForeBatocera.sh)
- [GTee-Batocera-44.zip](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Batocera-44.zip)
- [GTee-Fore-Batocera.json](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Fore-Batocera.json)

<a id="gteenet"></a>

## GTeeNET - Powered by Temporal TeeOff

**GT LIVE 2021 Titan · GT LIVE 2026 · GT PGA TOUR 2021 · GT PGA TOUR 2026**

Open **Control Center → GTeeNET → Account Settings**.

1. Register by QR code or download your existing CID from [Temporal TeeOff](https://temporalteeoff.com/).
2. Choose **Import Cabinet CID**. Scan the upload QR on a trusted local network or use `roms/goldentee/cabinetID/`.
3. Sign in with your cardless ID and PIN, then enable **Online Play**.

Three green lights mean you’re ready. Launch games as usual. The cabinet remembers one player, so sign out before sharing it.

<a id="updates-and-new-games"></a>
<a id="removing-gtee-clubhouse"></a>

## Control Center (Ports App)

Open **Ports → GTeeForeBatocera** to update GTee, scan games, manage GTeeNET or show FPS. **v159 and newer** support updates from this menu.

<img src="images/control-center.png" width="640" alt="Control Center with GTeeNET selected and three online setup indicators">

[Uninstall options and save protection](GUIDE.md#removing-gtee-clubhouse)

<a id="system-settings"></a>
<a id="launch-and-controls"></a>

## Advanced System Menu

**Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**

Adjust gameplay, graphics, controls, player initials and Shot Shaper. Back out to save. Choose **Auto** to restore a default.

<img src="images/advanced-graphics.jpg" width="640" alt="Advanced Graphics submenu with Frame Limit set to Auto">

[Controller shortcuts](GUIDE.md#launch-and-controls) · [Settings guide](GUIDE.md#system-settings)

<a id="troubleshooting"></a>

## Support

[Check common fixes](GUIDE.md#troubleshooting) or [open a GitHub issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues/new). Include the game version, Batocera image, CPU, GPU and what happened.

| Problem | Log under `/userdata/` or `\\BATOCERA\share\` |
|---|---|
| Download or update | `system/gtee-updates/UPDATE.txt` |
| Install or missing game | `system/logs/gtee/INSTALL.txt` |
| Game won’t launch | `system/logs/gtee/LATEST.log` |

Remove personal details, then drag the log into the issue. Never post your CID, cardless ID or PIN.
