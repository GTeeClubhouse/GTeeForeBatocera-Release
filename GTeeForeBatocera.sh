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

# Batocera 44 provides pygame. Keep display and input handling separate so a
# slow disk, network timeout or unavailable display cannot block installation.
PROGRESS_UI = r"""
import hashlib, json, os, sys, time, zipfile
from pathlib import Path
os.environ['PYGAME_HIDE_SUPPORT_PROMPT'] = '1'
import pygame as pg

start = float(sys.argv[1])
root = Path('/userdata')
roms = root/'roms/goldentee'
pg.display.init()
pg.font.init()
pg.display.set_caption('GTee Fore Batocera')
screen = pg.display.set_mode((0,0), pg.NOFRAME)
pg.mouse.set_visible(False)
width,height = screen.get_size()
scale = min(width/1280,height/720)
left,top = (width-1280*scale)/2,(height-720*scale)/2

def px(n):
    return round(n*scale)

def rect(x,y,w,h):
    return pg.Rect(round(left)+px(x),round(top)+px(y),px(w),px(h))

def box(x,y,w,h,color,radius=10):
    pg.draw.rect(screen,color,rect(x,y,w,h),border_radius=px(radius))

def face(size,weight='Regular'):
    path = Path('/usr/share/emulationstation/themes/es-theme-carbon/art/fonts')/('Cabin-'+weight+'.ttf')
    return pg.font.Font(str(path) if path.is_file() else None,max(10,px(size)))

big,heading,normal,small = face(36,'Bold'),face(27,'Bold'),face(23),face(19)
white,muted,blue,gold = '#f4f7ff','#adbed5','#74c9ff','#ffc84e'

def text(label,x,y,font=normal,color=white,limit=550,right=False):
    label = str(label)
    if font.size(label)[0] > px(limit):
        while label and font.size(label+'...')[0] > px(limit):
            label = label[:-1]
        label += '...'
    image = font.render(label,True,color)
    screen.blit(image,(round(left)+px(x)-(image.get_width() if right else 0),round(top)+px(y)))

def read_logo():
    path = roms/'images/gtee-clubhouse.png'
    try:
        if path.is_file() and path.resolve() == path and path.stat().st_size == 1341736:
            raw = path.read_bytes()
            if hashlib.sha256(raw).hexdigest() == '207a519165530a6fc234955b897a08ec8f7da6eb5e5207aa7090cfa743c6acac':
                import io
                return pg.transform.smoothscale(pg.image.load(io.BytesIO(raw)),(px(256),px(92)))
    except (OSError, ValueError, pg.error):
        pass

def short(name):
    return name.removeprefix('Golden Tee ').removesuffix('.gtee')

def game_list(x,title,items,color,empty,elapsed):
    box(x,332,540,300,'#13253e',16)
    text(title,x+26,351,heading)
    text(len(items),x+514,351,heading,color,right=True)
    box(x+26,399,488,2,'#30445f')
    if not items:
        text(empty,x+27,421,normal,muted,480)
        return
    pages = (len(items)+4)//5
    page = int(elapsed//6)%pages
    if pages > 1:
        text(f'{page+1} / {pages}',x+404,355,small,muted,right=True)
    for i,item in enumerate(items[page*5:page*5+5]):
        box(x+27,426+i*41,7,7,color)
        text(short(item),x+48,414+i*41,normal,white,463)

def adding(pack_path):
    # Read only the verified release index. Count new files after the installer
    # publishes them. The signed installer still decides which folders qualify.
    targets = {}
    with zipfile.ZipFile(pack_path) as pack:
        index = json.loads(pack.read('manifest.json'))
        item = index['files']['system/configs/gtee/catalog.json']
        catalog = json.loads(b''.join(pack.read(key) for key in item['parts']))['goldentee']
        for t in index['titles']:
            marker = t['marker']
            folder = roms/t['folder']
            if (roms/marker).exists() or not all((folder/k).is_file() for k in t['inputs']):
                continue
            paths = [roms/marker,root/'system/emulators/gtee'/t['kit'],root/'system/emulators/gtee'/t['profile']]
            paths.extend(roms/name for name in catalog[marker]['art'].values())
            targets[marker] = [p for p in paths if not p.exists()]
    return targets

os.set_blocking(0,False)
pending = b''
state = dict(label='Starting installer',installed='Checking',latest='Checking',games=[],new=[])
clock = pg.time.Clock()
logo = targets = None
last_check = -1
files,complete = [],0
while True:
    try:
        chunk = os.read(0,65536)
        if not chunk:
            break
        *lines,pending = (pending+chunk).split(b'\n')
        for line in lines:
            state.update(json.loads(line))
    except BlockingIOError:
        pass
    if any(e.type == pg.QUIT for e in pg.event.get()):
        break
    elapsed = time.monotonic()-start
    if targets is None and state.get('pack'):
        try:
            targets = adding(state['pack'])
            state['new'] = sorted(targets)
            files = [p for paths in targets.values() for p in paths]
        except (OSError, KeyError, ValueError, zipfile.BadZipFile):
            targets = {}
    if files and elapsed-last_check >= .6:
        complete = sum(p.is_file() for p in files)
        last_check = elapsed
    screen.fill('#091525')
    if logo:
        screen.blit(logo,rect(85,32,256,92))
    else:
        text('GTee Fore Batocera',86,55,big)
    if state.get('current'):
        text('Up to date',485,62,heading,blue,200)
    text('INSTALLED BUILD',730,45,small,muted)
    text(state['installed'],730,72,big,white,208)
    text(state.get('source','LATEST BUILD'),989,45,small,muted)
    text(state['latest'],989,72,big,blue,205)
    box(86,152,1108,156,'#152c48',16)
    text(state['label'],114,175,big,white,845)
    done,total = state.get('done',0),state.get('total',0)
    detail = 'Please wait. File transfers can slow this step.'
    if total:
        detail = f'{done/1048576:.1f} of {total/1048576:.1f} MiB'
    elif files and state.get('installing') and complete:
        done,total = complete,len(files)
        detail = f'{done} of {total} new game files installed'
    elif state.get('installing'):
        detail = 'Checking game files and preparing artwork.'
    box(114,237,1052,10,'#304c6c')
    if total:
        percent = min(1, done/total)
        text(f'{int(percent*100)}%',1166,178,heading,gold,right=True)
        if done:
            box(114,237,1052*percent,10,gold)
    else:
        box(114+850*abs(elapsed%3-1.5)/1.5,237,202,10,gold)
    text(detail,114,262,small,muted,860)
    minutes,seconds = divmod(int(elapsed),60)
    text(f'Elapsed  {minutes:02d}:{seconds:02d}',1166,262,small,muted,right=True)
    game_list(86,'Current games',state['games'],blue,'No games installed',elapsed)
    game_list(654,state.get('list_title','Adding games'),state['new'],gold,
              state.get('empty','Checking game folders...'),elapsed)
    text('Keep Batocera on until the installer finishes.',86,660,small,muted)
    text('GTee Fore Batocera',1194,660,small,muted,right=True)
    pg.display.flip()
    if logo is None:
        logo = read_logo() or False
    clock.tick(12)
pg.display.quit()
"""

