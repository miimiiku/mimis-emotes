#!/usr/bin/env python3
"""repack.py <folder with pack.py> <content> <in.dll> <out.asi>: runs that version's own pack.py, but with zlib-ng.
The released files were packed with zlib-ng. Normal zlib makes a pack that works the same but has other bytes."""
import sys,os
from zlib_ng import zlib_ng
sys.modules['zlib']=zlib_ng                      # pack.py and filt.py say "import zlib" and get this one
sys.path.insert(0,os.path.abspath(sys.argv[1]))
import pack
if __name__=='__main__':
    if len(sys.argv)!=5:sys.exit(__doc__)
    pack.CACHE=os.path.join(os.path.dirname(os.path.abspath(sys.argv[4])),'tmp','cache')   # a fresh one every run, nothing old can slip in
    pack.main(*sys.argv[2:5])
