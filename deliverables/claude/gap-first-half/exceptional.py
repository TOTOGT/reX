# Slope classes NOT covered by (attainment + transfer lemma) at k=d+c+1, and the number of zero positions their lifted itineraries have.
kc={1:2,2:6,3:9,4:11,5:14,6:16,7:18,8:20,9:22,10:25,11:27,12:29}   # first full attainment, recursion, b<=12
meas={4:9,5:13,6:22,7:39,8:71,9:136,10:264,11:521,12:1034,13:2058}
for m in range(4,18):
    M=2**m; d=2**(m-2); c=1
    while 3**c<2*M: c+=1
    a=kc[c]; k=d+c+1
    low=[s for s in range(0,c) if not (s+d<=k-a+c)]          # need B=s+d, depth a+B-c <= k
    top=[s for s in range(c,d) if not (s<=k-a+c)]            # need B=s
    zl=[k-(s+d) for s in low]; zt=[k-s for s in top]
    print(f"m={m} c={c} a={a} k=d+c+1={k}: exceptional low {len(low)} (zeros {min(zl) if zl else '-'}..{max(zl) if zl else '-'}), top {len(top)} (zeros {min(zt) if zt else '-'}..{max(zt) if zt else '-'}), total {len(low)+len(top)}; measured k*={meas.get(m,'-')}")
