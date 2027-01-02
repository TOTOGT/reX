# XVIII · Independent discovery

Run after XV and XVII from this directory with the same pinned PHAT modules and dependencies as CI. Run python discovery.py then python check.py. The first writes audit.csv (regenerated) and results.csv. The second checks the table and writes paired.csv. All rates are hypothetical.

## What stays fixed

Reuse XVII's strict.csv, target three, two preventive rig appointments, no shared destruction of qualifications. Same 1,000 seed IDs at each completion setting, 200 residents, 12 skills, six transitions of 25 years, three shocks per transition, 406 routine hours per day, no Earth inputs. Retain XVII's existing consent and staffing outcomes. A skill requires one accepted procedure per transition. All scheduled courses budget 540 ordinary study hours and three 20-hour review blocks inside the existing 600 learner hours, plus the original 300 support or teacher hours. No additional live rig time. The 36-seat ceiling remains 32,400 person-hours per transition. The operative learner for each skill supplies one review per block. There is no assumption of three available specialists. Other learners inherit the selected answer. Assume three previously collected record types exist offline for every skill. No new archive maintenance cost, and the shorter ordinary study period is assumed to leave completion unchanged. This last assumption needs validation.

This is a paired overlay on the staffing results, not a new workforce simulation. At full course completion 788 histories meet the earlier continuity criterion, at .95 completion 235 do. Generate all evidence histories then intersect with these masks. The same staffing history and time bill apply across audit policies. No incorrect decision changes later staffing or the existence of records. Results count settlements per 1,000 original histories. The 50,000 scenario rows are paired, not independent colonies.

## Evidence and consent

Each skill has one fixed correct threshold t in 3 through 8 and a competing threshold 11-t. Start with an accurate label. A is the previous accepted label subject to a new transcription flip. B is an independently stored direct measurement of the original switch and C a reversed-scale measurement. Draw flips before decoding. For each possible label, the exact PHAT/SLU pipeline of XV encodes and decodes the two bracketing observations. A uses XV's symbolic elimination, B reads the first high setting, C inverts the inferred reversed threshold. The six decoder cases are cached. Record independence is imposed by the draws. These are synthetic records with a shared decoder, not actual independent physical experiments, human trials, or generative AI. A corrupted but internally consistent label still passes parsing.

For every skill and cohort, the learner accepts the standard review and independently accepts each alternative with probability .75. Acceptance is sampled by skill and period, not a persistent personality. No one is assigned a declined route. The three reviews each have a vote, even if they repeat a source. A binary majority becomes the inherited procedure. A wrong majority counts as a continuity failure immediately. The model keeps going for a separate final accuracy diagnostic.

* copy uses A three times.
* shared uses a common randomly drawn sequence of three invitations for all twelve skills within a period. Declined alternatives revert to A.
* choice gives each learner a separate sequence drawn from the same uniform distribution with replacement and the same right to decline.
* offer invites A, B and C once each, with the same fallback.
* all is a separate benchmark assuming universal acceptance, not a permissible override of refusals.

Independent uses 2% fresh flip probability per record. Partial makes both alternatives refer to A on half of skill-periods. Alias always points all three at A. Wave adds a 2% chance per generation of every record in every skill being set to the wrong label. Weak raises the error probability of B and C to 15% each. The wave is a common evidence failure distinct from XVII's simultaneous loss of staff competence. No defense against the instant of a complete common failure is assumed.

## Reading the files

continuous requires all 72 decisions correct and uninterrupted staffing. final checks all twelve last decisions with uninterrupted staffing. wrong and unanimousWrong count decisions across eligible histories only. faultyInputs counts incorrect A labels after transcription, corrected counts those followed by a correct majority. These denominators change as past votes feed future A. Ineligible rows in audit.csv are hypothetical and excluded. The single table uses seed 1801. paired.csv repeats the independent full-completion audit at seeds 1802 through 1901 on the same 788 eligible histories. It measures sensitivity to evidence and preference draws, not to new staffing populations.

Discovery.lean proves properties of binary voting and the course budget. It does not establish source independence or verify the simulator. The relevant control is whether sources share a failure mechanism. Comparing shared to choice isolates variation in invitation sequences under the stated preference model. It cannot estimate the human value of individuality.
