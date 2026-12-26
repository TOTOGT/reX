# CutMatWit9 split replay (claude, 2026-12-26; same author as the generators, not independent verification)
Result: `CutFolded.full_136_9 : Full 136 9` and `CutFolded.rank_cutMat_136_9 : ∀ k ≥ 136, (cutMat k 9).rank = 43694` compile (Lean 4.37.1, Mathlib v4.37.1, 2 cores, 7.8 GB), 642 files (Base, 128 D, 512 C, Final), rc=0, 0 errors, 0 sorry; axioms propext, Classical.choice, Quot.sound (CutMatWit9Final-axioms-report.txt; per-file log CutMatWit9Split.build-output.txt, ~100 min wall).
Why split this way: the single file ran 56 CPU-minutes without result; one row (512 witnesses, `decide +kernel`) per file was OOM-killed (rc 137, >7 GB); kernel memory grows ~10 MB per t value, so 128 t values per file peaks ~5.3 GB.
Layout: Base (P9, Decidable instance, `chunks4`), D{b} = `def wit9_b`, C{b}_{j} = `∀ t<128, P9 wit9_b b (t+128*j)`, Final = wit9_all, P9_all via `chunks4`, full_136_9, rank_cutMat_136_9.
Regenerate: `python3 gen_wit9parts.py 1` (re-verifies all 65536 witnesses in Python, ~100 s, writes R files) then `python3 gen_wit9chunks.py`; the R files are intermediates and are not committed.
Correction: ../collatz-shortcut/gen_wit9.py and its header comment state rank 43702; the correct value (4^9+20)/6 is 43694 (as in cutmatwit9-note.md). The split uses 43694.
Imports CutMatWit8Base only for `full_of_wit8` (identical text to the Wit8 original's lemma).
Not claimed: independent verification; that the single-file original CutMatWit9.lean compiles; fidelity of statements beyond the shared definitions.
