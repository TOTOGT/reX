#!/usr/bin/env python3
"""Exact affine-prefix non-descent thresholds for shortcut Collatz, no termination assumption."""
from collections import Counter

# (residue modulo 2^j, affine multiplier, affine offset, minimum upper bound or None)
def extend(states,j):
    q=1<<j
    out=[]
    for r,b,a,cap in states:
        for x in (r,r+q):
            assert (b*x+a)%q==0
            odd=((b*x+a)//q)&1
            B,A=(3*b,3*a+q) if odd else (b,a)
            if B<2*q:
                t=A//(2*q-B)
                C=t if cap is None else min(cap,t)
            else:
                C=cap
            out.append((x,B,A,C))
    return out

def direct(x,k):
    y=x
    for _ in range(k):
        y=(3*y+1)//2 if y&1 else y//2
        if y<x:return False
    return True

def count(states,k):
    q=1<<k
    exceptional=0; maximum=0; witness=None; capmax=0
    for r,b,a,cap in states:
        if cap is None:continue
        capmax=max(capmax,cap)
        first=r or q
        if cap<first:continue
        count=(cap-first)//q+1
        last=first+(count-1)*q
        exceptional+=count
        if last>maximum: maximum,witness=last,r
        assert direct(first,k) and direct(last,k)
        assert not direct(last+q,k)
    return sum(cap is None for _,_,_,cap in states),exceptional,maximum,capmax,witness

def main():
    states=[(0,1,0,None)]
    cases=0
    print("k F_count exceptional_count exceptional_max formal_cap_max")
    for k in range(1,21):
        states=extend(states,k-1)
        q=1<<k
        assert len(states)==q
        caps={r:cap for r,b,a,cap in states}
        assert len(caps)==q
        F,E,X,C,w=count(states,k)
        if X:assert direct(X,k)
        # Independently iterate each small start, plus one complete residue period above all caps.
        limit=min(8192,max(2*q,C+q))
        for x in range(1,limit+1):
            cap=caps[x%q]
            assert direct(x,k)==(cap is None or x<=cap),(k,x,cap)
            cases+=1
        base=(C//q+1)*q
        direct_count=0
        for i in range(q):
            nd=direct(base+i,k)
            assert nd==(caps[i] is None),(k,base+i,caps[i])
            direct_count+=nd
        assert direct_count==F
        cases+=q
        print(k,F,E,X,C)
    print("direct comparison cases",cases,"all passed")
    # Negative control: suppress the additive exceptional starts.
    # Use the first observed actual exception, rather than preselecting a possibly wrong witness.
    st=[(0,1,0,None)]
    for k in range(1,21):
        st=extend(st,k-1)
        q=1<<k
        _,E,X,_,_=count(st,k)
        if E:
            assert direct(X,k)  # x lies in a finite exceptional residue
            assert next(cap for r,_,_,cap in st if r==X%q) is not None
            print("negative control to multiplicative-only model: k",k,"start",X)
            break
    else: raise AssertionError("no exception found")
if __name__=="__main__":main()
