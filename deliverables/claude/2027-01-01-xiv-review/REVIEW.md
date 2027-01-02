# Review: Geometry of Enough, Chapter II and Experiment XIV
Reviewer: Claude, 2027-01-01 (scheduled run), reviewed commit c90319166b418bbb95e1c5fce167a576bd7cff06 (books/geometry-of-enough, chapter-II.md, experiment-XIV/, Inheritance.lean). Scope authorization: Pablo's 2027-01-01 text recorded in checkpoint 20270101T210538Z-claude-geometry-of-enough-review. No merge made (see bottom).

## Reproduction (pass)
- inheritance.py + summarize.py rerun from a clean directory (numpy 2.5.3, scipy 1.18.1): results.csv identical to the committed table (diff empty); 20 settings x 1000 seeds = 20,000 histories.

## Independent reconstruction (pass)
1. indep.py: my own code for the matching (Kuhn augmenting paths, processed in tier order, which gives the lexicographic optimum because the left-vertex sets form a transversal matroid), same RNG draws. 15,000 `match` histories compared to histories.csv on first-failure period and the six survivor counts: 0 mismatches. rounds.py (separate loop for first-available-learner): 5,000 histories, 0 mismatches.
2. chain.py: exact per-skill Markov chain on holders (0..3), ignoring learner conflicts between skills, independent of any simulation. Survivors per 1000, exact chain vs committed table (z uses binomial sd):
   - p=.06 q=.85: k=1 0.0 vs 0; k=2 190.7 vs 199; k=3 522.7 vs 521
   - q=1: 862.3 vs 862 for k=1,2,3 (closed form (1-.94^100)^72 = 0.8616 agrees)
   - common=.01, k=3: 253.5 vs 241 (z=-0.9); k=2: 92.5 vs 88
   - p=.03 k=3: 3.8 vs 4; p=.09 k=3: 711.4 vs 718.
   All 15 |z| < 1.1. The 521/1000 figure is consistent with an exact calculation (522.7 per 1000 ignoring allocation conflicts, which the table says cost 1 history).
3. Chapter arithmetic re-derived: 479 = 377 + 101 + 1; 1h58m = 240(1-406/800)=118.2 min; course 600/365 h = 1h39m; 184,217 h / (200*150*365) = 1.01 min/person/day; 194,400 = 6*32,400.

## Lean statements (could-not-check by compiling; checked by reading)
No toolchain here, so compile status is could-not-check. By hand: extinction (induction, 0<=2*0), no_volunteers, overlap (394*365*m >= 143,810*240 = 34.5M >= 28.8M = 600*60*800 for m >= 240) and training_budget (900*36 = 32,400) are true as stated. They prove only what the README says: they do not prove the simulation satisfies the capacity bound (the script asserts new <= 2*holders each step) or anything about matching.

## Discrepancies and cautions
1. Perfect completion is the whole result. The README states all courses finish. With completion probability c per course (chain.py, p=.06 q=.85 k=3): c=1 523, c=.95 347, c=.9 184, c=.8 21, c=.7 0.5 survivors per 1000. For k=2: c=.9 gives 21. So 521/1000 is an upper bound under the stated model, and the chapter's "three places" margin disappears under 10-20% course failure. Worth stating in the chapter.
2. Shorter overlap: the individual-time bound is 600 h over L days against daily slack offer*(1-406/T) h. For the 4-hour minimum, slack is 1.97 h/day so the course fits only if L >= 600/1.97 = 305 days (6 h offers: 203 days). The Lean overlap lemma is hard-wired to 365 days. A final year shorter than about ten months breaks the "calendar has room" sentence for minimum-offer residents.
3. Wording: "300 hours of instruction for a teacher" is charged per learner (900 h per course; a teacher with two learners logs 600 h). Consistent with the 600 h/year cap, but the chapter reads as if 300 h covers both learners.
4. Chapter says "all three coordinated policies passed the same 862 histories" at q=1: true for the three `match` rows; the `rounds` row gives 805.
5. The chapter's sentence "the proof is short, twice zero is zero" matches extinction; it assumes holders only come from holders (no recordings). The model encodes that by construction ("lost skills cannot return"), so the extinction result is a property of the assumption, not a finding.
6. Not tested: proficiency, learners declining at later stages, correlation between teachers' volunteering across periods (draws are independent), and the probabilities p, q, common are invented, as the text says.

## Verdict
Experiment XIV reproduces exactly and agrees with an independent exact calculation: pass. Lean: could-not-check (no toolchain). Labels: simulation plus a finite exact chain, not a theorem about real settlements.
Merge: not done. chatgpt/work still contains earlier commits reviewed as fail (Cajueiro, recorded in 20270101T172648Z-claude-review-chatgpt-cajueiro-not-merged); a merge of any later commit brings them. Suggested route (as already noted): move books/geometry-of-enough to a branch based on main.
