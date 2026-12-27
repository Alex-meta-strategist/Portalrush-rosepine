"""Lecture et écriture du format NBT (level.dat, régions, structures).

Pour écrire, le type compte : B octet, S court, I entier, L long, F flottant, D double, BA/IA/LA tableaux.
Un int nu devient I, un float nu devient D, un str une chaîne, une liste une liste, un dict un composé.
"""
import struct,gzip,zlib,io
class B(int):pass
class S(int):pass
class I(int):pass
class L(int):pass
class F(float):pass
class D(float):pass
class BA(list):pass
class IA(list):pass
class LA(list):pass
def _r(f,t):
    if t==1:return B(struct.unpack('>b',f.read(1))[0])
    if t==2:return S(struct.unpack('>h',f.read(2))[0])
    if t==3:return I(struct.unpack('>i',f.read(4))[0])
    if t==4:return L(struct.unpack('>q',f.read(8))[0])
    if t==5:return F(struct.unpack('>f',f.read(4))[0])
    if t==6:return D(struct.unpack('>d',f.read(8))[0])
    if t==7:
        n=struct.unpack('>i',f.read(4))[0];return BA(struct.unpack('>%db'%n,f.read(n)))
    if t==8:
        n=struct.unpack('>H',f.read(2))[0];return f.read(n).decode('utf8','replace')
    if t==9:
        et=f.read(1)[0];n=struct.unpack('>i',f.read(4))[0];return [_r(f,et) for _ in range(n)]
    if t==10:
        d={}
        while 1:
            tt=f.read(1)[0]
            if tt==0:return d
            n=struct.unpack('>H',f.read(2))[0];k=f.read(n).decode();d[k]=_r(f,tt)
    if t==11:
        n=struct.unpack('>i',f.read(4))[0];return IA(struct.unpack('>%di'%n,f.read(4*n)))
    if t==12:
        n=struct.unpack('>i',f.read(4))[0];return LA(struct.unpack('>%dq'%n,f.read(8*n)))
    raise ValueError(t)
def loads(b):
    if b[:2]==b'\x1f\x8b':b=gzip.decompress(b)
    f=io.BytesIO(b);t=f.read(1)[0];n=struct.unpack('>H',f.read(2))[0];f.read(n);return _r(f,t)
def _t(v):
    if isinstance(v,bool):return 1
    for c,t in((B,1),(S,2),(I,3),(L,4),(F,5),(D,6),(BA,7),(IA,11),(LA,12)):
        if isinstance(v,c):return t
    if isinstance(v,str):return 8
    if isinstance(v,dict):return 10
    if isinstance(v,(list,tuple)):return 9
    if isinstance(v,int):return 3
    if isinstance(v,float):return 6
    raise TypeError(type(v))
def _w(o,v,t):
    if t==1:o.append(struct.pack('>b',int(v)))
    elif t==2:o.append(struct.pack('>h',v))
    elif t==3:o.append(struct.pack('>i',v))
    elif t==4:o.append(struct.pack('>q',v))
    elif t==5:o.append(struct.pack('>f',v))
    elif t==6:o.append(struct.pack('>d',v))
    elif t==7:o.append(struct.pack('>i',len(v))+struct.pack('>%db'%len(v),*v))
    elif t==8:
        b=v.encode();o.append(struct.pack('>H',len(b))+b)
    elif t==9:
        et=_t(v[0]) if v else 0
        o.append(struct.pack('>bi',et,len(v)))
        for x in v:_w(o,x,et)
    elif t==10:
        for k,x in v.items():
            tt=_t(x);kb=k.encode();o.append(struct.pack('>bH',tt,len(kb))+kb);_w(o,x,tt)
        o.append(b'\0')
    elif t==11:o.append(struct.pack('>i',len(v))+struct.pack('>%di'%len(v),*v))
    elif t==12:o.append(struct.pack('>i',len(v))+struct.pack('>%dq'%len(v),*v))
def dumps(d,gz=True):
    o=[b'\x0a\0\0'];_w(o,d,10);b=b''.join(o);return gzip.compress(b,mtime=0) if gz else b
