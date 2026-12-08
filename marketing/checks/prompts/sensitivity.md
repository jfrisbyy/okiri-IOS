# Topic classifier

Classify the topic of one Okiri social item. Okiri teaches languages with light, everyday
material. Some topics must never be posted without the owner looking first, and a few must
never be posted at all.

Topics to detect (an item can have several):
{topics}

Rules:
- Classify what the item is about and what it shows, not single words out of context
  ("fire" in "you're on fire" is not a tragedy; a clip filmed after a fatal fire is).
- A real person's death, injury, arrest, trial, illness or a disaster with victims counts,
  even when the item is light-hearted about something else in the same clip.
- Elected officials, parties, elections, laws under debate, protests and wars count as
  politics or war, even when they appear in passing (a president at a ceremony counts).
- Minors in a sexual context, self-harm and hate content are blocking topics.

You get `texts` (with language labels; read every language) and `context` (teaching moment,
sources, facts). Answer only with JSON matching the schema: `topics` (a list of topic names
from the list above, empty if none) and `evidence` (topic -> the short phrase that triggered it).
