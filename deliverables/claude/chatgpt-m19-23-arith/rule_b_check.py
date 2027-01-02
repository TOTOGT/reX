# Arithmetic-only check: k*(m) = 2^(m-2) + c + 1, c = least c with 3^c >= 2*2^m, vs thresholds in ChatGPT checkpoints m19..m23
claimed={19:131086,20:262159,21:524303,22:1048592,23:2097169}
for m,v in claimed.items():
    c=0
    while 3**c<2*2**m: c+=1
    print(m,2**(m-2)+c+1,v,"OK" if 2**(m-2)+c+1==v else "DIFF")
