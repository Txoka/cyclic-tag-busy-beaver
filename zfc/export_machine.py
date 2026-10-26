#!/usr/bin/env python3
"""Expand the conditional ZFC witness. Its compiler correctness remains an external dependency."""
import gzip,hashlib,json
from pathlib import Path
root=Path(__file__).resolve().parent
data=json.loads((root/'reduced_tag.json').read_text());width=2304
blocks=['0'*i+'1'+'0'*(width-i-1) for i in range(width)]
encode=lambda w:''.join(blocks[x] for x in w)
w=encode(data['initial']);p=[encode(rhs) for rhs in data['productions'][:width]]+['']*(3*width)
assert len(w)==18432 and len(p)==9216 and sum(map(len,p))==36175104
assert len(w)+len(p)+sum(map(len,p))==36202752
out={'size':36202752,'W':w,'P':p,'initial_phase':0,'halt':'empty queue','source_tm_sha256':hashlib.sha256((root/'k215.tm').read_bytes()).hexdigest(),'proof_status':'conditional: end-to-end compiler halting preservation is not yet Lean formalized'}
raw=json.dumps(out,separators=(',',':')).encode();path=root/'ct_zfc_machine.json.gz';path.write_bytes(gzip.compress(raw,mtime=0))
print(json.dumps({'path':str(path),'compressed_bytes':path.stat().st_size,'uncompressed_sha256':hashlib.sha256(raw).hexdigest(),'size':36202752}))
