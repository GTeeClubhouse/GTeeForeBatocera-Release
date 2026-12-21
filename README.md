# GTee Fore Batocera

GTee Fore Batocera is a launcher for GT LIVE, GT PGA TOUR and Arcade Collection. It adds a dedicated Batocera menu with artwork and metadata for [31 supported editions](GAMES.md), including GT LIVE 2006.

> **Disclaimer**
>
> Use only backups of games you legally own and have the right to use. No games, game data or original databases are included. GTee is independent of Incredible Technologies and the Batocera project.

[Game Files](#game-files) · [Online Install (Recommended)](#online-install-recommended) · [Offline Install](#offline-install) · [Updates and New Games](#updates-and-new-games)

## Game Files

**Requirements** — Batocera 44 on a 64-bit x86 PC and an ext4 data partition. Allow 4 GiB of free space for installation and updates in addition to the game files.

The installer supports the standard and 2013+ PC images. On some 2013+ systems, games may open to a black screen even when the menu loads.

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
3. Run **Ports → GTeeForeBatocera** to download and install the [latest signed release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest). Wait for the completion message.
4. Select **Game Settings → Update Games Lists** again.

<a id="install-through-ssh-or-the-batocera-terminal"></a>

### SSH or Local Terminal

- **Local terminal** — Press **F1** and open **Applications → xterm**.
- **[SSH](https://wiki.batocera.org/access_the_batocera_via_ssh)** — Connect from another computer with `ssh root@batocera`. Replace `batocera` with the hostname or IP address if needed.

This command installs the Ports script, runs it and displays progress in the terminal.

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
3. Run **Ports → GTeeForeBatocera** and wait for the completion message.
4. Select **Game Settings → Update Games Lists** again.

Keep `GTeeForeBatocera.sh` in `roms/ports/`. After a successful install, GTee saves a verified copy of the ZIP. Retain the matching ZIP and JSON files for offline recovery.

## Updates and New Games

**Installed Build** and **Latest Build** refer to GTee. To get the progress screen and ZIP reuse on an older installation, update the Ports script separately.

| Task | Procedure |
|---|---|
| Add games | Copy the [supported folders](GAMES.md) to `roms/goldentee/`. After the transfer finishes, run **Ports → GTeeForeBatocera**, then select **Game Settings → Update Games Lists**. |
| Online update | Run **Ports → GTeeForeBatocera** to check for updates and scan game folders. |
| Offline update | Repeat the [offline installation](#offline-install) with the latest files. |
| Update the Ports script | Replace [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) in `roms/ports/` or repeat the [SSH or terminal installation](#ssh-or-local-terminal). |

### Installation Progress

**Ports → GTeeForeBatocera** shows the current game list, games being added and progress during download, unpacking and installation. The completion message counts only games added or skipped during that scan.

**Up to date** means the installed build matches the latest release. New games still need launcher files and artwork. GTee reuses the verified ZIP in `system/gtee-updates/`. If that ZIP is missing or damaged, GTee uses a matching ZIP from `roms/ports/` or downloads the current package once.

### Scan Without Updating

After the first installation, use this command to scan game folders with the installed build. It skips the update check. Adding games offline requires a valid saved ZIP or the matching ZIP in `roms/ports/`.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh --scan
```

## Launch and Controls

Select **GTee Fore Batocera** from the Batocera system menu, then select a game. GTee uses the controller mappings configured in Batocera.

With the default controls, insert a coin with **3**, **Space**, **RB** or a tap of **View**. Press **1**, **A** or **Start** to begin. Pull back and roll forward with the trackball, mouse or left stick to swing. Wait for the game to save, then press **Esc** or hold **View** and press **Start** to exit.

In build 153, press **Player 1 LB**, **button 5** on a numbered USB controller or `[` on a keyboard to open the service menu. If you changed the button assignment, use the button mapped to **Service Menu**. The separate momentary Service switch is still available on `C`.

## System Settings

**Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**

- **Golden Tee Buttons** — Assign game actions to mapped Player 1 inputs.
- **Controls** — Adjust trackball sensitivity, axis direction and analog stick response.
- **Gameplay**, **Shot Shaper** by Cor094 and **Advanced Graphics** — Configure game options, the swing chart and graphics settings.

Back out of the system menu to save your choices, then launch a game. Use this menu even if the same options appear on a game's page. Select **Auto** to restore an individual setting to its default.

| Option | Where it applies in build 153 |
|---|---|
| Difficulty | All 30 golf editions. **Auto selects 3.** GT LIVE 2006 and 2007 use three skill levels. Choose 1–2 for low, 3 for medium or 4–5 for high. |
| Clothing and equipment | All 30 golf editions, including GT LIVE 2006 and GT LIVE 2025 Nighthawk. |
| Home Edition | Golf editions from GT LIVE 2013 onward. |
| Shot Shaper | Golf editions from GT LIVE 2007 onward. |

For a first test in GT LIVE 2006, try Coral Vista or Heather Pointe and play through the second tee. Exit normally before checking your credit balance on the next launch.

## Troubleshooting

- **No progress screen** — Batocera may display its logo while the Ports script starts. If the menu returns without a message, check the timestamp and status in `system/gtee-updates/UPDATE.txt`.
- **Existing file differs** — The installer stopped to protect a file it could not identify. Check the path and installer version in `system/logs/gtee/INSTALL.txt`. Run **Ports → GTeeForeBatocera** online to check for the latest signed update. If it stops again, keep the file and include the log in your report.
- **GT LIVE 2010** — This edition exited during startup on a Beelink AMD test PC running the 2013+ image. It started on the NVIDIA test PC.
- **Skipped game** — Verify the [folder name and version](GAMES.md) and confirm the transfer is complete. Run **Ports → GTeeForeBatocera** again.
- **Missing menu** — Select **Game Settings → Update Games Lists**. Restart EmulationStation if needed.
- **Game returns to the menu** — Open `system/logs/gtee/LATEST.log` on the share. Include the Batocera image, game, controller and last visible screen in your report. Some 2013+ desktops restrict access to the display. The standard Batocera 44 PC image is the tested alternative.
- **Logs** — `system/logs/gtee/INSTALL.txt` lists skipped games. `system/gtee-updates/UPDATE.txt` records the last update.

[Report an issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues) · [Buy me Coffee](https://ko-fi.com/N4N32AC2LY)
