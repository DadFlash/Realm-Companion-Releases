"""Reassemble exact CI-verified player ZIP bytes from previously public downloads."""
import hashlib,json
from pathlib import Path
from zipfile import ZipFile
import sys
ROOT=Path(__file__).resolve().parent
BASE=Path(sys.argv[1]).resolve()
OUT=Path(sys.argv[2]).resolve()
sha=lambda b:hashlib.sha256(b).hexdigest()
OUT.mkdir(parents=True,exist_ok=True)
with ZipFile(ROOT/'verified-package-delta.zip') as delta:
    manifest=json.loads(delta.read('manifest.json'))
    assert len(manifest)==6
    for name,meta in manifest.items():
        assert Path(name).name==name and Path(meta['base']).name==meta['base']
        old=(BASE/meta['base']).read_bytes()
        with ZipFile(BASE/meta['base']) as z:
            infos=z.infolist()
            oldmembers={info.filename:old[info.header_offset:infos[i+1].header_offset if i+1<len(infos) else z.start_dir] for i,info in enumerate(infos)}
        pieces=[]
        for member,key in meta['members']:
            path='chunks/'+key
            chunk=delta.read(path) if path in delta.namelist() else oldmembers.get(member,b'')
            if sha(chunk)!=key:raise ValueError(f'Missing or different prior package byte segment: {member}')
            pieces.append(chunk)
        pieces.append(delta.read('chunks/'+meta['tail']))
        new=b''.join(pieces)
        if sha(new)!=meta['sha256']:raise ValueError('CI hash mismatch: '+name)
        (OUT/name).write_bytes(new)
        with ZipFile(OUT/name) as z:
            if z.testzip():raise ValueError('Corrupt ZIP: '+name)
        print('CI bytes verified:',name,flush=True)
(OUT/'SHA256SUMS.txt').write_bytes((ROOT/'SHA256SUMS.txt').read_bytes())
