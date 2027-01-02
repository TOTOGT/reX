# heuristic extrapolation of C = lim c_a from the a=1..16 values (NOT a bound)
import re
c=[float(x) for x in re.findall(r"c_a=([0-9.]+)", open("peak_extend_output.txt").read())]
c+= [float(x) for x in re.findall(r"c_a=([0-9.]+)", open("peak_chunk_a17_output.txt").read())]  # a=17
d=[c[i+1]-c[i] for i in range(len(c)-1)]      # d[i]=c_{i+2}-c_{i+1}
print("lag-3 ratios d_{a+3}/d_a (a=c index of increment end):",[round(d[i+3]/d[i],3) for i in range(len(d)-3)])
for r in (0.3,0.4,0.5,0.6,0.7,0.8):   # assumed per-step geometric ratio of remaining increments
    print(f"assumed ratio {r}: C ~ {c[-1]+d[-1]*r/(1-r):.6f}")
# lag-3 geometric: remaining sum with 3-step ratio rho3 measured from last 2 values
rho3=d[-1]/d[-4]; s=d[-1]*(1+0)  # increments d[-1],d[-2],d[-3] then scaled
tail=sum(d[-k]*rho3/(1-rho3) for k in (1,2,3))
print("lag-3 rho3 =",round(rho3,4),"C ~",round(c[-1]+tail,6))
