# GTee Fore Batocera

I wanted to be able to scroll over to GT in Batocera, pick a year and play. That's what **GTee Fore Batocera** does. It's a launcher that puts GT LIVE, GT PGA TOUR and Arcade Collection together in one menu alongside your other systems.

**Ports is where you install and update GTee. GTee Fore Batocera is where you play.**

> **Disclaimer**
>
> Use only backups of games you legally own and have the right to use. I don't provide games, game data or original databases. GTee is independent of Incredible Technologies and the Batocera project.

**[Online Install (Recommended)](#online-install-recommended)** · **[Offline Install](#offline-install)** · **[Game folder names](GAMES.md)**

## What works

- **Batocera 44 on a 64-bit PC.** I've tested the standard image at 1080p with AMD and NVIDIA graphics. I've also checked the install and game menu on the 2013+ image with an AMD APU. I still need to test gameplay on that one.
- **[30 game versions](GAMES.md)** covering 23 GT LIVE editions from 2007 through 2026, six GT PGA TOUR editions from 2021 through 2027 and Arcade Collection. Tests reached a course in all 29 golf games and gameplay in all six Arcade Collection modes. Full rounds and performance still need more testing.
- **Your controls.** Swing with a trackball, mouse or the left stick on a controller. With the stick, pull back partway, hold it there, then push forward to swing.
- **Offline play.** GTee handles the database setup and keeps saves separate for each edition. Your original game folders stay intact.
- **Artwork and game info.** You get a poster, box art, marquee, background and game details for each matching game. On the stock Carbon theme, you'll see the GTee Clubhouse logo on the system carousel and above your games. GTee leaves your custom art, descriptions and favorites alone.

## Copy your games first

One game is enough. If you have LIVE 2017, I'd start there. You can install GTee before you copy your games. Just run it again from Ports once the files are there. Use an ext4 data partition. I recommend **4 GiB free in addition to your games** so there's room for temporary files during larger updates.

1. In Windows File Explorer, open `\\BATOCERA\share`. If you're on Batocera, press **F1** and open `/userdata`. Both take you to the same files.
2. Create `roms/goldentee` if it's missing. Copy your **complete, extracted** [game folder](GAMES.md) into it. You should see `game.bin` and `pg_backup` as soon as you open that game's folder.
3. Wait for the copy to finish. Close any running games and choose **one** of the two install methods below.

## Online Install (Recommended)

**If your Batocera PC has internet, this is how I'd do it.** Pick one option below. GTee downloads everything it needs from GitHub.

### Install manually

1. Right-click [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) and choose **Save link as**. Save just that one file in `roms/ports/`. Make sure it ends in `.sh` without an extra `.txt`.
2. On Batocera, choose **Game Settings → Update Games Lists**.
3. Open **Ports → GTeeForeBatocera** and let it finish.
4. Choose **Game Settings → Update Games Lists** again. Open **GTee Fore Batocera** and pick a game.

### Install through SSH or the Batocera terminal

**From another computer**, open a terminal and connect to your Batocera PC. If you've renamed it, use its name or IP address in place of `batocera`. Here's [Batocera's SSH guide](https://wiki.batocera.org/access_the_batocera_via_ssh) if you need it.

```sh
ssh root@batocera
```

**Already at your Batocera PC?** Skip SSH. Press **F1** and open **Applications → xterm**.

Paste this command into the Batocera terminal or your SSH session. It puts `GTeeForeBatocera.sh` in Ports and runs it for you.

```sh
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/install.sh | /bin/sh
```

When it finishes, choose **Game Settings → Update Games Lists**. Open **GTee Fore Batocera** and pick a game.

## Offline Install

**No internet on your Batocera PC?** Use another computer to download these three files. You can bring them over on a USB drive.

| Download | What to do |
|---|---|
| [GTeeForeBatocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTeeForeBatocera.sh) | Right-click the file name and choose **Save link as**. |
| [GTee-Batocera-44.zip](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Batocera-44.zip) | Download the ZIP and leave it closed. |
| [GTee-Fore-Batocera.json](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest/download/GTee-Fore-Batocera.json) | Save this file with the ZIP so GTee can verify it. |

1. Copy all three files into `roms/ports/` on Batocera. Keep the file names exactly as shown. The ZIP and JSON have to come from the [same release](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/latest).
2. Choose **Game Settings → Update Games Lists**.
3. Open **Ports → GTeeForeBatocera** and let it finish.
4. Choose **Game Settings → Update Games Lists** again. Open **GTee Fore Batocera** and pick a game.

Leave all three files in Ports so you can add more games offline. To update offline, repeat these steps with the latest files.

## Updates and new games

**Adding another game?** Copy the next [matching folder](GAMES.md) into `roms/goldentee/` and run **Ports → GTeeForeBatocera** again. The same entry checks for GTee updates and scans your folders. Leave your games, settings and saves where they are.

If you prefer the terminal, run the installed script to check for updates and games.

```sh
/bin/sh /userdata/roms/ports/GTeeForeBatocera.sh
```

To keep your installed version and just scan for games, add `--scan` to that command. A new game may still need GTee files from GitHub or the matching release ZIP in Ports.

To update the Ports script itself, replace `GTeeForeBatocera.sh` with the latest file or repeat the SSH install command. To install just the script over SSH and run it later, change the end of the command from `/bin/sh` to `/bin/sh -s -- --install-only`.

## Play

Open **GTee Fore Batocera** and pick your game. If the menu doesn't show up, choose **Game Settings → Update Games Lists** and restart EmulationStation if needed.

Press **1** on the keyboard or **Start** on your controller. Need a credit? Press **3** or **Space**. Once the game finishes saving, press **Esc** or **Hotkey + Start** to go back to Batocera.

## Set up GTee for all your games

Once the GTee system is installed, open **Main Menu → Game Settings → Per System Advanced Configuration → GTee Fore Batocera**. Choose a setting, back out of the menu and start a game. GTee uses these choices for every supported edition. Choose **Auto** to undo a change.

| Menu | What you can change |
|---|---|
| Gameplay | Adjust difficulty where supported. LIVE 2017 has Home Edition, clothing and equipment options. Arcade Collection has Raw Talk and Poker. |
| Shot Shaper | Pick a position and size for the swing chart by Cor094. Hold Fly-by for one second to toggle it while aiming. Tap for a normal fly-by. |
| Advanced Graphics | Set render resolution, graphics quality and a frame limit. PGA TOUR keeps its 1080p scene even if you choose 720p. |
| Controls | Set horizontal and vertical trackball speed separately, reverse an axis or tune the stick for swings and putting. Start at 100% on both axes. Setting one to 0% stops it. |
| Golden Tee Buttons | Assign Player 1 buttons for golf. Use a different button for each action and keep Hotkey + Start free to exit. |

## Still missing a game?

**Games added** counts just the new games from this run. To see them, choose **Game Settings → Update Games Lists**.

**Game Skipped?** Let it finish copying and run **Ports → GTeeForeBatocera** again. Already done copying? Check the [folder name and version](GAMES.md) and make sure you copied the whole folder, including `pg_backup`. LIVE 2006 isn't ready yet.

On the share, `system/gtee-updates/UPDATE.txt` shows the last update result. `system/logs/gtee/INSTALL.txt` lists the matches and any incomplete or different files. When [reporting an issue](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/issues), include the game version, Batocera image, graphics card and what happened. Keep game files, saves and full logs private.

[Buy me Coffee](https://ko-fi.com/N4N32AC2LY)
