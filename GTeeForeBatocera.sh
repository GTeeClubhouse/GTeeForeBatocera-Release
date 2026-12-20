#!/bin/sh
# GTee Fore Batocera • Install, update and scan on Batocera 44.
# Copy this one file to the Ports folder. This file contains only the public verification key.
set -eu
umask 077
export PATH=/usr/bin:/bin
exec /usr/bin/python3 -I -B - "$@" <<'GTEE_FORE'
import base64, fcntl, hashlib, http.client, io, json, os, platform, re, shutil, ssl, stat
import subprocess, sys, tempfile, time, urllib.error, urllib.parse, urllib.request, zipfile
from contextlib import contextmanager
from pathlib import Path

ROOT = Path('/userdata')
CACHE = ROOT / 'system/gtee-updates'
BASE = 'https://github.com/GTeeClubhouse/GTeeForeBatocera-Release/releases/'
MANIFEST = 'GTee-Fore-Batocera.json'
ZIP = 'GTee-Batocera-44.zip'
KEY = b"""-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAvZEcJ3YbQ3/HiYMkBfm0v/ZMEF914G4jI2UhL0mjmjA=
-----END PUBLIC KEY-----
"""
LIMITS = {'Install GTee.sh': 2 * 1024**2, 'README.txt': 2 * 1024**2,
          'GTee.gteepack': 2 * 1024**3}
OPENSSL = '/usr/bin/openssl'


class Stop(Exception):
    pass


def require(ok, message):
    if not ok:
        raise Stop(message)


def ordinary(path):
    if not os.path.lexists(path):
        return False
    info = path.lstat()
    require(stat.S_ISREG(info.st_mode) and info.st_nlink == 1 and info.st_uid == 0,
            'Unexpected file in system/gtee-updates. Check the folder before retrying.')
    return True


def write_atomic(path, data):
    ordinary(path)
    with tempfile.TemporaryDirectory(dir=CACHE) as directory:
        temp = Path(directory) / 'new'
        with temp.open('xb') as stream:
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        os.replace(temp, path)


def status(message):
    print(message, flush=True)
    write_atomic(CACHE / 'UPDATE.txt',
                 (time.strftime('%Y-%m-%d %H:%M:%S UTC\n', time.gmtime()) + message + '\n').encode())


def allowed_url(url):
    target = urllib.parse.urlsplit(url)
    require(target.scheme == 'https' and target.netloc in
            ('github.com', 'release-assets.githubusercontent.com', 'objects.githubusercontent.com'),
            'Unexpected release download address.')


