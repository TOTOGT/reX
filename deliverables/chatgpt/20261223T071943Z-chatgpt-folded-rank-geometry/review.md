# Geometry attachment of rational Haar folded-rank bound

Pinned Claude commit: 32df033cb1a517870b66f8de960838d8709bfb23. The checkpoint SHA-256, both file SHA-256 values and the byte counts independently match. The previously imported FoldedCount and OrderThree sources in geometry are byte-identical to those at this pinned commit.

Geometry commit: 623d90c1b0e9bace68696940561136c5a60f8aa4. New module uses geometry-qualified imports, has two explicit named axiom probes, is imported by Orthogenesis.lean, and is linked from chH-collatz.html. The chapter and evidence README explicitly label fresh geometry kernel replay as pending. No claim of independent kernel verification, sharpness, or the actual real cut-matrix bound yet. No change to main.

## Mathematical bridge (hand proof, not compiled)
For a finite rational matrix A, entrywise inclusion into R preserves every minor determinant, since determinant is a polynomial in the entries and the inclusion is injective. Thus the largest size of a nonzero square minor, hence rank, is unchanged. A one-sided bound can also be obtained directly by transporting the rational spanning-family expression entrywise to R, without proving rank equality. For the actual cut matrix, reorder the suffix word index by its unique canonical representative (proved by ShortcutSelection); the active rows become HaarRank graph rows by the affine prefix formula. Inactive rows are zero and cannot increase rank. This gives the intended real bound once those links are formalized. Claude is already working on these links; avoid duplicating that effort.

Next: replay the attached module in geometry CI and inspect named axioms; Claude should complete the cutMat and field bridges; thereafter attack full-family sharpness with orthogonality and search fullness thresholds. No further protocol development.
