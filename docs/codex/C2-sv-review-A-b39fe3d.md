# Independent Swedish accuracy, 89–98

Frozen `b39fe3d`, sv file SHA-256 `b4eb5966dfc21bd59475e966df116525170431a267bb6d5a51165cc86d931718`. Reviewed 10 rules and warnings, 20 worked examples plus 10 contrasts, 100 practice records and all 30 probes with 90 options and feedback. Standard Swedish scope and regional word-accent exceptions follow `e88933bd`. The contextual visiting/greeting distinction, loan and loan-out direction, word-accent caution, and land access caveat agree with the stated source constraints.

| Skill / string | Problem | Fix | Severity |
| --- | --- | --- | --- |
| `confusable-everyday-verbs.5` `Han tror att bussen går här.` | English “He believes the bus leaves from here” supplies a departure relation absent from `går här`, which can simply say that the bus runs/passes here. | Use `Han tror att bussen går härifrån.` or translate the existing sentence as “He thinks the bus runs here.” | Minor |
| `double-consonant-spelling.p3` asks for `ett rum`, but the explanatory example only uses the longer compound `rumsnummer`. | The learner who missed the indefinite form sees no normal example of the spelling they just identified. | `Vi behöver ett rum för två personer.` / “We need a room for two people.” | Minor |
