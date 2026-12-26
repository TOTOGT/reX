# Bridge to piLaw and Mmax (status: compiled)
`PiLawBridge.lean` imports ShortcutSelection (this directory, compiled as a module) and RamanujanJordan.RateSandwich from the public repository TOTOGT/Collatz-Spectral-Geometry at commit a51b94a (olean build of that repository). Results, axioms propext/Classical.choice/Quot.sound, no sorry:
- `block_tv_piLaw`: block_tv with pi = piLaw a, h = half a. The branch maps agree with A and B of CollatzTower by `rfl`, so the earlier "agreement by inspection" caveat is now closed by a compiled check.
- `window_residue_freq_le`: the frequency of any residue z mod 3^a among T^n x over a window of 2^n consecutive integers is at most Mmax a + 2^-n * sum_{j<a} C(n,j).
- `window_residue_freq_le'`: combined with the public bound Mmax(a+2) <= (22/63)(11/21)^a.
Not done: the 1.497 enclosure. A search of the public repository finds no definition or statement of it; it lives in the private workspace, together with the sharper rate results. Linking it needs those definitions in a public file, which is withheld here.
Scope: statements about window averages mod 3^a. No claim about individual trajectories.