class GitHubOnly(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        allowed_url(newurl)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def download(url, stream, maximum, exact=False):
    allowed_url(url)
    transport = urllib.request.build_opener(urllib.request.ProxyHandler({}), GitHubOnly(),
                                            urllib.request.HTTPSHandler(context=ssl.create_default_context()))
    request = urllib.request.Request(url, headers={'User-Agent': 'GTee-Fore-Batocera/1',
                                                    'Cache-Control': 'no-cache'})
    with transport.open(request, timeout=45) as response:
        allowed_url(response.geturl())
        require(response.status == 200, 'Unexpected release response.')
        size = 0
        deadline = time.monotonic() + 1800
        while True:
            block = response.read(min(1024**2, maximum - size + 1))
            if not block:
                break
            size += len(block)
            require(size <= maximum, 'Release download exceeds the expected size.')
            require(time.monotonic() < deadline, 'Release download timed out.')
            stream.write(block)
        require(size > 0 and (not exact or size == maximum), 'Incomplete download. Please retry.')


def verify(data, scratch):
    error = 'Release signature or manifest is invalid. No files installed.'
    require(0 < len(data) <= 16384, error)
    try:
        envelope = json.loads(data)
        require(type(envelope) is dict and set(envelope) == {'payload','signature'}, error)
        body = base64.b64decode(envelope['payload'], validate=True)
        sig = base64.b64decode(envelope['signature'], validate=True)
        require(len(sig) == 64 and 0 < len(body) <= 4096, error)
        (scratch/'public.pem').write_bytes(KEY)
        (scratch/'manifest').write_bytes(body)
        (scratch/'signature').write_bytes(sig)
        result = subprocess.run([OPENSSL, 'pkeyutl', '-verify', '-pubin', '-inkey', 'public.pem',
                                 '-rawin', '-in', 'manifest', '-sigfile', 'signature'],
                                cwd=scratch, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                                stderr=subprocess.DEVNULL, timeout=15)
        require(result.returncode == 0, error)
        meta = json.loads(body)
        require(type(meta) is dict and set(meta) == {'schema','build','tag','asset','bytes','sha256','scanner'}, error)
        build = meta['build']
        require(type(meta['schema']) is int and meta['schema'] == 1 and
                type(build) is int and 1 <= build <= 999999999 and meta['tag'] == f'v{build}' and
                meta['asset'] == ZIP and type(meta['bytes']) is int and 0 < meta['bytes'] <= 2 * 1024**3 and
                re.fullmatch('[0-9a-f]{64}', meta['sha256']) and
                re.fullmatch('[0-9a-f]{64}', meta['scanner']), error)
        return meta
    except (ValueError, TypeError, RecursionError):
        raise Stop(error) from None


def matches(path, meta):
    if not ordinary(path) or path.stat().st_size != meta['bytes']:
        return False
    return content_matches(path, meta)


def content_matches(path, meta):
    with path.open('rb') as source:
        return hashlib.file_digest(source, 'sha256').hexdigest() == meta['sha256']


def supplied(name):
    """Optional signed release files copied into Ports for an offline first install."""
    path = ROOT / 'roms/ports' / name
    if path.is_file() and path.resolve(strict=True) == path and path.stat().st_nlink == 1:
        return path
    return None


def unpack(path, meta, scratch):
    with zipfile.ZipFile(path) as release:
        entries = release.infolist()
        require(len(entries) == len(LIMITS) and {e.filename for e in entries} == LIMITS.keys(),
                'Unexpected release contents.')
        for e in entries:
            require(e.orig_filename == e.filename and 0 < e.file_size <= LIMITS[e.filename] and
                    e.compress_type in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED) and not e.flag_bits & 1 and
                    stat.S_IFMT(e.external_attr >> 16) in (0, stat.S_IFREG), 'Invalid release member.')
        require(shutil.disk_usage(CACHE).free > sum(e.file_size for e in entries) + 128 * 1024**2,
                'Insufficient free space for installation.')
        for e in entries:
            with release.open(e) as source, (scratch / e.filename).open('xb') as target:
                shutil.copyfileobj(source, target, 1024**2)
    marker = f"GTee Fore Batocera installer {meta['build']},".encode()
    require((scratch/'Install GTee.sh').read_bytes().count(marker) == 1, 'Installer version mismatch.')


def notify(path, message=None):
    # Local EmulationStation only. Never enable network access or restart the OS.
    connection = http.client.HTTPConnection('127.0.0.1', 1234, timeout=4)
    try:
        connection.request('POST' if message else 'GET', path, message.encode() if message else None)
        return connection.getresponse().status == 200
    except (OSError, http.client.HTTPException):
        return False
    finally:
        connection.close()


def install(folder, scan=False):
    env = {'PATH': '/usr/bin:/bin', 'HOME': '/userdata/system'}
    if scan:
        env['GTEE_SCAN_ONLY'] = '1'
    result = subprocess.run(['/bin/sh', str(folder/'Install GTee.sh')], cwd=folder,
                            stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                            text=True, encoding='utf-8', errors='replace', env=env)
    print(result.stdout, end='', flush=True)
    if scan and result.returncode == 42:
        return False
    require(result.returncode == 0, 'Installation stopped. Check system/logs/gtee/INSTALL.txt.')
    return result.stdout


def scanner_record(scratch, meta):
    # Store the current scanner and its index only. The download disappears with scratch.
    script = (scratch/'Install GTee.sh').read_bytes()
    require(hashlib.sha256(script).hexdigest() == meta['scanner'], 'Installer hash mismatch.')
    with zipfile.ZipFile(scratch/'GTee.gteepack') as pack:
        require(0 < pack.getinfo('manifest.json').file_size < 1024**2, 'Invalid game index.')
        index = pack.read('manifest.json')
    return json.dumps([base64.b64encode(part).decode('ascii') for part in (script, index)]).encode()


