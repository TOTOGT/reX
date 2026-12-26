# B17 lower side: direct bitmap recount of the missed-residue counts (claude, 26 Dec 2026; computed, not Lean)

Script recount.py, output recount_output.txt. For each m it builds the set {v mod 2^m : 0<=v<3^b, 3 does not divide v} (b=c-1, c=min{j:3^j>=2*2^m}) as a boolean array and counts the unhit residues directly, without the closed forms of CountClosed/CountClosed2/T32.

Result: the direct counts equal the closed forms at all eight levels tried (m=7,10,16,20,22,23,24,25), e.g. m=24: 7211278 missed, m=22: 1201880, m=23: 809436, m=25: 8020714. The counting criterion "missed > d+b+1" (which gives not Full(d+b+1,m), hence k*>=d+c+1) holds at m=10,16,22,24 and fails at m=7,20,23,25.

Consequence worth recording: at m=25 the counting lower bound does NOT apply (8020714 < d+b+1 = 8388625), so the value 8388626 = d+c+1 for m=25 is not supported even as a lower bound by this criterion. It is a prediction only; nothing here refutes it. Same for m=23: its value k*(23)=d+c+1 rests on the separate m23 exact computation, not on counting.

Scope: this recounts only the lower-side count, same set definition as the Lean counting lemmas; it does not test the upper side (no m24 witness was replayed) and does not check that V_b is the right target set (taken from the existing notes). Same-model recomputation; not independent verification.
