# GTee Fore Batocera

For **Batocera 44** on x86-64 PCs, including the 2013+ image.

> Use your own legally obtained games. No games are included. GTee is independent of Incredible Technologies and Batocera.

Copy your [game folders](GAMES.md) to `roms/goldentee/` on the Batocera share. Then choose one installation method.

## Ports

1. Save [GTee-Fore-Batocera.sh](https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTee-Fore-Batocera.sh) in `roms/ports/`.
2. Select **Game Settings → Update Games Lists**.
3. Run **Ports → GTee-Fore-Batocera**.

## SSH or local terminal

From another computer, connect with `ssh root@batocera`. In Batocera’s own terminal, skip this step.

Run this block on Batocera to install directly from GitHub.

```sh
(
  set -eu
  cd /userdata/roms/ports
  tmp=$(mktemp .gtee-fore.XXXXXX)
  trap 'rm -f -- "$tmp"' EXIT
  curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 -o "$tmp" \
    https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main/GTee-Fore-Batocera.sh
  echo "c7204ffe73516e74804c43f209997a7f5a61dd28fa7031905ce502b935ce705f  $tmp" | sha256sum -c -
  chmod 755 "$tmp"
  mv -fT "$tmp" GTee-Fore-Batocera.sh
  /bin/sh ./GTee-Fore-Batocera.sh
)
```

## Updates and new games

Run **Ports → GTee-Fore-Batocera** again to install updates and refresh the game list.
