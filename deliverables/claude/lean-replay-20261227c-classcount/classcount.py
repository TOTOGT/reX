# Independent recount of the two decide-kernel cardinalities in Label8.lean / Label9.lean (plain Python, no Lean).
# Label8: pair classes t mod 2048 such that both t and t+2048 are residues mod 4096 of some v<6587, 3 not dividing v.
S8={v%4096 for v in range(1,6587) if v%3}
c8=sum(1 for t in range(2048) if t in S8 and t+2048 in S8)
# Label9: same with modulus 8192 and t mod 4096.
S9={v%8192 for v in range(1,6587) if v%3}
c9=sum(1 for t in range(4096) if t in S9 and t+4096 in S9)
print("label8 classes",c8,"(Lean b8Classes_card = 1513); 1513+521 =",c8+521,"< 2048:",c8+521<2048)
print("label9 classes",c9,"(Lean b9Classes_card = 830); 830+1033 =",c9+1033,"< 4096:",c9+1033<4096)
# literal transcription of the Lean predicates
ok8=lambda u:(u%3!=0) or (u+4096<6587 and (u+4096)%3!=0)
ok9=lambda u:(u<6587 and u%3!=0) or (u+8192<6587 and (u+8192)%3!=0)
print("literal okRes8:",sum(1 for t in range(2048) if ok8(t) and ok8(t+2048)),"literal okRes9:",sum(1 for t in range(4096) if ok9(t) and ok9(t+4096)))