display = None
last_step = None


def from_ports():
    try:
        args = (Path('/proc') / str(os.getppid()) / 'cmdline').read_bytes().split(b'\0')
        return (b'/usr/bin/batocera-launch' in args and
                (b'-system',b'ports') in zip(args,args[1:]))
    except OSError:
        return False


@contextmanager
def progress_screen():
    global display
    child = None
    try:
        if from_ports():
            try:
                child = subprocess.Popen([sys.executable, '-I', '-B', '-c', PROGRESS_UI, str(time.monotonic())],
                                         stdin=subprocess.PIPE, stdout=subprocess.DEVNULL, bufsize=0)
                os.set_blocking(child.stdin.fileno(), False)
                display = child
            except OSError:
                pass
        yield
    finally:
        display = None
        if child is not None:
            child.stdin.close()
            try:
                child.wait(timeout=0.5)
            except subprocess.TimeoutExpired:
                child.kill()
                child.wait()


def progress(label, done=0, total=0, **changes):
    global last_step
    if display is None:
        if __name__ == '__main__':
            for key, title in [('installed','Installed build'),('latest',changes.get('source','Build').title()),
                               ('games','Current games'),('new',changes.get('list_title','Adding games'))]:
                if key in changes:
                    value = changes[key]
                    if isinstance(value,list):
                        value = ', '.join(n.removesuffix('.gtee') for n in value if n.isprintable()) or 'None'
                    print(f'{title}: {value}', flush=True)
            if total:
                step = (label, done*10//total)
                if step != last_step:
                    print(f'{label}  {done*100//total}%  ({done/1048576:.1f} of {total/1048576:.1f} MiB)', flush=True)
                    last_step = step
        return
    try:
        changes.update(label=label,done=done,total=total)
        data = (json.dumps(changes,ensure_ascii=True)+'\n').encode()
        if len(data) <= 4096:  # Single atomic, non-blocking pipe write on Linux.
            display.stdin.write(data)
    except OSError:
        pass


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


def write_atomic(path, data, *, sync=True):
    ordinary(path)
    with tempfile.TemporaryDirectory(dir=CACHE) as directory:
        temp = Path(directory) / 'new'
        with temp.open('xb') as stream:
            stream.write(data)
            stream.flush()
            if sync:
                os.fsync(stream.fileno())
        os.replace(temp, path)


def status(message):
    print(message, flush=True)
    write_atomic(CACHE / 'UPDATE.txt',
                 (time.strftime('%Y-%m-%d %H:%M:%S UTC\n', time.gmtime()) + message + '\n').encode(),
                 sync=False)


def copy_progress(source, target, label, length, offset=0):
    while block := source.read(1024**2):
        target.write(block)
        offset += len(block)
        progress(label, offset, length)
    return offset


def allowed_url(url):
    target = urllib.parse.urlsplit(url)
    require(target.scheme == 'https' and target.netloc in
            ('github.com', 'release-assets.githubusercontent.com', 'objects.githubusercontent.com'),
            'Unexpected release download address.')


class GitHubOnly(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        allowed_url(newurl)
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def download(url, stream, maximum, exact=False, *, label='Downloading GTee'):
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
            if exact:
                progress(label, size, maximum)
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


def package(scratch, meta, offline, same_build):
    # A scan normally needs only the index. Check the saved ZIP against the
    # signed size and digest only when the installer actually needs more files.
    cached = CACHE / ZIP
    if ordinary(cached) and cached.stat().st_size == meta['bytes']:
        progress('Verifying saved package')
        if content_matches(cached, meta):
            status(f"Using saved package for build {meta['build']}...")
            return cached

    local = supplied(ZIP)
    if local:
        progress('Checking offline package')
        if local.stat().st_size != meta['bytes'] or not content_matches(local, meta):
            local = None
    require(not offline or local, 'Connect to the Internet to install new games or supply the signed ZIP in Ports.')
    require(shutil.disk_usage(CACHE).free > meta['bytes'] + 128 * 1024**2,
            'Insufficient free space for the package.')
    source = scratch / ZIP
    with source.open('xb') as out:
        if local:
            with local.open('rb') as src:
                copy_progress(src, out, 'Copying offline package', meta['bytes'])
        else:
            label = 'Downloading game support files' if same_build else 'Downloading GTee'
            status(f"{label} for build {meta['build']}...")
            progress(label, 0, meta['bytes'])
            try:
                download(BASE + 'download/' + meta['tag'] + '/' + ZIP, out, meta['bytes'],
                         exact=True, label=label)
            except (OSError, http.client.HTTPException):
                raise Stop(f"Could not download build {meta['build']}. Reconnect or copy its {ZIP} into Ports.") from None
        progress('Saving installation package')
        out.flush()
        os.fsync(out.fileno())
    progress('Verifying installation package')
    require(matches(source, meta), 'Download verification failed. No files installed.')
    return source


def unpack(path, meta, scratch, label='Unpacking GTee'):
    with zipfile.ZipFile(path) as release:
        entries = release.infolist()
        require(len(entries) == len(LIMITS) and {e.filename for e in entries} == LIMITS.keys(),
                'Unexpected release contents.')
        for e in entries:
            require(e.orig_filename == e.filename and 0 < e.file_size <= LIMITS[e.filename] and
                    e.compress_type in (zipfile.ZIP_STORED, zipfile.ZIP_DEFLATED) and not e.flag_bits & 1 and
                    stat.S_IFMT(e.external_attr >> 16) in (0, stat.S_IFREG), 'Invalid release member.')
        length = sum(e.file_size for e in entries)
        require(shutil.disk_usage(CACHE).free > length + 128 * 1024**2,
                'Insufficient free space for installation.')
        offset = 0
        for e in entries:
            with release.open(e) as source, (scratch / e.filename).open('xb') as target:
                offset = copy_progress(source, target, label, length, offset)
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
    # Keep the small scanner and index separate for quick scans without accessing the ZIP.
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
    report = install(folder, scan=True)
    if report is False:
        # Exit 42 means the signed scanner verified the index and needs the ZIP.
        games = ROOT / 'roms/goldentee'
        pending = [t['marker'] for t in json.loads(index).get('titles', [])
                   if not (games/t['marker']).exists() and
                   all((games/t['folder']/name).is_file() for name in t['inputs'])]
        progress('Preparing game files', new=sorted(pending), empty='No new games detected')
    return report


def menu_entries():
    games = ROOT / 'roms/goldentee'
    return {p.name for p in games.glob('*.gtee') if p.is_file() and not p.is_symlink()}


def run_center(folder):
    # Only called after verification and after the progress window has closed.
    env = {'PATH':'/usr/bin:/bin', 'HOME':'/userdata/system', 'GTEE_PORTS_UI':'1'}
    for key in ('DISPLAY','XAUTHORITY','XDG_RUNTIME_DIR','WAYLAND_DISPLAY','SDL_GAMECONTROLLERCONFIG','LANG'):
        if key in os.environ:
            env[key] = os.environ[key]
    result = subprocess.run(['/bin/sh', str(folder/'Install GTee.sh')], cwd=folder,
                            stdin=subprocess.DEVNULL, env=env)
    require(result.returncode in (0,20), 'Control Center stopped. Check system/logs/gtee/INSTALL.txt.')
    if result.returncode == 20:
        for name in (ZIP, MANIFEST, 'scanner.json', 'UPDATE.txt'):
            path = CACHE/name
            if ordinary(path):
                path.unlink()
        notify('/reloadgames')
    return 0


def update(scratch, scan_only=False, graphical=False):
    before = menu_entries()
    progress('Reading installed version', games=sorted(before)[:40])
    saved, record = CACHE / MANIFEST, CACHE / 'scanner.json'
    previous = None
    if ordinary(saved):
        require(saved.stat().st_size <= 16384, 'Invalid installed release information.')
        previous = verify(saved.read_bytes(), scratch)
    ordinary(record)
    meta, envelope, offline = previous, None, False
    progress('Checking for updates', installed=previous['build'] if previous else 'None')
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
    same_build = previous == meta
    progress('Checking game folders', latest=build, current=same_build and not offline and not scan_only,
             source='SCAN BUILD' if scan_only else ('OFFLINE BUILD' if offline else 'LATEST BUILD'))
    status(f'Checking game folders for GTee Fore Batocera build {build}...')
    if graphical and build >= 159 and not scan_only:
        source = package(scratch, meta, offline, same_build)
        unpack(source, meta, scratch, 'Opening GTee Control Center')
        scanner = scanner_record(scratch, meta)
        if source != CACHE / ZIP:
            ordinary(CACHE / ZIP)
            os.replace(source, CACHE / ZIP)
        if not same_build:
            write_atomic(saved, envelope)
        if not ordinary(record) or record.stat().st_size != len(scanner) or record.read_bytes() != scanner:
            write_atomic(record, scanner)
        return None
    report = rescan(record, scratch, meta) if same_build else False
    if report is False:
        source = package(scratch, meta, offline, same_build)
        unpack(source, meta, scratch, 'Unpacking game support files' if same_build else 'Unpacking GTee')
        scanner = scanner_record(scratch, meta)
        progress('Installing games and artwork', pack=str(scratch/'GTee.gteepack'),
                 installing=True, empty='No new games detected')
        status('Installing game support files and artwork...' if same_build else
               f'Installing build {build} and checking for new game folders...')
        report = install(scratch)
        progress('Saving build information', installing=False)
        if not ordinary(record) or record.stat().st_size != len(scanner) or record.read_bytes() != scanner:
            write_atomic(record, scanner)
        if not same_build:
            write_atomic(saved, envelope)
        if source != CACHE / ZIP:
            # Promote one verified package only after a successful installation.
            ordinary(CACHE / ZIP)
            os.replace(source, CACHE / ZIP)
    return finish(build, previous != meta, offline, before, report)


def finish(build, installed, offline, before, report):
    # Count only new menu entries and folders skipped by this run.
    current = menu_entries()
    added = len(current - before)
    prefix = 'Skipped incomplete or different game at roms/goldentee/'
    skipped = len({line[len(prefix):].split('/', 1)[0] for line in report.splitlines() if line.startswith(prefix)})
    def games(n):
        return f'{n} Game' if n == 1 else f'{n} Games'

    progress('Updating game list', installed=build, new=sorted(current-before)[:40],
             list_title='Games added', empty='No new games added')
    refreshed = notify('/reloadgames') if added or installed else True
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
            with locked(games, 'Close the running GTee game and try again.'), tempfile.TemporaryDirectory(dir=CACHE, prefix='stage-') as folder:
                with progress_screen():
                    graphical = from_ports() or (bool(os.environ.get('DISPLAY')) and not os.environ.get('SSH_CONNECTION'))
                    message = update(Path(folder), scan_only=bool(sys.argv[1:]), graphical=graphical)
                if message is None:
                    return run_center(Path(folder))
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