def rescan(record, scratch, meta):
    if not ordinary(record) or record.stat().st_size > 5 * 1024**2:
        return False
    try:
        raw = json.loads(record.read_bytes())
        if type(raw) is not list or len(raw) != 2:
            return False
        script, index = (base64.b64decode(part, validate=True) for part in raw)
        if hashlib.sha256(script).hexdigest() != meta['scanner'] or not 0 < len(index) < 1024**2:
            return False
    except (ValueError, TypeError, RecursionError):
        return False
    folder = scratch/'scan'
    folder.mkdir()
    (folder/'Install GTee.sh').write_bytes(script)
    with zipfile.ZipFile(folder/'GTee.gteepack', 'x') as mini:
        mini.writestr('manifest.json', index)
    # The signed scanner checks its pinned index before using any entry.
    return install(folder, scan=True)


def menu_entries():
    games = ROOT / 'roms/goldentee'
    return {p.name for p in games.glob('*.gtee') if p.is_file() and not p.is_symlink()}


def update(scratch, scan_only=False):
    saved, record = CACHE / MANIFEST, CACHE / 'scanner.json'
    previous = None
    if ordinary(saved):
        require(saved.stat().st_size <= 16384, 'Invalid installed release information.')
        previous = verify(saved.read_bytes(), scratch)
    ordinary(record)
    meta, envelope, offline = previous, None, False
    if scan_only:
        require(previous, 'Run GTeeForeBatocera without --scan once to install the signed release.')
    else:
        status('Checking GTee Fore Batocera for updates...')
        remote = io.BytesIO()
        try:
            download(BASE + 'latest/download/' + MANIFEST, remote, 16384)
        except (OSError, http.client.HTTPException) as exc:
            if isinstance(exc, urllib.error.HTTPError):
                exc.close()
            offline = True
            local = supplied(MANIFEST)
            if local:
                require(local.stat().st_size <= 16384, 'Invalid release file in Ports.')
                envelope = local.read_bytes()
                candidate = verify(envelope, scratch)
                if not previous or candidate['build'] >= previous['build']:
                    meta = candidate
            elif not previous:
                if isinstance(exc, urllib.error.HTTPError) and exc.code == 404:
                    raise Stop('The Ports script is installed. No signed GTee download is available yet. '
                               'Run GTeeForeBatocera again when the release is posted.') from None
                raise Stop('Cannot reach a signed release. Check the network, system clock and release page.') from None
        else:
            envelope = remote.getvalue()
            meta = verify(envelope, scratch)
    require(not previous or meta == previous or meta['build'] > previous['build'],
            'Older or conflicting release refused. No changes made.')
    build = meta['build']
    status(f'Checking game folders for GTee Fore Batocera build {build}...')
    before = menu_entries()
    report = rescan(record, scratch, meta) if previous == meta else False
    if report is False:
        local = supplied(ZIP)
        if not (local and local.stat().st_size == meta['bytes'] and content_matches(local, meta)):
            local = None
        require(not offline or local, 'Connect to the Internet to install new games or supply the signed ZIP in Ports.')
        require(shutil.disk_usage(CACHE).free > meta['bytes'] + 128 * 1024**2,
                'Insufficient free space for the download.')
        status(f'Preparing GTee Fore Batocera build {build}...')
        source = scratch / ZIP
        with source.open('xb') as out:
            if local:
                with local.open('rb') as src:
                    shutil.copyfileobj(src, out, 1024**2)
            else:
                try:
                    download(BASE + 'download/' + meta['tag'] + '/' + ZIP, out, meta['bytes'], exact=True)
                except (OSError, http.client.HTTPException):
                    raise Stop(f'Could not download build {build}. Reconnect or copy its {ZIP} into Ports.') from None
            out.flush()
            os.fsync(out.fileno())
        require(matches(source, meta), 'Download verification failed. No files installed.')
        unpack(source, meta, scratch)
        source.unlink()
        scanner = scanner_record(scratch, meta)
        status(f'Installing build {build} and checking for new game folders...')
        report = install(scratch)
        write_atomic(record, scanner)
        if previous != meta:
            write_atomic(saved, envelope)
    return finish(build, previous != meta, offline, before, report)


