# numeric sanity of EndpointC.endpoint_with_C (the Lean theorem is the proof; this checks the model of the C++ conventions)
import random
random.seed(1)
bad=tot=0
for (k,m) in [(10,4),(13,5),(17,6),(23,7)]:
    N=k+m; M=1<<m
    for _ in range(300):
        x=random.randrange(1<<k)
        w=[];y=x
        for _ in range(k):
            if y&1: w.append(True); y=(3*y+1)//2
            else: w.append(False); y//=2
        B=sum(w); inv=pow(pow(3,B),-1,1<<N)
        C=(1-(inv<<k))%(1<<N)
        A=lambda j:(pow(2,j,1<<N)*pow(pow(3,j),-1,1<<N))%(1<<N)
        S=0;h=0
        for i,c in enumerate(w):
            if not c: S+=3**h*A(i); h+=1
        q=-(-(C+S)//(1<<k))
        tot+=1; bad+= ((pow(3,B,M)*q-y)%M!=0)
print("checked",tot,"mismatches",bad)
