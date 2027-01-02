# Independent check of the lemmas in ChatGPT's linear-attainment proof (own code).
for b in range(2,12):
    P=3**(b-1); M=3*P
    Vp=[t for t in range(1,P) if t%3]
    # odd-lift: y = t or t+P whichever odd, then (3y+1)/2
    img=set()
    for t in Vp:
        y=t if t%2 else t+P
        img.add((3*y+1)//2)
    S={v for v in range(1,M) if v%9 in (2,8)}
    assert img==S and len(img)==len(Vp)          # exact image, injective
    # even-lift = multiplication by 2^{-1} mod M on [0,M)
    for t in range(0,M,max(1,M//2000)):
        y=t if t%2==0 else t+M
        assert y//2==(t*pow(2,-1,M))%M
    # four-shift cover: every unit v has j in 0..3 with 2^j v mod 9 in {2,8}
    for v in range(1,M):
        if v%3: assert any(((2**j)*v)%9 in (2,8) for j in range(4))
    # and exponent table
    tab={r:min(j for j in range(4) if ((2**j)*r)%9 in (2,8)) for r in (1,2,4,5,7,8)}
    print(f"b={b}: odd-lift image = S_b exactly (|S_b|={len(S)}), even-lift = x2^-1 mod {M}, four-shift cover OK, exponents {tab}")