def finish(build, installed, offline, before, report):
    # Count only new menu entries and folders skipped by this run.
    current = menu_entries()
    added = len(current - before)
    prefix = 'Skipped incomplete or different game at roms/goldentee/'
    skipped = len({line[len(prefix):].split('/', 1)[0] for line in report.splitlines() if line.startswith(prefix)})
    def games(n):
        return f'{n} Game' if n == 1 else f'{n} Games'

    refreshed = notify('/reloadgames')
    version = 'Updated to Build' if installed else 'Build'
    message = (f'GTee Fore Batocera: {version} {build}. '
               f'{games(added)} added, {games(skipped)} Skipped.')
    if added or (current and (installed or not refreshed)):
        message += ' UPDATE GAMELISTS to see changes.'
    elif skipped:
        message += ' Run again after copying finishes.'
    elif not current:
        message += ' Copy your games to roms/goldentee and run again.'
    notify('/messagebox', message)
    mode = 'Installed' if installed else ('Offline scan' if offline else 'Rescanned')
    detail = f'{mode} build {build}. {games(len(current))} in the menu.'
    if not refreshed:
        detail += ' Choose Game Settings > Update Games Lists.'
    return f'{message}\n{detail}'


@contextmanager
def locked(directory, message):
    fd = os.open(directory, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
    try:
        try:
            fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise Stop(message) from None
        yield
    finally:
        os.close(fd)


def main():
    if sys.argv[1:] == ['--help']:
        print('Usage: GTeeForeBatocera.sh [--scan]\n'
              'Install or update GTee and scan your game folders.\n'
              '--scan skips the update check and uses the installed version.')
        return 0
    require(sys.argv[1:] in ([], ['--scan']), 'Usage: GTeeForeBatocera.sh [--scan]')
    image = Path('/usr/share/batocera')
    require(os.geteuid() == 0 and platform.machine() == 'x86_64' and
            (image/'batocera.version').is_file() and (image/'batocera.arch').is_file() and
            (image/'batocera.version').read_text().startswith('44 ') and
            (image/'batocera.arch').read_text().strip() in ('x86_64','x86-64-v3'),
            'GTee Fore Batocera requires Batocera 44 on a 64-bit PC.')
    require(CACHE.parent.resolve(strict=True) == CACHE.parent, 'Check the system directory.')
    CACHE.mkdir(mode=0o700, exist_ok=True)
    info = CACHE.lstat()
    require(stat.S_ISDIR(info.st_mode) and info.st_uid == 0 and not info.st_mode & 0o077,
            'Unexpected system/gtee-updates permissions.')
    with locked(CACHE, 'Another GTee update is running.'):
        try:
            games = ROOT / 'roms/goldentee'
            require(games.resolve() == games and games.parent.is_dir(), 'Check your roms/goldentee folder.')
            if not games.exists():
                games.mkdir()
                games.chmod(0o755)
            # Share the launcher's lock so SSH cannot replace a running game's files.
            with locked(games, 'Close the running GTee game and try again.'), \
                    tempfile.TemporaryDirectory(dir=CACHE, prefix='stage-') as folder:
                message = update(Path(folder), scan_only=bool(sys.argv[1:]))
        except Exception as exc:
            message = str(exc) if isinstance(exc, Stop) else 'Update stopped. ' + type(exc).__name__ + '. Please retry.'
            status(message)
            raise Stop(message) from None
        status(message)
        return 0


if __name__ == '__main__':
    try:
        sys.exit(main())
    except Exception as exc:
        message = str(exc) if isinstance(exc, Stop) else 'GTee update stopped. ' + type(exc).__name__
        print(message, file=sys.stderr)
        notify('/messagebox', message)
        sys.exit(1)
GTEE_FORE
