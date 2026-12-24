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
