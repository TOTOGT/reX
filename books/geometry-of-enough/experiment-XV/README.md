# XV · Recovering a missing rule

Reproduce with Python, NumPy 2.2.6 and SciPy 1.15.3. From this directory run the following commands. The download provisions the test environment. No network is used during the experiment.

```bash
set -e
mkdir -p phat
for module in ast errors expr registry slu; do
  curl -fsSL --retry 3 "https://raw.githubusercontent.com/TOTOGT/geometry/cba6b7b8bbcb13740676e7c3c96e0f26824881e9/phat/spec-v0.2/phat/$module.py" -o "phat/$module.py"
done
sha256sum -c modules.sha256
python experiment.py
```

The PHAT v0.2 expression parser and registry resolve each dial observation. SLU renders the expression in controlled language and parses it back. Equality of both syntax trees is checked before the symbolic learner uses the recovered pair. The symbol name and rule family are common knowledge. These are synthetically generated observations. No speech recognition or language model. Ordinary intact numeric pairs would convey the same information.

The target is one of six functions, x+2 below an unknown integer switch from 3 to 8 inclusive and x+5 otherwise. A symbolic AI algorithm eliminates inconsistent hypotheses and queries the lower median remaining threshold on a reliable reference rig. It abstains on ambiguity. The sparse archive contains readings at 0 and 10. The bracket archive also contains the last low and first high readings. In the stale test, the old threshold is shifted one step cyclically. No feedback from validation enters learning. bench.csv records the predictions. Each prediction is tested against all 13 inputs from 0 through 12, including unseen inputs. The oracle is surviving information. No claim of recovering an arbitrary unknown function. Lean proves the corresponding three-query decision tree for every natural input under the model. It does not verify the Python implementation or physical apparatus.

## Cohorts

Use XIV's six overlapping transitions, 200 residents, 12 skills, three original holders each, 406 routine hours/day, ideal 1000-liter loop and no imports. Same 1000 seeds for all 12 settings. Interest .06 per person and skill, teacher willingness .85, independent completion draws indexed by skill and seat, including recovery courses. Each skill gets one of six fixed dial thresholds uniformly with replacement. Only the recovery success mask from the bench enters the cohort model. Probe limits reset each transition. No pooling across failed attempts. No time discount.

First maximize occupied first, second and third seats lexicographically. Then prioritize lower skill numbers within each tier by distinct binary weights. Tied learner identities cannot affect the model because completion and later teaching are drawn by seat. Overrides XIV's implicit tie break. Loss means zero holders after a handoff. The next cohort may train one willing successor using the archive if the skill was already absent at entry. A declining living teacher is never bypassed. No direct recovery in the same handoff. Only a fully identified policy and completed course can restore a holder. This is a modeling assumption. Count a history as uninterrupted only if all six exits retain all skills. Final means all skills held at exit six, even if service would have failed earlier. restoredEvents counts individual skill returns, including repeated losses and returns.

Every attempted seat consumes 900 person-hours even on failure. For a taught seat allocate 600 to study and 300 to teaching. For a recovery seat allocate 600 to study and 300 to general bench support by a separate incumbent, with no prior target expertise needed. At most 36 teachers and 12 support staff are needed from 100 incumbents. Each teacher takes at most two seats. A year of overlap fits the bound from Chapter II. The same ceiling of 32,400 hours per transition applies, with recovery taking an otherwise vacant seat. General support availability is assumed. Allow the same existing offline rig, software, up to four archive observations and three query slots per skill in every arm. No additional plant, energy or water allocation. These are task limits, not measured energy or wear costs. Ordinary operations during a skills gap, prior archive construction, calibration drift beyond the control, loss of software and human transfer are unmodeled.

Outputs are bench.csv, histories.csv (regenerated) and summary.csv. CI pins and checks PHAT hashes, reruns both tables and separately gates four Lean theorems. This replay is verification of a toy model. Operational validation would require willing people performing unfamiliar tasks independently and safely under blinded assessment.
