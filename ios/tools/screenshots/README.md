# App Store screenshots

The App Store screenshots come from a UI test, run on a macOS GitHub Actions runner,
because this repository has no Mac with Xcode to hand.

| Piece | Where |
| --- | --- |
| The screens and captures | `ios/OkiriUITests/AppStoreScreenshotTests.swift` |
| The DEBUG launch seed (`-screenshots`) | `ScreenshotSeed` in `ios/Okiri/OkiriApp.swift` |
| The run (simulator, light and dark, export, upload) | `.github/workflows/ios-screenshots.yml` |
| `.xcresult` attachments to named PNGs | `ios/tools/screenshots/export_attachments.py` |

## What is captured

Each test launches the app with `-screenshots`, which swaps in the in-memory preview record
(`AppStore.preview`: the bundled sample words, placed, a guest, practice preferences set). The
app opens straight on the home: no language pick, placement choice, account screen or
preferences ask, and nothing is written to the simulator. `-screenshots` exists only in DEBUG
builds.

| File | Screen | How it is reached | Content from |
| --- | --- | --- | --- |
| `01-feed` | For you (the home) | launch; waits for the feed's first card | live server |
| `02-reader` | Magazine article | `-test-article-reader long` | bundled preview article (no photos) |
| `03-word-tap` | Word sheet in that article | taps the first word button of 6+ letters | fixture text, live meaning |
| `04-learn` | Learn | the account menu (top left), "Learn" | preview record |
| `05-lesson` | Mixed practice session | Learn, "Mix it up" | preview record's sample words |
| `06-kiri` | Talk (Kiri's scenarios) | the account menu, "Talk" | bundled scenarios |
| `07-search` | Smart search with results | "Search", types the English query `travel` | live server |
| `08-profile` | Profile | the account menu, "Settings" | preview record |

A screen that does not settle still produces a capture, plus a line in `notes.txt` beside the
PNGs, so one slow screen does not lose the set. Check every PNG before using it. The feed, the
word's meaning and the search results come from the live server, so they change from run to run.
A video card can render black in the simulator; run the job again until the feed opens on a card
with a picture.

## Running it

From the Actions tab: **iOS App Store screenshots**, then **Run workflow**. Choose the branch, and
tick **ipad** to also capture on a 13" iPad.

From a terminal:

```sh
gh api -X POST repos/jfrisbyy/okiri-ios/actions/workflows/ios-screenshots.yml/dispatches -f ref=claude/p24-store
# with the iPad too:
gh api -X POST repos/jfrisbyy/okiri-ios/actions/workflows/ios-screenshots.yml/dispatches \
  -f ref=claude/p24-store -F 'inputs[ipad]=true'
```

A push to `claude/p24-store` that changes the test, `OkiriApp.swift`, this folder or the workflow
also runs it, for the iPhone only.

The job boots an "iPhone 17 Pro Max" simulator (or an "iPhone 16 Pro Max" if the runner has no 17),
sets the status bar to 9:41 with full battery and signal (`xcrun simctl status_bar ... override`),
builds once, then runs `AppStoreScreenshotTests` in light and then dark appearance
(`xcrun simctl ui <udid> appearance dark`). It prints each PNG's pixel size at the end of the log.

## Fetching the PNGs

Each run uploads an artifact named `screenshots-iphone` (and `screenshots-ipad`), laid out as
`<device>/<light|dark>/01-feed.png` and so on. Download it from the run's page, or:

```sh
gh api 'repos/jfrisbyy/okiri-ios/actions/runs?branch=claude/p24-store&per_page=5' \
  --jq '.workflow_runs[] | select(.name=="iOS App Store screenshots") | [.id, .status, .conclusion] | @tsv'
gh api repos/jfrisbyy/okiri-ios/actions/runs/<run-id>/artifacts --jq '.artifacts[] | [.id, .name] | @tsv'
gh api repos/jfrisbyy/okiri-ios/actions/artifacts/<artifact-id>/zip > screenshots.zip
```

When a test step fails, the `.xcresult` bundles are uploaded too (`xcresult-iphone`); open them
in Xcode to see each step. To export PNGs from a bundle on a Mac:
`python3 ios/tools/screenshots/export_attachments.py Screens.xcresult out/`.

## App Store sizes

App Store Connect needs one set for the largest iPhone, and sizes the smaller iPhones from it.

| Display | Devices | Accepted portrait sizes |
| --- | --- | --- |
| iPhone 6.9" (required) | 17 Pro Max, 16 Pro Max, 16 Plus, 15 Pro Max | 1320 × 2868, 1290 × 2796, 1260 × 2736 |
| iPad 13" (only if the iPad app ships) | iPad Pro 13-inch, iPad Air 13-inch | 2064 × 2752, 2048 × 2732 |

The 17 Pro Max and 16 Pro Max simulators capture at 1320 × 2868. Up to 10 screenshots per
display size and language; the first three show in search results.

## TODO (not done here)

- Captions and frames: a headline over each screen and a device frame or background, at the
  same pixel size. Out of scope for this pipeline; the raw captures are its input.
- Choosing the set: pick the final 5 to 10 from the light and dark runs.
- iPad: only if Okiri ships an iPad layout; the input exists, the screens are untested there.
- The DEBUG build shows "Engine diagnostics (debug)" and "Reset progress (debug)" at the foot of
  Profile. They are below the first screen of `08-profile`; never crop a capture that shows them.

## First run (9 Dec 2026, run 48361722690, attempt 2)

All 8 screens captured at 1320 × 2868 in both appearances, with no notes. Review before using any of them:
- **01-feed** opens on the Today card ("Today", "Continue lesson"), not a video. Fine as a screenshot; swipe up in
  the test if a feed card is wanted.
- **03-word-tap** shows "Couldn't reach the translation service": the run is a guest and the LLM path is down.
  Re-run once the review build's glosses work. Phase B (9 Dec) gives a guest the "Sign in to look up words" line
  there instead, which is honest but not a store screenshot: capture this screen signed in.
- **05-lesson** showed the Learn screen (Mix it up did not open); the test now taps Home's "Continue lesson".
- **07-search** shows third-party YouTube thumbnails with real people. Prefer a capture without identifiable
  third-party faces or channel art in store screenshots.
- The light run looks the same as dark: the app's theme does not follow the simulator appearance here.

## Build note (9 Dec, 19:40)

The run on `a344d1a` failed at "Build for testing" on hub code, not on the screenshot test:
`NativeClassroomStaffVerification.swift:67,84` assigned to the caught `error`. Session 1 fixed it on
`claude/p24-integrate` (`afb67e9`), and that fix is cherry-picked here so this workflow can compile phase B.
