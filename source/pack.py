#!/usr/bin/env python3
"""pack.py <folder> <in.dll> <out.asi>: puts every file of the folder behind the DLL. Folder: anims/ sounds/ models/ props3d/ ui/ customanim/ emotes.txt models.txt credits.txt."""
import sys,os,struct,zlib,hashlib;sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import filt
from concurrent.futures import ProcessPoolExecutor
CACHE=os.path.join(os.path.dirname(os.path.abspath(__file__)),'tmp','cache')
def one(a):
    n,p=a;b=open(p,'rb').read()
    if n.startswith('sounds/'):return n,0,b,len(b),zlib.crc32(b)
    k=os.path.join(CACHE,hashlib.sha1(b+filt.VER).hexdigest())
    if os.path.exists(k):c=open(k,'rb').read();return n,c[0],c[1:],len(b),zlib.crc32(b)
    m,z=1,filt.defl(b);f=filt.pack(n,b)
    if f and len(f)<len(z):m,z=2,f
    if len(z)>=len(b):m,z=0,b
    open(k+str(os.getpid()),'wb').write(bytes([m])+z);os.replace(k+str(os.getpid()),k);return n,m,z,len(b),zlib.crc32(b)
def main(folder,dll,out):
    os.makedirs(CACHE,exist_ok=True);L=[]
    for d,_,fs in os.walk(folder):
        for f in fs:p=os.path.join(d,f);L.append((os.path.relpath(p,folder).replace(os.sep,'/').lower(),p))
    L.sort();assert len({n for n,_ in L})==len(L);D=open(dll,'rb').read()
    if D[-32:-24]==b'MIMIPAK1':sys.exit('in.dll already has a pack: give the bare DLL')
    ix=b'';S={};seen={};count=0
    with open(out,'wb') as o,ProcessPoolExecutor(2) as ex:
        o.write(D);o.write(bytes(-len(D)%16));at=o.tell()
        for n,m,z,raw,crc in ex.map(one,L):
            h=(crc,raw,hashlib.sha1(z).digest())
            if h in seen:w=seen[h]
            else:w=at;seen[h]=w;o.write(z);at+=len(z)
            e=n.encode();ix+=struct.pack('<H',len(e))+e+struct.pack('<BQIII',m,w,len(z),raw,crc);count+=1;k=n.split('/')[0] if '/' in n else 'texts';q=S.setdefault(k,[0,0,0]);q[0]+=1;q[1]+=raw;q[2]+=len(z)
        o.write(ix);o.write(struct.pack('<8sQIIII',b'MIMIPAK1',at,len(ix),count,zlib.crc32(ix),0))
    for k,(c,r,z) in S.items():print('%-11s %4d files %9.2f MB -> %7.2f MB'%(k,c,r/1e6,z/1e6))
    print(out,os.path.getsize(out),'bytes,',count,'files')
if __name__=='__main__':main(*sys.argv[1:4])
