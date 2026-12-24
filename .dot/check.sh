#!/usr/bin/env bash
# Run from the repository root.
set -e
head -c 8 lieri-payload.tar.gz.enc | grep -q "^Salted__"
if git ls-files | grep -Ei "\.(blend[0-9]*|png|jpe?g|webp|gif|bmp|tiff?|exr|hdr|psd|glb|gltf|fbx|obj|mtl|stl|ply|usd[acz]?|abc|mp4|mov|mkv|webm|wav|mp3|zip|7z|rar|tar|gz|tgz|xz|zst|html|pem|key)$|key$"; then echo "a plaintext asset or key file is tracked" >&2; exit 1; fi
python3 - <<'E'
import pathlib, re, subprocess, textwrap
n = 0
for f in pathlib.Path('.github/workflows').glob('*.yml'):
    lines = f.read_text().split('\n')
    for i, l in enumerate(lines):
        m = re.match(r'(\s*)(?:- )?run: \|', l)
        if not m: continue
        body = []
        for x in lines[i + 1:]:
            if x.strip() and len(x) - len(x.lstrip()) <= len(m[1]): break
            body.append(x)
        script = re.sub(r'\$\{\{.*?\}\}', 'X', textwrap.dedent('\n'.join(body)))
        subprocess.run(['bash', '-n'], input=script, text=True, check=True); n += 1
assert n, 'no run blocks found'
print(n, 'workflow shell blocks parse')
E
