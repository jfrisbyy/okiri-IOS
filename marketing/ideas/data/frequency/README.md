Frequency lists for the frequency scout, one file per language: `<lang>.json`, an array of
`{"rank": 1, "item": "<word or phrase>"}` sorted by rank (or `{"items": [...]}`). Items must come
from a real frequency source (see docs/vocabulary-frequency-plan.md), never written by hand.
An item may carry `"reviewed": {"pitch": {...}, "ref": "<REVIEW.md path>"}` to skip re-pitching.
No list is committed yet; without one the scout yields nothing in live runs.
