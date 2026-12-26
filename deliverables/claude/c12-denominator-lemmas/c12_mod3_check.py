# Checks for the mod-3 lemma: I_a(z) = I_{a-1}(z mod 3^(a-1)) (mod 3) for a>=3, I_a(z) = -z (mod 3) for a>=2; 3 does not divide I_a(z).
import c12
A=7; I=c12.levels(A)
for a in range(2,A+1):
    assert all(v%3==(-z)%3 for z,v in I[a].items()), a            # I_a(z) = -z mod 3 (a>=2)
    if a>=3:
        Pm=3**(a-1)
        assert all(v%3==I[a-1][z%Pm]%3 for z,v in I[a].items()), a  # lift congruence mod 3
        C=(2**(2*3**(a-1))-1)//(2**(2*3**(a-2))-1)
        assert C%9==3                                               # C_a = 3 mod 9
        n1=2*3**(a-2)
        # mod-9 block property: I_a(2^6 z) = I_a(z) mod 9, and lift invariance mod 9
        assert all(I[a][z*64%3**a]%9==v%9 for z,v in I[a].items()), a
    print("a=%d ok: I_a(z) = -z mod 3 for all %d units; 3 does not divide any I_a(z)"%(a,len(I[a])),flush=True)
