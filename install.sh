#!/bin/sh
# Install the Ports entry from an SSH session or a terminal on Batocera.
# Keep the commands together so a partial download cannot start the install.
(
set -eu
export PATH=/usr/bin:/bin
umask 022

PORT_SHA256=280f058e6205e9cc0762da1d2afecde35780c8f5ecb48050a01502d8f9201baa
port=GTeeForeBatocera.sh
legacy=GTee-Fore-Batocera.sh
source_url=https://raw.githubusercontent.com/GTeeClubhouse/GTeeForeBatocera-Release/main

stop() {
    printf 'GTee Fore Batocera: %s\n' "$1" >&2
    exit 1
}

checksum() {
    [ -f "$1" ] && [ ! -L "$1" ] && [ "$(stat -c %h "$1")" = 1 ] &&
        [ "$(stat -c %s "$1")" -le 1048576 ] || return 1
    sum=$(sha256sum "$1") || return 1
    printf '%s\n' "${sum%% *}"
}

# Allow only unmodified releases. Keep previous Ports hashes here on updates.
known_port() {
    digest=$(checksum "$1") || return 1
    case "$digest" in
        "$PORT_SHA256"|\
        f47e501e337342a514361a28dd9223da54a6650ad0dfbee5dd7e2c15ca4ec2c1|\
        30aef9a79f9d8730c0c0d7e2d91f2f1e8958b61ebb7ef535d3da87ec6a66fb1a|\
        aa5aadab47af4df15ad96542ad9d9bd0535988dd37cc5f932fcea2ba058196b2|\
        8c9ea341f52b31b0731b05f2418d1b14ba86018cb84523fffe4fec62b9893e15|\
        c7204ffe73516e74804c43f209997a7f5a61dd28fa7031905ce502b935ce705f|\
        1b30c3aef5b5dd8d32bf4bb4d829d723d8fa473d3a153987cbae62da17631ebc) return 0 ;;
        *) return 1 ;;
    esac
}

case "$#:${1-}" in
    0:|1:--install-only|1:--scan) ;;
    *) stop 'Usage: sh install.sh [--install-only | --scan]' ;;
esac

[ "$(id -u)" = 0 ] || stop 'Run this as root on Batocera.'
case "$(uname -m):$(cat /usr/share/batocera/batocera.arch 2>/dev/null)" in
    x86_64:x86_64|x86_64:x86-64-v3) ;;
    *) stop 'Use a 64-bit PC running Batocera 44.' ;;
esac
case "$(cat /usr/share/batocera/batocera.version 2>/dev/null)" in
    '44 '*) ;;
    *) stop 'This installer requires Batocera 44.' ;;
esac

[ -d /userdata ] && [ ! -L /userdata ] || stop 'Check your Batocera userdata partition.'
for dir in /userdata/roms /userdata/roms/ports /userdata/roms/goldentee; do
    [ ! -L "$dir" ] || stop "Refusing to follow a link at $dir."
    [ -d "$dir" ] || mkdir "$dir"
done
cd /userdata/roms/ports
stage=$(mktemp -d .gtee-fore.XXXXXX)
trap 'rm -f -- "$stage/download"; rmdir -- "$stage"' EXIT
trap 'exit 1' HUP INT TERM
curl -qfsSL --proto '=https' --proto-redir '=https' --max-time 90 --max-filesize 1048576 \
    -o "$stage/download" "$source_url/$port" || stop 'Download failed. Check your connection and try again.'
[ "$(checksum "$stage/download")" = "$PORT_SHA256" ] ||
    stop 'The download failed verification. Your existing Ports entry is unchanged.'
chmod 755 "$stage/download"
if [ -e "$port" ] || [ -L "$port" ]; then
    known_port "$port" || stop "I found an unrecognized $port in Ports. Move it to a safe place first."
fi
mv -fT -- "$stage/download" "$port"
printf 'Installed /userdata/roms/ports/%s\n' "$port"
if [ -e "$legacy" ] || [ -L "$legacy" ]; then
    if known_port "$legacy"; then
        rm -- "$legacy"
        printf 'Replaced the old %s entry.\n' "$legacy"
    else
        printf 'Left your unrecognized %s in place.\n' "$legacy"
    fi
fi
rmdir -- "$stage"
trap - EXIT HUP INT TERM

if [ "${1-}" = --install-only ]; then
    curl -qfs --noproxy '*' --max-time 4 -o /dev/null http://127.0.0.1:1234/reloadgames ||
        printf 'Choose Game Settings > Update Games Lists to refresh Ports.\n'
    printf 'Run Ports > GTeeForeBatocera to install or update GTee and scan your games.\n'
else
    /bin/sh "./$port" "$@"
fi
)
