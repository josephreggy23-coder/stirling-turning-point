"""Numerical check of the predicted tip and Airy correction (needs python-flint, numpy, mpmath)."""
import numpy as np
from math import comb
def polys(r,N,cyc):
    """Return n -> exact integer coefficients [T(n+(r-1)k, k) for k = 0..n].

    T(m,k) counts permutations (cyc true) or set partitions (cyc false) of [m] into k
    cycles or blocks of size >= r: T(m+1,k) = a*T(m,k) + C(m,r-1)*w*T(m+1-r,k-1),
    with a=m, w=(r-1)! for cycles and a=k, w=1 for subsets.
    """
    M=N*r+5; K=N; T=[[0]*(K+2) for _ in range(M+1)]; T[0][0]=1
    f=1
    for i in range(2,r): f*=i
    for m in range(M):
        for k in range(0,min(K,(m+1)//r)+1):
            v=(m if cyc else k)*T[m][k]
            if k and m+1>=r: v+=comb(m,r-1)*(f if cyc else 1)*T[m+1-r][k-1]
            T[m+1][k]=v
    return lambda n:[T[n+(r-1)*k][k] if n+(r-1)*k<=M else 0 for k in range(n+1)]
N=1600
# only follow the first zero: Newton from the Airy prediction, exact integer coefficients
P=polys(3,N,1); rows=[]
for n in (100,200,400,800,1600):
    c=P(n); c=c[next(i for i,v in enumerate(c) if v):]
    from flint import acb_poly,acb,ctx
    ctx.prec=int(8*n)+400; p=acb_poly([acb(v) for v in c]); d=p.derivative()
    z=acb((-.476/n**(2/3)-.1/n)/n,(.27188+.275/n**(2/3)-.2/n)/n)
    for _ in range(40): z=(z-p(z)/d(z)); z=acb(z.real.mid(),z.imag.mid())
    a,b=float(z.real.mid())*n,float(z.imag.mid())*n
    rows.append((n,a*n**(2/3),(b-.27188287034)*n**(2/3))); print(n,a,b,'scaled',rows[-1][1:],flush=True)
for i in (1,2): print('extrapolated',np.polyfit([r[0]**(-1/3) for r in rows],[r[i] for r in rows],2)[-1])
