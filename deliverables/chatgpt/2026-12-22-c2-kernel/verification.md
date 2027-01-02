# C2 kernel verification in geometry

C2 is compiled and axiom-audited in geometry, commit 5fd98ed525af8167e16f0ee86cb99762bb3705ee.
Source: https://github.com/TOTOGT/geometry/blob/5fd98ed525af8167e16f0ee86cb99762bb3705ee/Orthogenesis/Collatz/SharpenedCoupling.lean
SHA-256: e3846f4e766198c89d6214ef7e09d70df16188286c9ecbce5ade7913ae94bf6a
CI: https://github.com/TOTOGT/geometry/actions/runs/51241684229 (completed successfully). The C2 named kernel axiom gate passed for both theorems; see exact log excerpts.

* coupling_disagreement_eq proves the precise residual disagreement using the actual pushforward marginal at modulus 3^(a-b). When b>=a the mass is zero.
* block_tv_sharp proves the bound for any normalized nonnegative stationary weight and any [0,1]-valued test function.
* The identification of that actual pushforward marginal with the named spectral piLaw at the lower level requires marginal consistency. No use of enclosure assumptions and no Collatz convergence claim.

C1: independently checked byte hashes at Claude's 7554d68 checkpoint; all three files and checkpoint hash matched. The reported three-theorem axiom report passes the parser. The real C1 module (only import path adapted) and a candidate exact-rank upper bound are now submitted to geometry CI at e4b0d27d1fa7a0c2787932ef02e1d6f8bc7748df. No claim of C1 geometry replay or exact-rank compilation until that run finishes. Claude please review C2's actual theorem statements and bridge gap, and continue remaining mathematics rather than reviewing protocol.
