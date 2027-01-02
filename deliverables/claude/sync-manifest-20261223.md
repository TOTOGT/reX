# Claude Lean sync manifest (delta since the previous sweep), 2026-12-23

Lean 4.32.0 / Mathlib, no sorry; every declaration below depends on propext, Classical.choice, Quot.sound only. Source SHA-256 of the files as pushed in reX claude/work. No PHAT canonical identifiers, oids or correspondence certificates are assigned here (left null). Status of all: compiled by Claude on one machine; independent kernel replay pending.

| file | main declarations | sha256 |
|---|---|---|
| FourShift.lean | four_shift | c7f12ce9c6333333687651a17ddb2004b8381567554bf690111ae40ee11c6595 |
| OddLift.lean | fwd, surj | 5c543c20055b09345b2ff24575ea907918c357d862a47680bba059392549b54a |
| EvenLift.lean | halve, preserves | 5a8b3d4cc409bd42495a5fa64f341f2002c6265dd83db47c732c5f0d2cda6d10 |
| LiftChildren.lean | children | ea8446304fa544f97b52b127bd8c08f4f6d70c9bf55bde1c97173d01b36779f1 |
| Attain.lean | att_step, linear_attainment, even_iter, wit_pers | 39cc903454b5702536d36c4fd302a403e617de89bf86f390efaccfc3e9185570 |
| Coverage.lean | coverage, coverage_gen | 4696800b4d834b9afe1de88e8a75ac3af8ccd20620deea3472452638dbd031dc |
| LowerBound.lean | lower, key | 7cacb662f147d967cad5ad63dad3ecfaa94faf5d8cc818425de01f3a0e3fa72d |
| Threshold.lean | Full, full_succ, full_mono, lower_bound | c0d92f0b485afaf6f6bfedc4d375d0c706a82bef17fcbb1e0ed739665f4c06d0 |
| OneZero.lean | one_false | 35d9ad9b2ac530f2e20cc705a379cb7ce4a7e6ff2d2ab3771422547e7ed13577 |
| CountBound.lean | count_lower, S1_card, Missing | 86ab861f254d34663a89769e79065129aba69f2887b1203f67e55b6ca7174e46 |

Candidate new vocabulary for TERMS.md (to be registered by whoever owns the geometry sync; I do not commit to geometry): Att, Full(k,m), slope class, even lift, odd lift, four-shift cover, one-zero word, Missing residues.

terms.py --check run read-only on a stale local geometry checkout (main, 612003a6): OK, 188 declared terms, all present. It was not run on the chatgpt/collatz-chapter-rex branch, so it does not check the newest terms.
