# Beginner feed baseline diagnostics

French Personal, synthetic beginner, seed 1. The ordinary loader and the three-session interaction run returned the same initial candidate IDs in the same order. The evaluator read the synthetic learner’s known-word coverage only after delivery. Each interaction label describes the recorded event.

| Initial 150 videos | Actual comfort | Outside actual comfort |
| --- | ---: | ---: |
| Estimated comfort | 78 | 64 |
| Outside estimated comfort | 7 | 1 |

Both classifications used the same inclusive comfort window of 80–95%. Mean absolute coverage error was **9.301 percentage points**. Mean signed error, estimate minus truth, was **+9.253 percentage points**.

| Observed video lookups | Completed | Videos | Video flow failures |
| --- | --- | ---: | ---: |
| 0–2 | Yes | 37 | 0 |
| 0–2 | No | 20 | 2 |
| 3+ | Yes | 15 | 15 |
| 3+ | No | 4 | 4 |

The 15 completed videos with three or more lookups included 11 true-comfort and four true-stretch videos. The run recorded 21 video flow failures and five graded failures. The video flow bucket describes the simulator’s observed flow decision. Playback availability was outside this replay. The full log contains the 16 interaction cells and all 150 item rows.

## Verification

Requested base `afa50e60b05dcd5faec4ba48a87944b529af0527`. The coordinated run was on `68666bfdae6ecba613f048fc6f2118a3920ac510` with shared test edits. Diagnostic test blob `c3018b56ea18be1911482397125812aee41d4f30`.

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble bash ios/tools/linuxbuild/run.sh --jobs 2 --scratch-path /tmp/okiri-build --filter 'BeginnerBaselineDiagnosticTests|BeginnerCoverageReviewTests|BeginnerCoverageEvidenceTests|beginnerDifficultyDevelopmentPair'
```

Swift 6.2 Docker passed eight tests in four suites, including both baseline diagnostics. The repository harness writes the detailed rows into its run directory.
