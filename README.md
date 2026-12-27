# GTee Fore Batocera

Play GT LIVE, GT PGA TOUR, Arcade Collection, Power Putt, Silver Strike and Target Toss Pro from one Batocera system menu. The installer recognizes [40 game editions](GAMES.md) and adds artwork for each matching folder.

> **Ownership and disclaimer**
>
> Use only backups of games you legally own and have the right to use. No games, game data or original databases are included. GTee is independent of Incredible Technologies and the Batocera project.

[Prepare your games](#game-files) · [Install online](#online-install-recommended) · [Install offline](#offline-install) · [Update or add games](#updates-and-new-games) · [Controls](#launch-and-controls) · [Settings](#system-settings) · [Get help](#troubleshooting)

**[Build 160](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/tag/v160)** adds Intel integrated graphics support and a live FPS counter. All 40 editions reached gameplay on Intel HD Graphics 530. PGA TOUR runs slowly on this GPU. See [Intel test results](GAMES.md#hardware-and-known-issues).

To see your frame rate, open **Control Center → Show FPS**, switch it on and launch a game. The counter is off by default and works offline.

**v159 is the minimum supported version.** If you already have Control Center, choose **Install / Update** for routine online updates. For an offline update, replace all three files together using the [offline instructions](#offline-install).

**Coming from v158 or earlier?** Replace [GTeeForeBatocera.sh](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTeeForeBatocera.sh) in `roms/ports/`, refresh game lists and open **Ports → GTeeForeBatocera → Install / Update**. Restart Batocera once. The old script may download a newer runtime but cannot add Control Center to itself. Leave games and saves in place. You do not need to uninstall.

## Game Files

You need **Batocera 44** on a 64-bit x86 PC with an **ext4** data partition. Leave at least **4 GiB free** for installation and updates in addition to the space your games need. The installer accepts both the standard and 2013+ images. See [hardware and known issues](GAMES.md#hardware-and-known-issues) if you are choosing an image.

| Folder | On Batocera | From a Windows PC |
|---|---|---|
| Games | `/userdata/roms/goldentee/` | `\\BATOCERA\share\roms\goldentee` |
| Installer | `/userdata/roms/ports/` | `\\BATOCERA\share\roms\ports` |

1. Create `goldentee` if needed. Replace `BATOCERA` with your PC’s network name if you changed it.
2. Copy each complete, extracted [game folder](GAMES.md) into `goldentee`. Keep the exact name. Open the folder and check that `game.bin` and `pg_backup/` are directly inside it.
3. Finish all transfers and close any running game. Pick **one** installation method below.

You can install GTee before copying games. The system appears after the installer finds your first matching folder. [Add games later](#updates-and-new-games)

## Online Install (Recommended)

The Batocera PC needs internet access. For a controller-only install, use Ports. If you prefer the terminal, skip to [SSH or Local Terminal](#ssh-or-local-terminal).

<a id="install-manually"></a>

<a id="manual-installation"></a>

### Install through Ports

1. Save [GTeeForeBatocera.sh](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTeeForeBatocera.sh) in `roms/ports/`. Check that the filename ends in `.sh`.
2. Select **Game Settings → Update Games Lists**.
3. Run **Ports → GTeeForeBatocera**. Wait for the signed download to finish, then choose **Install / Update** and confirm.
4. Select **Game Settings → Update Games Lists** again. Open **GTee Fore Batocera** to see your matched games.

<a id="install-through-ssh-or-the-batocera-terminal"></a>

### SSH or Local Terminal

On Batocera, press **F1** and open **Applications → xterm**. From another computer, connect with [SSH](https://wiki.batocera.org/access_the_batocera_via_ssh) using `ssh root@batocera`. Substitute the correct hostname or IP address if needed.

Run this command once on the Batocera PC to install the Ports script and start the installer.

```sh
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh | /bin/sh
```

After installation, select **Game Settings → Update Games Lists**.

## Offline Install

Download all three files from the [same release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest) on a computer with internet access.

- [GTeeForeBatocera.sh](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTeeForeBatocera.sh)
- [GTee-Batocera-44.zip](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Batocera-44.zip)
- [GTee-Fore-Batocera.json](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Fore-Batocera.json)

1. Copy all three files into `roms/ports/`. Keep the filenames and **leave the ZIP compressed**.
2. Select **Game Settings → Update Games Lists**, then **Ports → GTeeForeBatocera**.
3. Choose **Install / Update** and confirm. Wait for completion. Select **Game Settings → Update Games Lists** again and open **GTee Fore Batocera**.

Leave `GTeeForeBatocera.sh` in Ports. Keep the matching ZIP and JSON together for offline recovery.

## GTeeNET

GTeeNET is powered by [Temporal TeeOff](https://temporalteeoff.com/). You can skip setup and play offline. Online play supports **GT LIVE 2021 Titan**, **GT LIVE 2026**, **GT PGA TOUR 2021** and **GT PGA TOUR 2026**.

1. Open **Ports → GTeeForeBatocera → GTeeNET → Account Settings** after installation.
2. **New player** — Choose **Create Account & Register New Cabinet**. Scan the registration QR code and complete registration on your phone. Save your cardless ID, PIN and cabinet file. **Existing player** — Use your current account and download your existing CID from the site. You can reuse it on another PC.
3. Choose **Import Cabinet CID**. Scan the temporary upload QR code on the same trusted network, or copy your `.cid` into `roms/goldentee/cabinetID/` and import it. The phone transfer uses local HTTP. Use a private network.
4. Choose **Sign In - Existing User** and enter your cardless ID and PIN. Enable **Online Play** in GTeeNET. Check that sign-in, CID and online play all show green.
5. Open **Available Games** to check installation. Launch from the normal GTee game list. The cabinet remembers one player and handles automatic login. Anyone using it can play as that player. Sign out before sharing the cabinet.

**Online enabled** in supported themes indicates cabinet settings. Service availability is checked at launch. Disable online play in GTeeNET to play offline. **Refresh Account** reloads profile changes. Use the stats, rounds, leaderboard, records and contest pages or scan the website QR code for more details.

## Removing GTee Clubhouse

Choose **Uninstall GTee Clubhouse**. **Uninstall Except Databases** keeps game progress. **Uninstall All** also deletes managed local game databases and their progress. **Cancel** leaves everything in place. Both uninstall choices preserve original game folders and the Ports script. Refresh game lists and restart EmulationStation if the system is still visible.

## Updates and New Games

Keep your games and saves in place. Close the current game before running the installer. Once it finishes, select **Game Settings → Update Games Lists**.

| To do this | Follow these steps |
|---|---|
| Add games | Copy the [matching folders](GAMES.md), wait for the transfer to finish, then choose **Ports → GTeeForeBatocera → Scan for Games**. |
| Update online | Run **Ports → GTeeForeBatocera**. Choose **Install / Update** to apply the downloaded release. |
| Update offline | Repeat the [offline installation](#offline-install) with all three files from the new release. |
| Refresh an older Ports script | Replace [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) in `roms/ports/` or repeat the [terminal installation](#ssh-or-local-terminal). |

### Installation Progress

The download screen compares the saved package with the latest signed release. Choose **Install / Update** in Control Center to finish applying it. Let the scan finish so new games receive launcher files and artwork. The completion screen reports additions and skipped folders.

GTee keeps one verified ZIP in `system/gtee-updates/`. When new games need files, the installer tries that copy first, then a matching ZIP in Ports. If necessary, it downloads a replacement when online.

### Scan Without Updating

After the first signed installation, this terminal command scans with your installed version. To add games offline, keep the saved ZIP or put the matching ZIP in Ports.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh --scan
```

## Launch and Controls

Select **GTee Fore Batocera** and choose a game. Configure your controller in Batocera first.

| Action | Xbox-style controller | Keyboard or mouse |
|---|---|---|
| Start or confirm | Start | `1` |
| Add a credit if prompted | View or RB | `3` or Space |
| Swing, putt or throw | Analog stick | Trackball or mouse |
| Toggle Shot Shaper | Hold X for one second | Hold Left Ctrl for one second |
| Open the service menu | Player 1 LB | `[` |
| Exit after saving | Hold View and tap Start, or use Hotkey + Start | Esc |

To swing in golf, pull back, pause and roll forward. For bowling, use a trackball or analog stick. Digital throws can trigger a warning that excludes scores from statistics and leaderboards.

## System Settings

Open **Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**. Use this system menu even if the options also appear on a game’s page. Back out to save and launch the game again. Select **Auto** to restore one option’s default.

**Player Profile** · Leave **Use Initials** on **Auto** or **On** and choose all three letters under **Initial 1**, **Initial 2** and **Initial 3**. Back out to save. Supported games prefill player one’s name when it is empty or still has the game default. **Off** keeps your letters for later. Arcade Collection, original Silver Strike Bowling and Target Toss Pro Lawn Darts & Bags still use manual entry.

**Shot Shaper** · All 40 games use the chart for their sport. Set **Visibility** to **Auto** or **On** to show it while aiming. In Arcade Collection, hold **Help** for three seconds to select alternate arrows. Release and repeat to select bowling pins, then repeat again for automatic selection. A manual selection can stay visible in menus. Relaunch to reset.

Under **Gameplay**, the **Home Edition** setting controls both cabinet mode and Free Play. The table below shows how each mode works.

| Game | Auto or On | Off |
|---|---|---|
| GT LIVE 2013 and later, GT PGA TOUR | Home Edition | Arcade |
| GT LIVE 2006–2012, Arcade Collection | Free Play | Money Play |
| Silver Strike and Target Toss Pro | Free Play | Money Play |
| Power Putt LIVE 2012 and 2013 | Free Play | Money Play |

**Shot Timeout and Delay of Game** stay off during play, even with Home Edition set to Off. The launcher restores the original timer settings before saving. Other game clocks still apply.

[Game list and known issues](GAMES.md#hardware-and-known-issues)

| Menu | What to adjust |
|---|---|
| Gameplay | Difficulty defaults to **3** (middle skill on GT LIVE 2006–07). Clothing and equipment unlocks default to **On** for GT golf. In Arcade Collection, Raw Talk defaults to **Off** and Poker to **On**. |
| Shot Shaper | Set **Visibility** to **Auto** or **On** to show Cor094’s chart while aiming. **Off** starts hidden. Hold **Help** for one second to toggle it until you exit the game. Fly-by only changes the view. |
| Advanced Graphics | Adjust resolution, graphics quality, filtering and frame limits. GT PGA TOUR keeps its 1080p scene. |
| Controls | Trackball sensitivity defaults to **100%** on each axis. Adjust direction and stick response here. |
| Golden Tee Buttons | Assign Player 1 actions, including **Service Menu**. |

## Troubleshooting

| Symptom | What to check |
|---|---|
| Startup pauses at ZX Spectrum | Run **Install / Update** and restart Batocera. GTee limits indexing to one level unless you already set a custom depth. |
| No progress screen | Batocera may show its logo at first. If it returns to the menu, check the time and status in `system/gtee-updates/UPDATE.txt`. |
| A game was skipped | Check `system/logs/gtee/INSTALL.txt`, the [name and version](GAMES.md) and the folder contents. Finish copying and run Ports again. |
| Missing system or game | Confirm at least one game matched. Select **Game Settings → Update Games Lists**, then restart EmulationStation if needed. |
| Existing file differs | GTee leaves unrecognized files in place. Check the path in `INSTALL.txt` and back up the named file before making changes. Try the latest signed update. Include the log if the warning repeats. |
| Black screen or return to menu | Check `system/logs/gtee/LATEST.log` and the [image notes](GAMES.md#hardware-and-known-issues). |

When [reporting an issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues), include the game version, Batocera image, CPU, GPU, controller and last visible screen. Review logs for personal details before sharing them.

[Buy me Coffee](https://ko-fi.com/N4N32AC2LY)
