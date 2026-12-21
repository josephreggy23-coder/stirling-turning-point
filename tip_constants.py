"""Print the closed-form turning point and its Airy correction constants (needs mpmath)."""
from mpmath import *
mp.dps=20
th=findroot(lambda t:tan(t/2)*(3+cos(t))/2-t,1.97); w=expj(-th); y=1-w
print('theta',th,'tip',1/(4*sin(th)))
F=lambda u:(1-u)/u**2*(u-2*(1-u)/u**2*(-log(1-u)-u-u*u/2)); print('F(y*)',chop(F(y)),"F'",chop(diff(F,y),1e-8))
xi=lambda u:(1-u)/u**2; X=F(y); k=diff(xi,y)/xi(y)/X; F2=diff(F,y,2)
d3=-(airyaizero(1)**3)*-1*-1*F2/(2*k*k)   # delta^3 * n^2
for j in range(3): d=root(-(-airyaizero(1))**3*F2/(2*k*k),3,j); print('airy branch',nstr(d,8))
