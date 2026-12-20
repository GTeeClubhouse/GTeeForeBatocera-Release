# GTee Fore Batocera

Add GT as its own system on **Batocera 44 for x86-64 PCs**. The same installer runs on the standard and 2013+ PC images. Use an ext4 data partition and leave at least 3 GiB free in addition to your game folders.

> **Ownership** · Supply complete copies of games and backups you own and are entitled to use. No games are included. This independent project is unaffiliated with the game publisher and the Batocera project.

**Release status** · The Ports installer is available. A first installation requires a signed build. Check [Releases](https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases) for availability.

## Install from Ports

1. Copy your [supported game folders](GAMES.md) into `roms/goldentee/` on the Batocera share. Wait for the copy to finish.
2. [Save GTee-Fore-Batocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTee-Fore-Batocera.sh) to `roms/ports/`. If your browser opens the script, use **Save link as**. Keep the `.sh` extension.
3. In Batocera choose **Game Settings → Update Games Lists**, then run **Ports → GTee-Fore-Batocera**. When installation finishes, open **GTee Fore Batocera**. If the new system is missing, restart EmulationStation.

## Install from SSH or a local terminal

You can download and run the installer directly on Batocera. From another computer, open a terminal and connect with this command. Replace `batocera` with the PC's IP address if needed.

```sh
ssh root@batocera
```

If you already have a terminal open on the Batocera PC, start here. Paste the entire block into the Batocera shell. It verifies the installer before saving it to Ports and running it. Use this while no game is open.

```sh
(
  set -eu
  cd /userdata/roms/ports
  tmp=$(mktemp .gtee-fore.XXXXXX)
  trap 'rm -f -- "$tmp"' EXIT
  curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 -o "$tmp" https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTee-Fore-Batocera.sh
  echo "1b30c3aef5b5dd8d32bf4bb4d829d723d8fa473d3a153987cbae62da17631ebc  $tmp" | sha256sum -c -
  chmod 755 "$tmp"
  mv -fT "$tmp" GTee-Fore-Batocera.sh
  /bin/sh ./GTee-Fore-Batocera.sh
)
```

## Update or add games

Run **Ports → GTee-Fore-Batocera** again after adding game folders. The installer checks for a new signed build, downloads it when needed and rescans even when you already have the current version. It asks EmulationStation to reload the lists. If the list stays unchanged, choose **Game Settings → Update Games Lists**.

For later scans from a Batocera terminal, run this command.

```sh
/bin/sh /userdata/roms/ports/GTee-Fore-Batocera.sh
```

The installer keeps one verified ZIP under `system/gtee-updates/` so you can scan offline. For an offline first installation, put a matching signed `GTee-Fore-Batocera.json` and `GTee-Batocera-44.zip` beside the script in Ports. Leave the ZIP intact.

## Settings and support

- In **Game Settings → GTee Fore Batocera**, choose **Controls**, **Golden Tee Buttons** or **Advanced Graphics**. These settings apply across supported games. Configure your physical controller in Batocera first.
- Check `system/gtee-updates/UPDATE.txt` for download status and `system/logs/gtee/INSTALL.txt` for game matches and installation problems.
- For a game issue, open `system/logs/gtee/LATEST.log` or collect `GTee-support.zip` from the same folder. Review your logs before sharing them.
- If a game is missing, check the folder name and version, confirm that the transfer finished, and run the port again. Keep backups of your original games and saves.
