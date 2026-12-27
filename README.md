# GTee Fore Batocera

**Latest Update:** [Added support for Intel iGPUs.](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest)

[Install](#online-install) · [GTeeNET](#gteenet) · [Control Center](#updates-and-new-games) · [Buttons](#launch-and-controls) · [All 45 settings](#system-settings) · [Support](#support)

## What It Is & Main Features

GTee adds one Batocera menu for 40 editions of GT LIVE, GT PGA TOUR, Arcade Collection, Power Putt, Silver Strike and Target Toss Pro.

| Feature | What you get |
|---|---|
| Game library | Automatic detection, artwork and local saves |
| Play | All 40 games offline, four with optional GTeeNET |
| Controls | Trackball, mouse, keyboard, gamepad and USB arcade controls |
| Customization | Player initials, Shot Shaper, graphics, button mapping and live FPS |

## Support Development

[Buy me Coffee](https://ko-fi.com/N4N32AC2LY) to help fund development and hardware testing.

## Original File Disclaimer

> **You must supply your own games.** Use only backups you legally own and have the right to use. No games, game data or original databases are included. GTee is independent of Incredible Technologies and the Batocera project.

<a id="game-files"></a>

## Requirements & Folder Structure

**Batocera 44** on a 64-bit x86 PC · **ext4** data partition · **4 GiB free** beyond your games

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

Install first to create both folders automatically. Copy each **complete, extracted folder** into `goldentee/`. Keep all files, including `game.bin` and `pg_backup/` at the top level. After copying, run **Scan for Games** and refresh game lists.

<details>
<summary><strong>All 40 exact folder names and online availability</strong></summary>

Keep punctuation, spelling and repack suffixes exactly as shown. For years with two LIVE versions, the unmarked edition is Nighthawk. Both can coexist. Silver Strike X uses Bowling v3.05.05.

| Series | Folder in `roms/goldentee/` | GTeeNET |
| --- | --- | --- |
| GT LIVE | `Golden Tee Live 2006 v1.00.48` | — |
| GT LIVE | `Golden Tee Live 2007 v2.00.20` | — |
| GT LIVE | `Golden Tee Live 2008 v3.00.12` | — |
| GT LIVE | `Golden Tee Live 2009 v4.00.07` | — |
| GT LIVE | `Golden Tee Live 2010 v5.00.10` | — |
| GT LIVE | `Golden Tee Live 2011 v6.00.09` | — |
| GT LIVE | `Golden Tee Live 2012 v7.00.10` | — |
| GT LIVE | `Golden Tee Live 2013 v.8.05.09` | — |
| GT LIVE | `Golden Tee Live 2014 v9.04.09` | — |
| GT LIVE | `Golden Tee Live 2015 v.10.04.06` | — |
| GT LIVE | `Golden Tee Live 2016 v11.04.10` | — |
| GT LIVE | `Golden Tee Live 2017 v12.04.05` | — |
| GT LIVE | `Golden Tee Live 2018 v13.04.24` | — |
| GT LIVE | `Golden Tee Live 2019 v14.04.13` | — |
| GT LIVE | `Golden Tee Live 2020 v15.04.08` | — |
| GT LIVE | `Golden Tee Live 2021 Titan v16.05.15` | Yes |
| GT LIVE | `Golden Tee Live 2021 v16.04.15` | — |
| GT LIVE | `Golden Tee Live 2022 Titan v17.05.19` | — |
| GT LIVE | `Golden Tee Live 2022 v17.04.19` | — |
| GT LIVE | `Golden Tee Live 2023-2024 Titan v18.05.15` | — |
| GT LIVE | `Golden Tee Live 2023-2024 v18.04.15` | — |
| GT LIVE | `Golden Tee Live 2025 Titan v19.05.09` | — |
| GT LIVE | `Golden Tee Live 2025 v19.04.09` | — |
| GT LIVE | `Golden Tee Live 2026 v20.05.06` | Yes |
| GT PGA TOUR | `Golden Tee PGA TOUR 2021 v50.05.00` | Yes |
| GT PGA TOUR | `Golden Tee PGA TOUR 2022 v51.05.19` | — |
| GT PGA TOUR | `Golden Tee PGA TOUR 2023-2024 v52.05.15 (REPACK)` | — |
| GT PGA TOUR | `Golden Tee PGA TOUR 2025 v53.05.09` | — |
| GT PGA TOUR | `Golden Tee PGA TOUR 2026 v54.05.06` | Yes |
| GT PGA TOUR | `Golden Tee PGA TOUR 2027 v55.05.01` | — |
| Arcade Collection | `Arcade Colletion v1.05.03` | — |
| Power Putt | `Power Putt Live 2012 v1.01.08` | — |
| Power Putt | `Power Putt Live 2013 v2.01.10` | — |
| Silver Strike | `Silver Strike Bowling v1.01.10` | — |
| Silver Strike | `Silver Strike 2007 Bowler's Club v1.00.22` | — |
| Silver Strike | `Silver Strike 2009 Bowler's Club v2.00.13` | — |
| Silver Strike | `Silver Strike Bowling v3.05.05` | — |
| Silver Strike | `Silver Strike Bowling Live v3.02.07 (repack)` | — |
| Target Toss Pro | `Target Toss Pro Bags v1.00.10` | — |
| Target Toss Pro | `Target Toss Pro Lawn Darts & Bags v2.00.05` | — |

</details>

<details>
<summary><strong>Hardware tests and known issues</strong></summary>

| Tested PC | Batocera 44 image | Gameplay tests |
|---|---|---|
| Intel Core i7-6700K with Intel HD Graphics 530 | Standard x86-64 | All 40 editions started using the v160 launcher. All 24 LIVE editions, including Titan, and both Power Putt games averaged about 30 FPS in short gameplay tests. |
| Intel Core i7-6700K with NVIDIA GeForce RTX 2070 SUPER | Standard x86-64 | All 40 games started. Both Power Putt editions scored without adding credit. |
| AMD Ryzen 7 5800H with integrated Radeon graphics | 2013+ | All 40 games started. Both Power Putt editions accepted a shot after more than a minute of waiting. |

**Intel HD Graphics 530** ran PGA TOUR at roughly 12–27 FPS depending on the edition. The v160 launcher corrected the missing golfer clothing in the PGA TOUR 2027 test and the train rendering in Power Putt LIVE 2013. We tested short gameplay sequences at 1080p with simulated controls. Other Intel GPUs may behave differently.

The NVIDIA and Radeon checks used the v156 game files before packaging, with simulated controls and temporary saves. We checked Auto, On and Off for all 40 games on both PCs. Full rounds, other CPU and GPU combinations and long-term score retention still need testing. Some PCs using the Batocera 2013+ image can show a black screen at launch. The standard PC image is another tested option. [Troubleshooting](#troubleshooting)

- **GT LIVE 2018 and 2019** — The test PC with Radeon graphics showed a Cooling System icon before player selection. The cause is still under investigation. If you see it, include your PC model and Batocera image in your report.

</details>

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

<details>
<summary><strong>Optional SSH or local terminal installation</strong></summary>

On Batocera, press **F1** and open **Applications → xterm**. From another computer, connect with [SSH](https://wiki.batocera.org/access_the_batocera_via_ssh) using `ssh root@batocera`. Substitute the correct hostname or IP address if needed.

Run this command once on the Batocera PC to install the Ports script and start the installer.

```sh
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh | /bin/sh
```

After installation, select **Game Settings → Update Games Lists**.

[Review install.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh)

**Scan without updating**

After the first signed installation, this terminal command scans with your installed version. To add games offline, keep the saved ZIP or put the matching ZIP in Ports.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh --scan
```

</details>

<a id="offline-install"></a>

## Offline Installer

Copy all three files from the [same release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest) into `roms/ports/`. **Leave the ZIP compressed.** Follow steps 2–4 above.

- [GTeeForeBatocera.sh](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTeeForeBatocera.sh)
- [GTee-Batocera-44.zip](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Batocera-44.zip)
- [GTee-Fore-Batocera.json](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Fore-Batocera.json)

<a id="gteenet"></a>

## GTeeNET - Powered by Temporal TeeOff

**GT LIVE 2021 Titan · GT LIVE 2026 · GT PGA TOUR 2021 · GT PGA TOUR 2026**

Open **Ports → GTeeForeBatocera → GTeeNET → Account Settings**. When signed out, only **Account Settings** and **Exit** appear.

| Step | What to do |
|---|---|
| 1. Get your CID | **Create Account & Register New Cabinet** shows a QR code for your GTeeID. Register on your phone. Already registered? Download your CID from [Temporal TeeOff](https://temporalteeoff.com/). You can reuse it on another PC. |
| 2. Import Cabinet CID | Scan the upload QR on a trusted local network, place one `.cid` in `roms/goldentee/cabinetID/`, or choose the USB path. The phone transfer uses local HTTP. |
| 3. Sign In - Existing User | Enter your 10-digit cardless ID and 4-digit PIN. The cabinet remembers one player. |
| 4. Enable Online Play | Return to GTeeNET. Check for three green lights beside sign-in, CID and online play. Launch from the normal game list. |

Scan the website QR to open Temporal TeeOff on your phone. **Activated** means setup is complete. The game checks the service at launch. Anyone using the cabinet can play as the saved player.

| GTeeNET menu | What it does |
|---|---|
| Enable / Disable Online Play | Switch supported games between online and offline play without signing out. |
| Available Games | Check which of the four online editions are installed. |
| My Stats | View scoring, driving, putting, points and course statistics. |
| My Rounds | Review Locker history, hole counts and scores. |
| Leaderboard | Compare average scores relative to par. Lower is better. |
| My Records | Browse worldwide course records, drives and putts. |
| Contests | Check events and standings. |
| Account Settings → Refresh Account | Reload your profile after changes on the website. |
| Account Settings → Sign Out | Forget the saved player before sharing the cabinet or registering a new account. |
| Exit | Return to Control Center. |

<a id="updates-and-new-games"></a>
<a id="removing-gtee-clubhouse"></a>

## Control Center (Ports App)

Open **Ports → GTeeForeBatocera**. Before installation, only **Install / Update** and **Exit** appear.

<img src="images/control-center.png" width="640" alt="Control Center with GTeeNET selected and three online setup indicators">

| Menu item | What it does |
|---|---|
| GTeeNET | Manage online play, accounts and results. |
| Install / Update | Install GTee or update from v159 onward. For offline updates, replace all three files together. |
| Scan for Games | Detect new folders and add artwork. Refresh game lists afterward. |
| Game Library | Browse detected games. Launch them from Batocera. |
| Show FPS | Toggle the frame counter for the next launch. Off by default. Works offline. |
| Uninstall GTee Clubhouse | Review removal, then choose an option below. |
| Exit | Return to Ports. |

| Uninstall choice | Original game folders | Ports script | Local databases and progress |
|---|---|---|---|
| Uninstall Except Databases | Keep | Keep | Keep |
| Uninstall All | Keep | Keep | **Delete** |
| Cancel | Keep | Keep | Keep everything installed |

After removal, refresh game lists. Restart EmulationStation if GTee still appears.

| Ports controls | Controller | Keyboard / mouse |
|---|---|---|
| Move or scroll | D-pad or stick | Arrows or mouse wheel |
| Page through online results | Left / right | Left / right arrows |
| Select or confirm | A | Enter or click |
| Back or cancel | B or View | Esc |
| Finish a field | Start or Done | Enter |
| Delete a character | Erase | Backspace |
| Reveal or mask ID / PIN | Show / Hide | F2 |
| USB path on CID upload screen | X | U |

## Launch and Controls

Configure your controller in Batocera. Open **GTee Fore Batocera** and choose a game. **P2** means a second controller assigned to Player 2. USB numbers start at 1 and apply to numbered encoders with an incomplete Batocera mapping. A dash means no dedicated default.

| Action | Xbox / XInput | Keyboard or mouse | Numbered USB |
| --- | --- | --- | --- |
| Start / confirm | Start or A | 1 | 8 |
| Coin | View (Back) or RB | 3 or Space | 7 or 6 |
| Dollar / bill | P2 Start | 2 | — |
| Turn left | D-pad left | Left arrow | D-pad left |
| Turn right | D-pad right | Right arrow | D-pad right |
| Fly-by | D-pad up | Up arrow | D-pad up |
| Spin | D-pad down | Down arrow | D-pad down |
| Options | Y | Left Alt | 4 |
| Help | X | Left Ctrl | 3 |
| Toggle Shot Shaper | Hold X for 1 second | Hold Left Ctrl for 1 second | Hold 3 for 1 second |
| Service Menu / Test | P1 LB | `[` | 5 |
| Momentary Service | — | C | — |
| Club left | P2 D-pad left | D | P2 D-pad left |
| Club right | P2 D-pad right | G | P2 D-pad right |
| Swing, putt or throw | Left stick | Trackball or mouse | Mapped stick |
| Fine control | Hold LT | — | Mapped left trigger |
| Exit | Hold View or Hotkey, tap Start | Esc | Hold 7, tap 8 |

- **Swing** by pulling back, pausing and rolling forward. Use a shorter backswing for a softer shot. Hold Fine Control for 20% stick speed.
- **Change clubs** with individual taps. Each tap sends one horizontal trackball movement.
- **Exit** with physical Start. A confirms without exiting. Releasing View alone adds a coin. Free Play may ignore credits.
- **Digital controls** can use Fine Control + left or right to turn when no turn button is assigned and the stick controls movement.
- **Two-button arcade sticks** use the south and east buttons to turn left and right and the stick to swing. For bowling, use analog motion or a trackball. A digital throw can exclude a score from stats and leaderboards.

### Controls by game

| Game | D-pad left / right | Up | Down | Start / A | X / Y |
|---|---|---|---|---|---|
| GT LIVE & PGA TOUR | Turn | Fly-by | Spin | Start | Help / Options |
| Arcade Collection | Move | Overhead | Change Ball | Start | Help / Options |
| Power Putt LIVE | Move | Overview | Spin | Start / Options | Help / — |
| Silver Strike 2007, 2009, LIVE & X | Move | Overhead | Change Ball | Start | — / — |
| Silver Strike Bowling 1.01.10 | Move | Button 4 | Button 2 | Start | — / — |
| Target Toss Pro | Lower / raise angle | Overhead | Shot Type | Start | — / — |

The original Silver Strike Bowling labels for buttons 2 and 4 remain unconfirmed. Arcade Collection controls vary across Classic Bowling, Spare Challenge, Flash Bowling, Power Putt, Lawn Darts and Bags. MAME games use their own mappings.

<a id="system-settings"></a>

## Advanced System Menu

**Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**

Open **GTee Clubhouse - System Settings**. Expand a row below for choices and defaults. Back out to save and relaunch. Choose **Auto** to restore a setting’s default.

<img src="images/advanced-graphics.jpg" width="640" alt="Advanced Graphics submenu with Frame Limit set to Auto">

<details>
<summary><strong>Player Profile · 4 settings</strong></summary>

| Setting | Choices | Auto | What it does |
| --- | --- | --- | --- |
| Use Initials | Off, On | On | Fill empty or default Player 1 names. Off keeps your letters. |
| Initial 1 | A–Z | Game default | Letter 1 of three. |
| Initial 2 | A–Z | Game default | Letter 2 of three. |
| Initial 3 | A–Z | Game default | Letter 3 of three. |

Choose all three letters. 37 editions support initials. Enter them manually in Arcade Collection, Silver Strike Bowling 1.01.10 and Target Toss Pro Lawn Darts & Bags.

</details>
<details>
<summary><strong>Gameplay · 6 settings</strong></summary>

| Setting | Choices | Auto | What it does |
| --- | --- | --- | --- |
| Difficulty | 1–5 | 3 | 1 is easiest. LIVE 2006–07 group 1–2 as low, 3 as middle and 4–5 as high. |
| Home Edition | Off, On | On | Select the cabinet mode below. |
| Unlock All Clothing | Off, On | On | Unlock offline golf clothing. |
| Unlock All Equipment | Off, On | On | Unlock offline clubs and balls. |
| Raw Talk | Off, On | Off | Allow adult commentary in Arcade Collection. |
| Poker | Off, On | On | Enable Arcade Collection poker. |

| Game | Auto or On | Off |
|---|---|---|
| GT LIVE 2013 and later, GT PGA TOUR | Home Edition | Arcade |
| GT LIVE 2006–2012, Arcade Collection | Free Play | Money Play |
| Silver Strike and Target Toss Pro | Free Play | Money Play |
| Power Putt LIVE 2012 and 2013 | Free Play | Money Play |

**Shot Timeout and Delay of Game** stay off during play, even with Home Edition set to Off. The launcher restores the original timer settings before saving. Other game clocks still apply.

</details>
<details>
<summary><strong>Shot Shaper · 3 settings</strong></summary>

| Setting | Choices | Auto | What it does |
| --- | --- | --- | --- |
| Visibility | Off, On | On | Show Cor094’s chart while aiming. Hold Help for one second to toggle until exit. |
| Chart Position | Top center, top left, top right, bottom center | Top center | Move the chart. |
| Chart Size | Small, medium, large | Medium | Resize the chart. |

All 40 editions have a chart. In Arcade Collection, hold Help for three seconds, release and repeat to cycle through alternate arrows, bowling pins and automatic selection. A manual choice can remain visible in menus. Relaunch to reset. Fly-by only changes the camera.

</details>
<details>
<summary><strong>Advanced Graphics · 10 settings</strong></summary>

| Setting | Choices | Auto | What it does |
| --- | --- | --- | --- |
| Render Resolution | 1280 × 720, 1920 × 1080 | Game profile | Change internal resolution only. PGA TOUR keeps a 1080p scene. |
| Graphics Preset | Performance, Balanced, Quality | Game profile | Apply the preset below where supported. |
| Anti-Aliasing (MSAA) | Off, 2×, 4×, 8× | Preset or game | Smooth object edges. |
| Texture Filtering | Off, Medium, High | Preset or game | Request 1×, 4× or 8× filtering. Actual levels vary by driver. |
| Shadow Resolution | 1024, 2048, 4096 | Preset or game | Sharper shadows from LIVE 2014. LIVE 2014–17 cap at 2048. |
| Grass | Off, On | Preset or game | Show grass blades from LIVE 2014. |
| High-Resolution Models | Off, On | Preset or game | Add golfer and object detail from LIVE 2017. |
| Ambient Animations | Off, On | Preset or game | Animate scenery from LIVE 2018. |
| Tree Transparency | Off, On | Preset or game | Fade obstructing trees from LIVE 2018. |
| Frame Limit | 30 FPS, 60 FPS | Game timing | Cap the frame rate. A cap cannot raise a low frame rate. |

Individual choices override the preset. On supported HD profiles, Auto uses a 1080p render at 4K output. Early LIVE games can render the course and HUD at different resolutions.

| Preset | MSAA | Filtering | Shadows | Grass | Models | Animation | Tree fade |
|---|---|---|---|---|---|---|---|
| Performance | Off | Off | 1024 | Off | Off | Off | Off |
| Balanced | 2× | Medium | 2048 | On | Off | Off | On |
| Quality | 4× | High | Up to 4096 | On | On | On | On |

</details>
<details>
<summary><strong>Controls · 10 settings</strong></summary>

| Setting | Choices | Auto | What it does |
| --- | --- | --- | --- |
| Trackball Sensitivity X | 0–200% in 5% steps | 100% | Horizontal speed. Zero disables this axis. |
| Trackball Sensitivity Y | 0–200% in 5% steps | 100% | Forward and backward speed. Zero disables this axis. |
| Trackball Invert X | Off, On | Off | Reverse left and right. |
| Trackball Invert Y | Off, On | Off | Reverse forward and backward. |
| Stick Mode | Analog, Digital | Detect controller | Select the swing input type. |
| Stick Dead Zone | 10%, 15%, 20%, 25% | 15% | Ignore small movements near center. |
| Stick Speed | 50%, 75%, 100% | 100% | Set forward swing speed. |
| Backswing Range | 50%, 75%, 100%, 125% | 100% | Set club travel at full pull. |
| Digital Acceleration Time | 150, 300, 600 ms | 300 ms | Set time to full digital speed. |
| Fine Control | LT, RT, left stick click, right stick click, Off | LT if free | Hold to slow stick movement to 20%. |

</details>
<details>
<summary><strong>Golden Tee Buttons · 12 assignments</strong></summary>

Assign each Player 1 action to a distinct face button (A, B, X, Y), shoulder (LB, RB), stick click (L3, R3) or D-pad direction. Unavailable inputs fall back to defaults. Physical Start, View, exit and P2 shortcuts remain available.

| Setting | Auto on Xbox | Other default input |
| --- | --- | --- |
| Start | A (south) | Start |
| Coin | RB | View |
| Dollar | No P1 binding | P2 Start |
| Left / Turn Left | D-pad left | Left arrow |
| Right / Turn Right | D-pad right | Right arrow |
| Fly-by / Overhead | D-pad up | Up arrow |
| Spin / Change Ball | D-pad down | Down arrow |
| Options | Y (north) | Left Alt |
| Help | X (west) | Left Ctrl |
| Service Menu | LB | `[` |
| Club Left | No P1 binding | P2 D-pad left |
| Club Right | No P1 binding | P2 D-pad right |

</details>

<a id="troubleshooting"></a>

## Support

[Open a GitHub issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues/new). Include the game version, Batocera image, CPU, GPU and what happened.

| Problem | Log under `/userdata/` or `\\BATOCERA\share\` |
|---|---|
| Download or update | `system/gtee-updates/UPDATE.txt` |
| Install or missing game | `system/logs/gtee/INSTALL.txt` |
| Game won’t launch | `system/logs/gtee/LATEST.log` |

Remove personal details, then drag the log into the issue. Rename a copy to `.txt` if needed. Never post your CID, cardless ID or PIN.

<details>
<summary><strong>Common problems and fixes</strong></summary>

| Symptom | What to check |
|---|---|
| Startup pauses at ZX Spectrum | Run **Install / Update** and restart Batocera. GTee limits indexing to one level unless you already set a custom depth. |
| No progress screen | Batocera may show its logo at first. If it returns to the menu, check the time and status in `system/gtee-updates/UPDATE.txt`. |
| A game was skipped | Check `system/logs/gtee/INSTALL.txt`, the folder name and version and the folder contents. Finish copying and run Ports again. |
| Missing system or game | Confirm at least one game matched. Select **Game Settings → Update Games Lists**, then restart EmulationStation if needed. |
| Existing file differs | GTee leaves unrecognized files in place. Check the path in `INSTALL.txt` and back up the named file before making changes. Try the latest signed update. Include the log if the warning repeats. |
| Black screen or return to menu | Check `system/logs/gtee/LATEST.log` and the hardware notes above. |

The download screen compares the saved package with the latest signed release. Choose **Install / Update** in Control Center to finish applying it. Let the scan finish so new games receive launcher files and artwork. The completion screen reports additions and skipped folders.

GTee keeps one verified ZIP in `system/gtee-updates/`. When new games need files, the installer tries that copy first, then a matching ZIP in Ports. If necessary, it downloads a replacement when online.

</details>
