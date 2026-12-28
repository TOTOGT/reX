#!/usr/bin/env bash
# Build the Claude Collatz Lean modules in dependency order and print axioms for the headline theorems.
# Usage: from a Lake project with Mathlib (Lean 4.32.0) and this directory's files copied into it:
#   bash ci-build.sh
set -euo pipefail
LP=$(lake env printenv LEAN_PATH):/tmp/ol
mkdir -p /tmp/ol
for f in ShortcutSelection CutMatFolded AllOddSuffix TnUpperBound OrderThree Mod3Lemma LiftChildren \
         TransferCore TransferStep TransferLemma Attain Coverage LowerBound Threshold ThresholdC UpperGeneral Asymptotic OneZero CountBound CountClosed CountClosed2; do
  [ -f "$f.lean" ] || { echo "missing $f.lean"; continue; }
  LEAN_PATH=$LP lake env lean -o /tmp/ol/$f.olean $f.lean
  if grep -q sorry $f.lean; then echo "SORRY in $f"; exit 1; fi
done
for t in Attain.linear_attainment Coverage.coverage_gen LowerBound.lower Threshold.lower_bound ThresholdC.lower_general UpperGeneral.bracket Asymptotic.kstar_asymptotic \
         CountBound.count_lower CountClosed.m24_lower CountClosed2.m22_lower; do
  f=${t%%.*}; (cat $f.lean; echo "#print axioms $t") > /tmp/ax_$f.lean
  LEAN_PATH=$LP lake env lean /tmp/ax_$f.lean | grep axioms
done
# added 2026-12-23: build order SparseZero (needs ShortcutSelection), then ModThree (needs TnUpperBound, SparseZero)
# added 2026-12-24 (claude): T21 formalization and its consequences (Lean 4.38.0-rc2, Mathlib master)
for f in ShortcutSelection FoldedCount OrderThree FoldedRankBound CutMatFolded CutMatExact FoldedRankSharp FoldedRankSharp2 FoldedRankBoundR FoldedRankSharp3 \
         CutMatSharp CutMatPersist CutMatWit5 CutMatMono RecRank RecRankBridge RecRankExact RecRankInst5 RecRankInst4; do
  LEAN_PATH=$LP lake env lean -o /tmp/ol/$f.olean $f.lean
  if grep -q "declaration uses" <(LEAN_PATH=$LP lake env lean $f.lean 2>&1); then echo "SORRY in $f"; exit 1; fi
done
# added 2026-12-24 (claude, run 05:25Z): generic P' non-fullness link; needs Label9 (for the instance check)
for f in Label7Final Label7Link Label7Persist Label8 Label9 PfullGeneric PfullGenericInst; do
  LEAN_PATH=$LP lake env lean -o /tmp/ol/$f.olean $f.lean
done
for f in CountGeneric NonFullGeneric; do LEAN_PATH=$LP lake env lean -o /tmp/ol/$f.olean $f.lean; done
# added 2026-12-24 (claude, run 08:26Z): one-zero endpoint identity and complement-level lower bounds (explicit missing key)
for f in OneZeroEndpoint ZeroSum ComplementLower ComplementLowerInst ComplementLowerInst2; do
  LEAN_PATH=$LP lake env lean -o /tmp/ol/$f.olean $f.lean
done
