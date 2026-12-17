"""Builds the release ZIP for CurseForge locally (the GitHub workflow uses the BigWigs packager instead).

Usage: python -I tools/build_release.py "<addon folder>"
Result: <addon folder>/dev/dist/SpellRankUp-<version>.zip containing the folder SpellRankUp/.
Includes only what the .toc loads, plus LICENSE.md, README.md and CHANGELOG.md.
Aborts if words from dev/private.txt (personal names, paths) appear in the files.
"""
import os, re, sys, zipfile

A = sys.argv[1]
NAME = 'SpellRankUp'
toc = open(os.path.join(A, NAME + '.toc'), encoding='utf8').read()
version = re.search(r'^## Version:\s*(\S+)', toc, re.M).group(1)
if version.startswith('@'):  # placeholder for the packager: locally use the version from the latest Git tag
    import subprocess
    try:
        version = subprocess.run(['git', '-C', A, 'describe', '--tags', '--always'], capture_output=True, text=True, check=True).stdout.strip()
    except Exception:
        version = 'dev'
    toc = toc.replace('@project-version@', version)
files = [l.strip() for l in toc.splitlines() if l.strip() and not l.startswith('#')]
EXTRA = ['LICENSE.md', 'README.md', 'CHANGELOG.md'] + sorted(
    'Media/' + f for f in (os.listdir(os.path.join(A, 'Media')) if os.path.isdir(os.path.join(A, 'Media')) else []))

# Safeguard: no personal data or development files in the package
words = ['AppData', 'scratchpad', 'WTF/Account', 'WTF\\\\Account']
private_list = os.path.join(A, 'dev', 'private.txt')
if os.path.isfile(private_list):
    words += [w.strip() for w in open(private_list, encoding='utf8') if w.strip()]
private = re.compile('|'.join(re.escape(w) for w in words), re.I)
problems = []
for f in files + EXTRA:
    path = os.path.join(A, f)
    if not os.path.isfile(path): problems.append('missing: ' + f)
    elif not f.startswith('Media/') and private.search(open(path, encoding='utf8').read()): problems.append('private data in ' + f)
if problems:
    sys.exit('Aborted:\n  ' + '\n  '.join(problems))

out_dir = os.path.join(A, 'dev', 'dist')
os.makedirs(out_dir, exist_ok=True)
out = os.path.join(out_dir, f'{NAME}-{version}.zip')
with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
    z.writestr(f'{NAME}/{NAME}.toc', toc)
    for f in files + EXTRA:
        z.write(os.path.join(A, f), f'{NAME}/{f}')
with zipfile.ZipFile(out) as z:
    for i in z.infolist(): print(f'{i.file_size:>9}  {i.filename}')
print('\n' + out, os.path.getsize(out), 'Bytes')
