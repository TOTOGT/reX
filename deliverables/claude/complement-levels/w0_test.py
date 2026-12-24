import sys
from onezero_cover import *
def E1set(m):
    M=1<<m; d=M>>2; c=1
    while 3**c<2*M: c+=1
    n=d+c; o=n-1; inv3o=pow(3,-o,1<<n); mask=(1<<n)-1
    pre=[0]*(n+1)
    for i in range(n): pre[i+1]=pre[i]+(3**(n-2-i)*(1<<i) if n-2-i>=0 else 0)
    suf=[0]*(n+2)
    for i in range(n-1,-1,-1): suf[i]=suf[i+1]+3**(n-1-i)*(1<<i)
    E={}
    for j in range(n):
        cj=pre[j]+suf[j+1]; s=(-cj*inv3o)&mask
        x=(3**o*s+cj)>>n
        E.setdefault(x%M,[]).append(j)
    return M,c,n,E
def main():
  for m in range(int(sys.argv[1]),int(sys.argv[2])+1):
      M,c,n,E=E1set(m)
      w0=3*((M-1)//3)
      P=3**(c-1)
      print(m,"M",M,"c",c,"n",n,"P/M=%.4f"%(P/M),"w0",w0,"w0 in E1:",w0 in E, "j:",E.get(w0),"-1 in E1:",(M-1) in E, "0 in E1:",0 in E,flush=True)

if __name__=='__main__': main()
