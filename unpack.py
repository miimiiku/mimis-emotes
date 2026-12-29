#!/usr/bin/env python3
"""unpack.py <mimis-emotes.asi> <folder> <out.dll>: takes a released file apart again (the other way round of source/pack.py).
Writes every packed file to the folder and the bare DLL next to it. Every file's checksum is checked."""
import sys,os,struct,zlib
import numpy as np
def inflate(z,size=None):
    d=zlib.decompressobj(-15);r=d.decompress(z)+d.flush()
    if not d.eof or d.unused_data or (size is not None and len(r)!=size):sys.exit('broken deflate data')
    return r
def table(z,raw):
    """method 2, tables of floats: see source/filt.py"""
    h,c,n,step,nb,nh=struct.unpack_from('<6I',z);at=24;modes=z[at:at+c];at+=c
    sizes=struct.unpack_from('<%dI'%nb,z,at);at+=4*nb
    ends=inflate(z[at:at+nh],raw-n*c*4);at+=nh;parts=[]
    for i,size in enumerate(sizes):
        k=min(step,n-i*step);p=np.frombuffer(inflate(z[at:at+size],c*k*4),'u1').reshape(4,c,k).astype('<u4');at+=size
        v=p[0]<<24|p[1]<<16|p[2]<<8|p[3];v=(v>>1)^(0-(v&1)).astype('<u4')                              # the misses, one row a column
        for j in range(c):
            if modes[j]<4:
                for a in range(modes[j]-1,-1,-1):v[j,a:]=np.cumsum(v[j,a:],dtype='<u4')
        f=v.view('<f4')
        for j in range(c):
            if modes[j]>=16:                                                                            # one part of a turn, from the other three
                q=j-modes[j]%4;x=[f[o].astype('f8') for o in range(q,q+4) if o!=j]
                g=np.sqrt(np.maximum(0.0,1.0-x[0]*x[0]-x[1]*x[1]-x[2]*x[2])).astype('<f4').view('<u4')
                t=v[j]+g;s=np.bitwise_xor.accumulate(t&np.uint32(0x80000000));t[1:]^=s[:-1];v[j]=t
        parts.append(v.T.astype('<u4').tobytes())
    if at!=len(z):sys.exit('broken table')
    return ends[:h]+b''.join(parts)+ends[h:]
def index(f):
    f.seek(-32,2);end=f.tell();magic,at,size,count,crc,_=struct.unpack('<8sQIIII',f.read(32))
    if magic!=b'MIMIPAK1':sys.exit('no pack in this file')
    f.seek(at);ix=f.read(size)
    if zlib.crc32(ix)!=crc or at+size!=end:sys.exit('the list of files is broken')
    o=0;L=[]
    for _ in range(count):
        n,=struct.unpack_from('<H',ix,o);name=ix[o+2:o+2+n].decode();o+=2+n;L.append((name,)+struct.unpack_from('<BQIII',ix,o));o+=21
    if o!=size:sys.exit('the list of files is broken')
    return L
def dllsize(b):
    pe,=struct.unpack_from('<I',b,60);n,=struct.unpack_from('<H',b,pe+6);opt,=struct.unpack_from('<H',b,pe+20)
    return max(sum(struct.unpack_from('<II',b,pe+24+opt+40*i+16)) for i in range(n))
def main(asi,folder,dll):
    with open(asi,'rb') as f:
        L=index(f);first=min(e[2] for e in L);f.seek(0);d=f.read(first);n=dllsize(d)
        if any(d[n:]) or first!=(n+15)//16*16:sys.exit('something else sits between the DLL and the files')
        open(dll,'wb').write(d[:n])
        for i,(name,method,at,size,raw,crc) in enumerate(L):
            p=os.path.normpath(os.path.join(folder,name))
            if not p.startswith(os.path.normpath(folder)+os.sep):sys.exit('bad name: '+name)
            f.seek(at);z=f.read(size);b=z if method==0 else inflate(z,raw) if method==1 else table(z,raw)
            if len(b)!=raw or zlib.crc32(b)!=crc:sys.exit('checksum is wrong: '+name)
            os.makedirs(os.path.dirname(p),exist_ok=True);open(p,'wb').write(b)
            if i%50==49 or i+1==len(L):print('unpacked %d/%d'%(i+1,len(L)),flush=True)
if __name__=='__main__':
    if len(sys.argv)!=4:sys.exit(__doc__)
    main(*sys.argv[1:4])
