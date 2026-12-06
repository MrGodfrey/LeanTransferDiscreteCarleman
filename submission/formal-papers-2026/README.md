# Carleman estimates · Formal Papers snapshot

This archive restores the exact package checked against [arXiv:2610.02983v1](https://arxiv.org/abs/2610.02983v1). The source revision of the original Lean project was [`617dbd4c`](https://github.com/MrGodfrey/LeanTransferDiscreteCarleman/tree/617dbd4cc8a13b9a5026644b51088d721b9bddf6). The restored annual-repository commit is `9275c2f7072f6acf0e42333f07030bda83d40619`. Its only parent is the public [annual repository baseline](https://github.com/google-deepmind/formal-papers-2026/commit/1f8a86efbaa1a3f5b917a323a7593cb36ad7f6b1).

## Restore and check

From this original repository’s root, with Git, Python 3 and elan installed, choose a fresh sibling directory. The first command restores the commit and checks the bundle SHA-256, parent, paper tree and changed paths. The second runs all eight recorded checks using the package’s locked dependencies. Dependency setup requires network access or a populated Lean cache.

```sh
python3 submission/formal-papers-2026/package.py restore ../formal-papers-2610.02983
python3 submission/formal-papers-2026/package.py check ../formal-papers-2610.02983
```

The [receipt](receipt.json) records exact commands, exit codes, timestamps, output hashes, versions and dependency locks. The [logs](logs) contain the actual check outputs, including the full linter run. All eight commands exited with zero. The axiom check covered 12,982 declarations in 1,157 modules. It reported `propext`, `Classical.choice` and `Quot.sound`. The incremental bundle adds 1,164 files inside `arxiv/2610.02983`. The shared annual parent is supplied by Git when restoring the bundle.

## Changes in this original repository

The [native check receipt](original-checks.json) records the build on these adapted original sources. The original module and declaration names still accept their previous arguments. Eighteen half-space theorems now expose proofs under `[Finite ι]`, with the public compatibility theorems specialized to the original enumerations. `tensor_test_bounds` constructs bounds for any indexed family. The original finite-family theorem delegates to it. Four private proofs use finite index types and three endpoint arguments pass their existing constants explicitly. The annual package retains its own namespaces and API choices. From the original repository root, run `lake build` and `lake env lean tools/CheckFiniteInterfaces.lean` to check the native proof interfaces.

## Mathematical correspondence

The v1 paper has 26 numbered results. The comparison covers 120 registered names. Of those, 111 have the same type and nine have checked two-way bridges. Across the whole software project, 19 changed named interfaces have two-way bridges and four private helpers generalize the half-space index. All 1,112 computational definition bodies agree. Section 8 reports numerical experiments. The [declaration map](declaration-map.json) records the reviewed v1 result names and their correspondence. Qi Lü and Yu Wang’s v1 paper is licensed CC BY 4.0. The package credits both authors and carries the Apache-2.0 software license.

The two files in `bridges/` check all 19 changed public types. The original-side proof binds the old predicate to its actual declaration. The submission-side proof uses the same predicate for both implications, including the choice of enumeration and the singleton-family argument. `bridges/kernel-audit.json` records names, source lines and axiom checks. To repeat the historical comparison, build the frozen source commit in a separate worktree. Start in this original repository’s root after restoring the package above.

```sh
ARCHIVE="$PWD/submission/formal-papers-2026"
OLD="$PWD/../LeanTransferDiscreteCarleman-reference"
git worktree add --detach "$OLD" 617dbd4cc8a13b9a5026644b51088d721b9bddf6
export ORIGINAL="$OLD"
export CANDIDATE="$(cd ../formal-papers-2610.02983/arxiv/2610.02983 && pwd)"
(cd "$ORIGINAL" && lake build)
(cd "$CANDIDATE" && lake build)
(cd "$ORIGINAL" && lake env lean "$ARCHIVE/bridges/BridgeOriginal.lean")
(cd "$CANDIDATE" && lake env lean "$ARCHIVE/bridges/BridgeSubmission.lean")
```

## Before submitting a new edition

The files [pr-title.txt](pr-title.txt) and [pr-body.md](pr-body.md) are v1 drafts. Wait for the new public edition, then verify its canonical arXiv link, version, license, theorem correspondence and open or existing PRs. Update the package metadata and draft for the verified edition, then rerun all eight checks on the exact new commit. The contributor personally completes any required rights confirmations and [Google CLA](https://cla.developers.google.com/). For this snapshot, the annual repository’s PR CI, CLA check and review have not run. [Pinned contribution guide](https://github.com/google-deepmind/formal-papers/blob/91adefe6461210c45db016e24d90cbff62062886/CONTRIBUTING.md) · [Annual submission repository](https://github.com/google-deepmind/formal-papers-2026)
