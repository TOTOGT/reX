# General rank saturation of the real cut matrix (compiled)

CutFolded.rank_cutMat_eventually: for every m >= 2 there is k0 with rank (cutMat k m) = (4^m+20)/6 for all k >= k0 (real rank).

Chain, all compiled without sorry: U7Keys.key_occurs (every key occurs at some level) -> per-key persistence (r -> 2r) -> finite supremum over the ordL m * 2^m keys gives Full k0 m (Full_mono) -> CutFolded.rank_cutMat_of_full_le (CutMatPersist, via CutMatSharp and Sharp.sharp_eq). Previously this was known only for m = 2..8 from explicit witnesses; now for every m. Standard axioms only.

Not claimed: any bound on k0 (the existence is non-constructive in this file; the U7 construction gives a doubly exponential bound but it is not extracted), the true growth of k0 (data: 6, 8, 9, 13, 22, 39, 71 for coverage at m = 2..8; rank saturation threshold equals coverage threshold at m = 2..5 and 8, and differs at m = 6, 7).
