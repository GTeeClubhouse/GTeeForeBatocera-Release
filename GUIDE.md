# GTee Fore Batocera Guide

[Installation](README.md#online-install) · [Game folders](GAMES.md) · [Send logs](README.md#support)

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

[Find logs and report an issue](README.md#support)

## GTeeNET account tips

An existing CID works on multiple PCs. The temporary phone upload uses local HTTP, so use a trusted private network. Choose **Refresh Account** after changing your profile. **Available Games** lists installed online titles. The game checks service availability at launch. Disable **Online Play** to play offline.

## Removing GTee Clubhouse

Choose **Uninstall GTee Clubhouse**. **Uninstall Except Databases** keeps game progress. **Uninstall All** also deletes managed local game databases and their progress. **Cancel** leaves everything in place. Both uninstall choices preserve original game folders and the Ports script. Refresh game lists and restart EmulationStation if the system is still visible.

## Installation Progress

The download screen compares the saved package with the latest signed release. Choose **Install / Update** in Control Center to finish applying it. Let the scan finish so new games receive launcher files and artwork. The completion screen reports additions and skipped folders.

GTee keeps one verified ZIP in `system/gtee-updates/`. When new games need files, the installer tries that copy first, then a matching ZIP in Ports. If necessary, it downloads a replacement when online.

## Scan Without Updating

After the first signed installation, this terminal command scans with your installed version. To add games offline, keep the saved ZIP or put the matching ZIP in Ports.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh --scan
```

## SSH or Local Terminal

On Batocera, press **F1** and open **Applications → xterm**. From another computer, connect with [SSH](https://wiki.batocera.org/access_the_batocera_via_ssh) using `ssh root@batocera`. Substitute the correct hostname or IP address if needed.

Run this command once on the Batocera PC to install the Ports script and start the installer.

```sh
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh | /bin/sh
```

After installation, select **Game Settings → Update Games Lists**.
