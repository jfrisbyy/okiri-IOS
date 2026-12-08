## Body: discover article (a graded reader)
A true story (a person, an event, a place) retold in {{langName}} at several levels, on one page.
```json
{"summary_en": "...", "default_level": "A2",
 "images": [{"src": "https://...", "alt": "...", "credit": "Photo: <author>, via <site>", "license": "CC BY-SA 4.0", "url": "https://..."}],
 "levels": [{"level": "A1", "label_en": "...", "audio": null, "paragraphs": [[{"t": "...", "en": "..."}]]}],
 "words": [{"t": "...", "en": "...", "note_en": "..."}],
 "quiz": [{"q_en": "...", "t": "(optional line)", "choices": [{"en": "..."}], "answer": 0, "explain_en": "..."}]}
```
- Levels from {{levels}}; at least three, each a full retelling (not a summary of the one above).
  A1: present tense, very short sentences, high-frequency words. Native: as a newspaper would write it.
- One sentence per item, each with its English. The same facts at every level.
- Real images of the real subject only, with author, licence and source URL (Wikimedia Commons or
  the subject's own press kit). No AI images of real people.
- `audio` stays null: narration is recorded after the language gate passes.
- The word list takes the 6–10 words the story teaches; the quiz checks understanding.
