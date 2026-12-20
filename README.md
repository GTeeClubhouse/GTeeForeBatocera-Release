# GTee Fore Batocera

GTee Fore Batocera is a launcher for GT LIVE, GT PGA TOUR and Arcade Collection on 64-bit PCs running Batocera 44. It adds supported games, artwork and metadata to a dedicated Batocera menu.

> **Disclaimer**
>
> Use only backups of games you legally own and have the right to use. No games, game data or original databases are included. GTee is independent of Incredible Technologies and the Batocera project.

[Game Files](#game-files) · [Online Install (Recommended)](#online-install-recommended) · [Offline Install](#offline-install) · [Updates and New Games](#updates-and-new-games)

## Game Files

Use an ext4 data partition. An additional 4 GiB of free space is recommended for installation and updates.

| Directory | Batocera | Windows network share |
|---|---|---|
| Games | `/userdata/roms/goldentee/` | `\\BATOCERA\share\roms\goldentee` |
| Installer | `/userdata/roms/ports/` | `\\BATOCERA\share\roms\ports` |

Create `goldentee` if needed. Copy each complete, extracted [game folder](GAMES.md) into this directory. Preserve the exact folder name. Each game folder must contain `game.bin` and `pg_backup/` at its top level.

Complete all file transfers and close running games before installation.

## Online Install (Recommended)

Internet access is required on the Batocera PC. Select one installation method.

<a id="install-manually"></a>

### Manual Installation

1. Right-click [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) and select **Save link as**. Save the file in `roms/ports/` with the `.sh` extension.
2. Select **Game Settings → Update Games Lists**.
3. Run **Ports → GTeeForeBatocera** to download and install the latest signed release.
4. Select **Game Settings → Update Games Lists** again.

<a id="install-through-ssh-or-the-batocera-terminal"></a>

### SSH or Local Terminal

- **Local terminal** — Press **F1** and open **Applications → xterm**.
- **[SSH](https://wiki.batocera.org/access_the_batocera_via_ssh)** — Connect from another computer with `ssh root@batocera`. Replace `batocera` with the hostname or IP address if needed.

Run this command in either session to install and execute the Ports script.

```sh
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh | /bin/sh
```

After installation, select **Game Settings → Update Games Lists**.

## Offline Install

Download all three files on a computer with internet access. The ZIP and JSON files must come from the [same release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest).

- [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh)
- [GTee-Batocera-44.zip](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Batocera-44.zip)
- [GTee-Fore-Batocera.json](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Fore-Batocera.json)

1. Copy all three files to `roms/ports/`. Preserve the filenames and leave the ZIP compressed.
2. Select **Game Settings → Update Games Lists**.
3. Run **Ports → GTeeForeBatocera**.
4. Select **Game Settings → Update Games Lists** again.

Keep all three files in `roms/ports/` for future offline scans.

## Updates and New Games

The Ports installer shows the installed and available builds, current games, new games and installation progress. The completion message reports games added and skipped.

The installer saves one verified release ZIP in `system/gtee-updates/`. New games use the launcher files and artwork from that ZIP. An existing installation without a valid saved ZIP may download the current build once to add game support.

| Task | Procedure |
|---|---|
| Add games | Copy the [supported folders](GAMES.md) to `roms/goldentee/`. Run **Ports → GTeeForeBatocera**, then update the game lists. |
| Online update | Run **Ports → GTeeForeBatocera** to check for updates and scan game folders. |
| Offline update | Repeat the [offline installation](#offline-install) with the latest files. |
| Update the Ports script | Replace `GTeeForeBatocera.sh` or repeat the [SSH or terminal installation](#ssh-or-local-terminal). |

### Scan Without Updating

This command uses the installed build. If the saved ZIP is missing or damaged, new games require internet access or the matching release ZIP in `roms/ports/`.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh --scan
```

## Launch and Controls

Select **GTee Fore Batocera** from the Batocera system menu, then select a game. GTee uses the controller mappings configured in Batocera.

## System Settings

**Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**

- **Golden Tee Buttons** — Assign game actions to mapped Player 1 inputs.
- **Controls** — Adjust trackball sensitivity, axis direction and analog stick response.
- **Gameplay**, **Shot Shaper** by Cor094 and **Advanced Graphics** — Configure game options, the swing chart and graphics settings.

Settings apply across supported games. Select **Auto** to restore an individual setting to its default.

## Troubleshooting

- **Skipped game** — Verify the [folder name and version](GAMES.md) and confirm the transfer is complete. Run **Ports → GTeeForeBatocera** again.
- **Missing menu** — Select **Game Settings → Update Games Lists**. Restart EmulationStation if needed.
- **Logs** — `system/logs/gtee/INSTALL.txt` lists skipped games. `system/gtee-updates/UPDATE.txt` records the last update.

[Report an issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues) · [Buy me Coffee](https://ko-fi.com/N4N32AC2LY)
