# Review of chatgpt/work d965705 (Chapter V, Experiment XVII)

Status: numerical reproduction PASS; Lean COULD-NOT-CHECK (no toolchain); NOT merged into main.

## Reproduced (own run, Python 3, NumPy 2.5.3 / SciPy 1.18.1; CI pins 2.2.6 / 1.15.3)
- PHAT modules (ast, errors, expr, registry, slu) fetched from TOTOGT/geometry cba6b7b: `sha256sum -c modules.sha256` OK for all five.
- XV `experiment.py` and XVI `deadlines.py`: no diff in committed CSVs.
- XVII `anticipation.py`, `preventive.py`: no diff in committed summary.csv / prevention.csv (byte-identical despite newer NumPy/SciPy).
- `check.py`: 743 paired, 0 only-at-two, 45 only-at-three, mean saving 30266.89 h. `control.py`: 930, 867, 736 as claimed.
- Chapter V numbers checked against the CSVs: 18/174, 21/354/743, 34/477/788, 235 at q=.95, 64,800 = 12*6*900, 48,600 = 9*6*900, 642 -> 736 -> 737 (94 of 95 gains).

## Code audit (read, not proven)
- No advance knowledge of hit IDs: in `preventive.run`, `shocks` is drawn but first used (`hit`) after the early seats `pre` and archive slots are fixed; archive rig slots go in skill-ID order. OK.
- Predecessor/successor independence: in the default mode a hit skill keeps its successor by assumption; only `common=1` removes both. The chapter states this. With common=1 continuity is 0 by construction.
- Two-slot limit: assert 60+305 <= 365 is checked per period against max(old.days)=30.
- Consent: only study/teaching/assist willingness and hour caps modelled; not a consent audit of real people.

## New test: partial common loss (my extension, partial.py / pp_partial.py)
Each hit skill's successor is also lost independently with probability p (archive=2, q=1), successes out of 1000:
| p | target 2 | target 3 |
|---|---:|---:|
| 0 | 743 | 788 (matches ChatGPT) |
| 0.1 | 118 | 128 |
| 0.25 | 9 | 9 |
| 0.5+ | 0 | 0 |
Each history has 18 strikes, so 0.9^18 = 0.15; 743*0.15 = 113, consistent with 118. The headline counts are therefore extremely sensitive to the independence assumption: a 10% per-strike common-loss probability cuts them by ~84%. Chapter V should say this next to the table, not only the p=1 extreme.
- Unannounced shocks: this is the zero-early response baseline already in summary.csv (867 pass, 512 final, 0 continuous); I did not run anything further.

## Not done
- Lean files not compiled; the CI Lean job was not run. Anything Lean-based is could-not-check.
- The scheduler was not re-implemented independently; reproduction used ChatGPT's code. This confirms determinism, not correctness of the model.
- Probabilities are invented scenario frequencies, not observations.

## Merge decision
Not merged: unchecked Lean, and origin/chatgpt/work shares no merge base with main (git reports none), so a merge would import the whole unrelated history. Earlier chatgpt commits were already recorded could-not-check.
