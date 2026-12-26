"""method 2: tables of floats (one row a frame). Every column is guessed from the rows before (or, one part of a turn, from its other three parts), only the miss is kept, split into byte planes, deflated in blocks that stand on their own."""
import numpy as np,struct,zlib
BLOCK=1<<20;VER=b"2"
def defl(b,l=9):
    best=None
    for st in(zlib.Z_DEFAULT_STRATEGY,zlib.Z_FILTERED):
        c=zlib.compressobj(l,zlib.DEFLATED,-15,9,st);o=c.compress(b)+c.flush()
        if best is None or len(o)<len(best):best=o
    return best
def layout(name,b):
    """-> bytes before the table, columns, rows, first column of every turn"""
    if b[:4]==b'EWAN':
        nf,nb=struct.unpack_from('<II',b,12);c=nb*7;h=len(b)-nf*c*4
        if nf<2 or h<24:return None
        off=24+36*nb+4+12*nb
        if off+nf*c*4>len(b):return None
        return off,c,nf,[7*i for i in range(nb)]
    if b[:4]==b'RPL2':
        nf,_,nt,no=struct.unpack_from('<IfII',b,4);return 36+80*no,nt*7,nf,[7*i+3 for i in range(nt)]
def guess4(t,q,j):
    o=[i for i in range(4) if i!=j];x=[t[:,q+i].astype('f8') for i in o];return np.sqrt(np.maximum(0.0,1.0-x[0]*x[0]-x[1]*x[1]-x[2]*x[2])).astype('<f4').view('<u4')
Z=lambda r:((r<<np.uint32(1))^(np.uint32(0)-(r>>np.uint32(31))))
def pred(u,m):
    r=u.copy()
    if m>=1:r[1:]-=u[:-1]
    if m>=2:r[2:]=u[2:]-np.uint32(2)*u[1:-1]+u[:-2]
    if m>=3:r[3:]=u[3:]-np.uint32(3)*u[2:-1]+np.uint32(3)*u[1:-2]-u[:-3]
    return r
def quat(t,q,j,u):
    g=guess4(t,q,j);s=u[:,q+j]&np.uint32(0x80000000);ps=np.r_[np.uint32(0),s[:-1]];return (u[:,q+j]^ps)-g          # sign as in the row before
def cost(r):
    z=Z(r);z=z[z>0];return float(np.log2(z.astype('f8')+1).sum())
def pack(name,b):
    L=layout(name,b)
    if not L:return None
    h,c,n,Q=L;u=np.frombuffer(b,'<u4',n*c,h).reshape(n,c);t=u.view('<f4');modes=np.zeros(c,'u1');rows=max(16,min(4096,BLOCK//(c*4)))
    for i in range(c):
        s=[cost(pred(u[:,i],m)) for m in range(4)];modes[i]=int(np.argmin(s))
    if np.isfinite(t).all():
        for q in Q:
            j=int(np.abs(t[:,q:q+4]).mean(0).argmax());r=quat(t,q,j,u)
            if cost(r)<cost(pred(u[:,q+j],modes[q+j])):modes[q+j]=16+j
    qa={q+j:q for q in Q for j in range(4) if modes[q+j]>=16}
    out=[]
    for a in range(0,n,rows):
        v=u[a:a+rows];k=len(v);R=np.zeros((c,k),'<u4')
        for i in range(c):R[i]=Z(quat(t[a:a+rows],qa[i],i-qa[i],v) if modes[i]>=16 else pred(v[:,i],modes[i]))
        B=R.view('u1').reshape(c,k,4);out.append(defl(np.concatenate([B[:,:,p].ravel() for p in(3,2,1,0)]).tobytes()))
    hd=defl(b[:h]+b[h+n*c*4:])
    return struct.pack('<6I',h,c,n,rows,len(out),len(hd))+modes.tobytes()+struct.pack('<%dI'%len(out),*map(len,out))+hd+b''.join(out)
