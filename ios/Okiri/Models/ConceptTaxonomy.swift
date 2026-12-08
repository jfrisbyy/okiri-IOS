//
//  ConceptTaxonomy.swift
//  Okiri
//
//  The full A1–C2 map of what an English speaker has to master to go from
//  absolute beginner to mastery (docs/curriculum-map.md). Prerequisites are wired
//  so foundational skills (articles, noun gender, present tense) are listed as
//  prerequisites of the skills that build on them — forming a dependency graph
//  the selection engine walks when deciding what's reachable next.
//
//  Ids are permanent: they are referenced by persisted learner state, by
//  `baseConceptIds` and by the skill ids in Resources/FoundationContent.json.
//  Add concepts freely; never rename or remove one. A misplaced concept may be
//  re-levelled with its id unchanged (owner decision, 7 December 2026): the
//  store refreshes every stored concept's taxonomy-owned fields on load
//  (`refreshed(_:)`), so a device that saved the old level picks up the new one.
//

import Foundation

nonisolated enum ConceptTaxonomy {
    /// Seed concepts. Ids are stable slugs referenced by `prerequisites` and by
    /// gaps' `conceptId`, so do not rename existing ids. Built ONCE (`all`) and
    /// handed back by value: the store loads it, the seeder sorts by it and the
    /// content loader indexes CEFR levels from it, so constructing 234 structs per
    /// call showed up in lesson-start latency (store-7-3). Callers get their own
    /// copy of the array and its value-type elements, so mutating the result is
    /// still safe.
    static func seed() -> [Concept] { all }

    /// The one built copy of the taxonomy behind `seed()`.
    private static let all: [Concept] = {
        func c(_ id: String, _ name: String, _ cat: GapCategory, _ lvl: CEFRLevel,
               _ prereqs: [String], _ desc: String) -> Concept {
            var concept = Concept(id: id, name: name, category: cat, cefrLevel: lvl, prerequisites: prereqs, description: desc)
            concept.productive = !ConceptTaxonomy.recognitionOnlyIds.contains(id)
            return concept
        }

        return [
            // MARK: A1 — core grammar foundations (no prerequisites)
            c("definite-articles", "Definite articles (le, la, les)", .grammar, .A1, [],
              "Choosing le / la / les to match a noun's gender and number."),
            c("indefinite-articles", "Indefinite articles (un, une, des)", .grammar, .A1, [],
              "Using un / une / des for unspecified nouns."),
            c("noun-gender", "Noun gender", .grammar, .A1, [],
              "Knowing whether a noun is masculine or feminine."),
            c("subject-pronouns", "Subject pronouns", .grammar, .A1, [],
              "Using je, tu, il/elle, nous, vous, ils/elles correctly."),
            c("present-er-verbs", "Present tense: -er verbs", .grammar, .A1, [],
              "Conjugating regular -er verbs in the present."),
            c("present-irregular", "Present tense: être, avoir, aller, faire", .grammar, .A1, [],
              "The high-frequency irregular present-tense verbs."),
            c("basic-prepositions", "Basic prepositions", .grammar, .A1, [],
              "Using à, de, dans, sur, sous, avec, pour, chez."),

            // MARK: A1 — core grammar (first dependents)
            c("plurals", "Noun plurals", .grammar, .A1, ["noun-gender"],
              "Forming plurals: -s, -eaux, -aux and the irregulars."),
            c("negation", "Negation (ne… pas)", .grammar, .A1, ["present-er-verbs"],
              "Making sentences negative with ne… pas and friends."),
            c("questions", "Questions (yes/no & information)", .grammar, .A1, ["subject-pronouns"],
              "Asking with est-ce que, intonation, inversion and question words."),
            c("possessive-adjectives", "Possessive adjectives", .grammar, .A1, ["noun-gender"],
              "Using mon/ma/mes, ton/ta/tes, son/sa/ses and so on."),
            c("c-est-il-y-a", "C'est / il y a", .grammar, .A1, ["indefinite-articles"],
              "Pointing things out and saying what exists."),

            // MARK: A1 — vocabulary themes
            c("everyday-vocab", "Everyday vocabulary", .vocabulary, .A1, [],
              "Core words for food, family, home and daily life."),
            c("numbers-time", "Numbers, time & dates", .vocabulary, .A1, [],
              "Counting, telling time and giving dates."),
            c("family-vocab", "Family", .vocabulary, .A1, [],
              "Words for parents, siblings and relatives."),
            c("food-drink-vocab", "Food & drink", .vocabulary, .A1, [],
              "Common foods, drinks and meals."),
            c("home-vocab", "The home", .vocabulary, .A1, [],
              "Rooms and everyday objects around the house."),
            c("colors-vocab", "Colours", .vocabulary, .A1, [],
              "The basic colours and how they agree."),
            c("body-vocab", "The body", .vocabulary, .A1, [],
              "Parts of the body for health and description."),
            c("clothing-vocab", "Clothing", .vocabulary, .A1, [],
              "Everyday clothes and what people wear."),
            c("weather-vocab", "Weather", .vocabulary, .A1, [],
              "Talking about the weather with il fait / il y a."),
            c("places-town-vocab", "Places around town", .vocabulary, .A1, [],
              "Shops, stations and everyday locations."),
            c("directions-vocab", "Directions", .vocabulary, .A1, ["places-town-vocab"],
              "Asking for and giving simple directions."),
            c("jobs-vocab", "Jobs", .vocabulary, .A1, [],
              "Common professions and how to say what you do."),
            c("days-months-seasons", "Days, months & seasons", .vocabulary, .A1, ["numbers-time"],
              "The days, months and seasons of the year."),
            c("common-adjectives", "Common adjectives", .vocabulary, .A1, [],
              "High-frequency describing words."),
            c("common-verbs", "Common verbs", .vocabulary, .A1, [],
              "The most useful everyday verbs."),

            // MARK: A1 — pronunciation & register
            c("guttural-r", "The French guttural R", .pronunciation, .A1, [],
              "Producing the R at the back of the throat, not rolled."),
            c("nasal-vowels", "Nasal vowels (on, an, in)", .pronunciation, .A1, [],
              "Pronouncing the French nasal vowel sounds."),
            c("greetings-politeness", "Greetings & politeness", .register, .A1, [],
              "Everyday greetings and polite formulas."),

            // MARK: A1 — sound and spelling (the rules that make French readable aloud)
            c("silent-final-consonants", "Silent final consonants", .pronunciation, .A1, [],
              "Knowing that most final consonants aren't said: petit, vous, beaucoup."),
            c("accent-marks", "Accent marks", .pronunciation, .A1, [],
              "What é, è, ê and ç do to the sound of a word."),
            c("elision", "Elision (j', l', d')", .pronunciation, .A1, ["definite-articles"],
              "Dropping a vowel before another vowel: je + ai becomes j'ai."),
            c("avoir-expressions", "Expressions with avoir", .grammar, .A1, ["present-irregular"],
              "Using avoir where English uses 'to be': j'ai faim, j'ai vingt ans."),

            // MARK: A1 — first dependents
            c("tu-vs-vous", "Tu vs vous", .register, .A1, ["subject-pronouns"],
              "Choosing informal tu or formal vous for the listener."),

            // MARK: A1 — moved here (D2, owner decision 7 December 2026)
            c("adjective-agreement", "Adjective agreement", .grammar, .A1, ["noun-gender", "definite-articles"],
              "Matching adjectives to a noun's gender and number."),
            c("partitive-articles", "Partitive articles (du, de la)", .grammar, .A1, ["indefinite-articles"],
              "Expressing 'some' of an uncountable noun."),
            c("near-future", "Near future (aller + infinitive)", .grammar, .A1, ["present-irregular"],
              "Talking about what's about to happen with aller."),
            c("liaison", "Liaison in connected speech", .pronunciation, .A1, ["nasal-vowels"],
              "Linking final consonants to following vowels."),
            c("modal-verbs", "Pouvoir, vouloir, devoir", .grammar, .A1, ["present-irregular"],
              "The three verbs of ability, wanting and obligation, each followed by an infinitive."),
            c("on-pronoun", "On (we, people, someone)", .grammar, .A1, ["subject-pronouns"],
              "On stands in for nous in speech and for 'people' or 'someone' in general statements."),
            c("stressed-pronouns", "Stressed pronouns (moi, toi, eux)", .grammar, .A1, ["subject-pronouns"],
              "The forms used after a preposition, for emphasis, or standing on their own."),
            c("contractions-au-du", "Contractions (au, aux, du, des)", .grammar, .A1, ["definite-articles", "basic-prepositions"],
              "à + le becomes au and de + le becomes du — the merged form is compulsory."),
            c("countries-prepositions", "Prepositions with countries & cities", .grammar, .A1, ["basic-prepositions", "places-town-vocab"],
              "en France, au Japon, aux États-Unis, à Paris — the choice follows the place's gender."),
            c("everyday-transactions", "Getting served", .phrasing, .A1, ["greetings-politeness", "numbers-time"],
              "The fixed lines of a café, a shop or a ticket window."),

            // MARK: A1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("introducing-yourself", "Introducing yourself", .phrasing, .A1, ["present-irregular", "avoir-expressions", "countries-prepositions", "greetings-politeness"],
              "Name, age, nationality, where you live and the languages you speak: the central A1 exchange."),
            c("likes-and-dislikes", "Likes & dislikes", .phrasing, .A1, ["present-er-verbs", "definite-articles"],
              "Saying what you like, love or hate, with the definite article these verbs take."),
            c("alphabet-and-spelling-aloud", "Spelling aloud", .pronunciation, .A1, ["accent-marks"],
              "The letters, accents and symbols needed to spell a name or an email address aloud."),
            c("sound-spelling-patterns", "Reading letter groups aloud", .pronunciation, .A1, ["silent-final-consonants", "nasal-vowels"],
              "How common letter groups are pronounced, and the silent third-person plural verb ending."),
            c("question-intonation", "Question intonation", .pronunciation, .A1, ["questions"],
              "The rising melody that turns a statement into a yes/no question."),
            c("simple-online-posts", "Simple posts & online forms", .phrasing, .A1, ["introducing-yourself", "likes-and-dislikes"],
              "Posting a short message about what you did or liked, reacting to a post, and filling in an online form with personal details."),
            c("relaying-simple-information", "Passing on simple information", .phrasing, .A1, ["numbers-time", "c-est-il-y-a"],
              "Passing on a name, time, price or place taken from a sign, a notice or another person."),

            // MARK: A2 — first dependents
            c("adjective-placement", "Adjective placement", .grammar, .A2, ["adjective-agreement"],
              "Knowing which adjectives go before or after the noun."),
            c("reflexive-verbs", "Reflexive verbs", .grammar, .A2, ["present-er-verbs"],
              "Using se laver, se lever and other reflexive verbs."),
            c("passe-compose-avoir", "Passé composé with avoir", .grammar, .A2, ["present-irregular"],
              "Forming the compound past with the auxiliary avoir."),
            c("passe-compose-etre", "Passé composé with être", .grammar, .A2, ["passe-compose-avoir"],
              "The movement/state verbs that take être and agree."),
            c("prepositions-place-time", "Prepositions of place & time", .grammar, .A2, ["everyday-vocab"],
              "Using à, de, en, dans, chez and time prepositions."),
            c("everyday-connectors", "Everyday connectors", .phrasing, .A2, ["greetings-politeness"],
              "Joining ideas with mais, donc, parce que, alors."),


            // MARK: A2 — the verb system widens
            c("present-ir-re-verbs", "Present tense: -ir and -re verbs", .grammar, .A2, ["present-er-verbs"],
              "Conjugating finir, choisir, vendre and attendre in the present."),
            c("imperative", "The imperative", .grammar, .A2, ["present-er-verbs", "subject-pronouns"],
              "Telling someone what to do: Regarde ! Allons-y ! N'oublie pas."),
            c("il-faut-necessity", "Il faut (what has to happen)", .grammar, .A2, ["present-irregular"],
              "Saying something is necessary with il faut plus a noun or an infinitive."),
            c("futur-simple", "Simple future", .grammar, .A2, ["near-future"],
              "The -rai, -ras, -ra endings, and when they beat aller + infinitive."),
            c("venir-de-recent-past", "Venir de (having just done)", .grammar, .A2, ["present-irregular"],
              "Je viens de manger — the immediate past, with no past tense involved."),
            c("etre-en-train-de", "Ongoing action (être en train de)", .grammar, .A2, ["present-er-verbs"],
              "French has no -ing tense: the present covers it, or être en train de insists on it."),

            // MARK: A2 — determiners, comparison and description
            c("de-after-negation", "De after a negative", .grammar, .A2, ["negation", "partitive-articles"],
              "Un, une, du and des all collapse to de after a negative: je n'ai pas de voiture."),
            c("quantity-expressions", "Expressions of quantity", .grammar, .A2, ["partitive-articles"],
              "beaucoup de, un peu de, trop de — quantity words take plain de, never du."),
            c("demonstrative-adjectives", "Demonstratives (ce, cette, ces)", .grammar, .A2, ["noun-gender"],
              "Pointing at one particular noun with ce, cet, cette and ces."),
            c("comparatives-superlatives", "Comparatives & superlatives", .grammar, .A2, ["adjective-agreement"],
              "plus grand que, moins cher que, and le plus / le moins for the top of the list."),
            c("adverb-formation", "Adverbs in -ment", .grammar, .A2, ["adjective-agreement"],
              "Building an adverb from an adjective, and knowing where the adverb then goes."),

            // MARK: A2 — place and time
            c("depuis-pendant-il-y-a", "Depuis, pendant, il y a", .grammar, .A2, ["numbers-time", "present-er-verbs"],
              "How long something has gone on — depuis takes the present where English takes 'have been'."),

            // MARK: A2 — vocabulary for getting through a day
            c("shopping-money-vocab", "Shopping & money", .vocabulary, .A2, ["numbers-time"],
              "Prices, paying, sizes and the words a shop actually uses."),
            c("travel-transport-vocab", "Travel & transport", .vocabulary, .A2, ["places-town-vocab"],
              "Tickets, platforms, luggage and getting from one place to another."),
            c("health-vocab", "Health & the doctor", .vocabulary, .A2, ["body-vocab"],
              "Symptoms, appointments and asking for something at the pharmacy."),
            c("daily-routine-vocab", "Daily routine", .vocabulary, .A2, ["reflexive-verbs"],
              "Describing an ordinary day, mostly with reflexive verbs."),
            c("leisure-sports-vocab", "Free time & sport", .vocabulary, .A2, ["common-verbs"],
              "Hobbies, sport and what you did at the weekend."),
            c("describing-people", "Describing people", .vocabulary, .A2, ["common-adjectives", "adjective-agreement"],
              "Appearance and character, with the adjectives agreeing as they go."),
            c("feelings-vocab", "Feelings & moods", .vocabulary, .A2, ["common-adjectives"],
              "Saying how you feel, from content to inquiet to énervé."),

            // MARK: A2 — how it sounds, and how you ask
            c("e-muet", "The mute e", .pronunciation, .A2, ["silent-final-consonants"],
              "The e that vanishes in ordinary speech: p'tit, j'te vois."),
            c("vowel-contrasts", "Vowel contrasts (u vs ou, é vs è)", .pronunciation, .A2, ["nasal-vowels"],
              "Hearing and making the pairs English doesn't have: tu / tout, les / lait."),
            c("rhythm-and-stress", "Rhythm & stress", .pronunciation, .A2, ["liaison"],
              "French leans on the end of a phrase, not on one syllable inside a word."),
            c("polite-requests", "Polite requests", .register, .A2, ["tu-vs-vous", "greetings-politeness"],
              "Softening an ask with je voudrais, pourriez-vous and s'il vous plaît."),

            // MARK: A2 — moved here (D2, owner decision 7 December 2026)
            c("imparfait", "Imparfait", .grammar, .A2, ["passe-compose-avoir"],
              "Describing ongoing or habitual past situations."),
            c("object-pronouns", "Object pronouns (le, la, lui, leur)", .grammar, .A2, ["subject-pronouns", "passe-compose-avoir"],
              "Replacing direct and indirect objects with pronouns."),
            c("savoir-vs-connaitre", "Savoir vs connaître", .vocabulary, .A2, ["present-irregular"],
              "Knowing a fact / how-to vs being familiar with something."),
            c("relative-qui-que", "Relative pronouns qui & que", .grammar, .A2, ["object-pronouns"],
              "Joining two clauses: qui when it's the subject, que when it's the object."),

            // MARK: A2 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("invitations-and-arrangements", "Invitations & arrangements", .phrasing, .A2, ["modal-verbs", "near-future", "days-months-seasons"],
              "Suggesting, accepting, declining, fixing a time and place, and apologising."),
            c("informal-messages", "Text messages & informal emails", .register, .A2, ["greetings-politeness", "tu-vs-vous"],
              "How informal messages open and close, and the common abbreviations of texting."),
            c("nature-and-animals-vocab", "Nature & animals", .vocabulary, .A2, ["weather-vocab"],
              "Animals, the countryside and the natural world."),
            c("dropped-ne-in-speech", "Negatives without ne in speech", .register, .A2, ["negation"],
              "Recognising that everyday speech often drops the ne of a negative, and knowing not to copy it in writing."),
            c("online-transactions", "Ordering & booking online", .phrasing, .A2, ["everyday-transactions", "shopping-money-vocab"],
              "Ordering goods, making a booking and following a website's simple instructions."),
            c("relaying-the-main-point", "Passing on the main point", .phrasing, .A2, ["relaying-simple-information", "everyday-connectors"],
              "Telling someone the main point of a short, simple text, message or announcement."),
            c("group-task-language", "Working on a task together", .phrasing, .A2, ["invitations-and-arrangements"],
              "Asking what others think, making suggestions and finding agreement in a simple shared task."),

            // MARK: B1 — higher dependents
            c("imparfait-vs-pc", "Imparfait vs passé composé", .grammar, .B1, ["imparfait", "passe-compose-etre"],
              "Choosing the right past tense for description vs events."),
            c("subjunctive-intro", "Subjunctive after il faut que", .grammar, .B1, ["present-irregular"],
              "Triggering the subjunctive with expressions of necessity."),
            c("spoken-fillers", "Spoken fillers (du coup, quoi)", .phrasing, .B1, ["everyday-connectors"],
              "Natural spoken connectors and discourse markers."),
            c("idioms", "Common idioms", .phrasing, .B1, ["everyday-vocab"],
              "Fixed expressions whose meaning isn't literal."),
            c("formal-register", "Formal vs informal register", .register, .B1, ["tu-vs-vous"],
              "Shifting tone and vocabulary for formal contexts."),

            // MARK: B1 — the pronoun system in full
            c("en-y-pronouns", "The pronouns en and y", .grammar, .B1, ["object-pronouns"],
              "Replacing de + something with en, and à + something with y."),
            c("pronoun-order", "Two pronouns at once", .grammar, .B1, ["object-pronouns", "en-y-pronouns"],
              "Je le lui donne — the fixed order object pronouns take in front of the verb."),
            c("imperative-with-pronouns", "Imperative with pronouns", .grammar, .B1, ["imperative", "object-pronouns"],
              "Donne-le-moi — and how the order flips back again in the negative."),
            c("possessive-pronouns", "Possessive pronouns (le mien)", .grammar, .B1, ["possessive-adjectives", "stressed-pronouns"],
              "Saying mine, yours and theirs without repeating the noun."),
            c("demonstrative-pronouns", "Demonstrative pronouns (celui, ce que)", .grammar, .B1, ["demonstrative-adjectives"],
              "celui, celle, ceux — and ce qui, ce que, ce dont for 'what'."),
            c("reversed-verbs-manquer-plaire", "Manquer, plaire and reversed subjects", .grammar, .B1, ["object-pronouns"],
              "Tu me manques means I miss you — French swaps the subject and the object round."),

            // MARK: B1 — joining clauses and asking properly
            c("relative-dont-ou", "Relative pronouns dont & où", .grammar, .B1, ["relative-qui-que"],
              "dont for verbs and nouns built with de, où for place and for time."),
            c("interrogative-pronouns", "Question pronouns (qui, que, lequel)", .grammar, .B1, ["questions", "relative-qui-que"],
              "qu'est-ce qui against qu'est-ce que, and lequel when there's a choice to make."),

            // MARK: B1 — the tense and mood system deepens
            c("plus-que-parfait", "Plus-que-parfait", .grammar, .B1, ["imparfait"],
              "The past behind the past: j'avais déjà mangé quand il est arrivé."),
            c("past-participle-agreement", "Past participle agreement", .grammar, .B1, ["passe-compose-etre", "object-pronouns"],
              "Agreeing the participle with être, and with a direct object that comes before the verb."),
            c("conditionnel-present", "Conditional", .grammar, .B1, ["futur-simple"],
              "Would: polite asks, wishes, and situations that aren't real."),
            c("si-clauses-present", "Si clauses: real conditions", .grammar, .B1, ["futur-simple"],
              "Si + present → future: what happens if it does happen."),
            c("si-clauses-imperfect", "Si clauses: unreal conditions", .grammar, .B1, ["si-clauses-present", "conditionnel-present", "imparfait"],
              "Si + imparfait → conditional: what would happen if it did."),
            c("future-after-quand", "Future after quand and dès que", .grammar, .B1, ["futur-simple"],
              "Quand j'aurai le temps — French uses the future where English keeps the present."),
            c("subjunctive-after-emotion", "Subjunctive after wanting, emotion & doubt", .grammar, .B1, ["subjunctive-intro"],
              "je veux que, je suis content que, je doute que — the triggers beyond il faut."),
            c("gerund-en-participle", "Gérondif (en + -ant)", .grammar, .B1, ["present-er-verbs", "present-ir-re-verbs"],
              "en faisant — doing one thing while, by, or on doing another."),
            c("infinitive-complements", "Verbs + à or de + infinitive", .grammar, .B1, ["modal-verbs"],
              "commencer à, essayer de, and the verbs that take the infinitive bare."),
            c("pronominal-verbs-uses", "Pronominal verbs beyond reflexive", .grammar, .B1, ["reflexive-verbs"],
              "Reciprocal (ils se parlent) and passive (ça se dit) uses of se."),
            c("impersonal-expressions", "Impersonal il", .grammar, .B1, ["il-faut-necessity"],
              "il pleut, il vaut mieux, il s'agit de — an il that stands for nobody."),
            c("negation-beyond-pas", "Negation beyond ne… pas", .grammar, .B1, ["negation", "de-after-negation"],
              "ne… jamais, rien, personne, plus, que — and where each half sits."),
            c("irregular-comparatives", "Meilleur vs mieux", .grammar, .B1, ["comparatives-superlatives"],
              "English says 'better' for both; French splits the adjective from the adverb."),
            c("written-homophones", "Homophones in writing", .grammar, .B1, ["accent-marks", "present-irregular", "possessive-adjectives"],
              "a and à, ou and où, ce and se, son and sont — same sound, different sentence."),

            // MARK: B1 — vocabulary that opens real topics
            c("work-and-study-vocab", "Talking about work", .vocabulary, .B1, ["jobs-vocab", "passe-compose-avoir"],
              "Your job, your studies, colleagues, meetings and pay."),
            c("technology-internet-vocab", "Technology & the internet", .vocabulary, .B1, ["everyday-vocab", "imperative"],
              "Phones, accounts, files and everything that happens online."),
            c("false-friends", "False friends", .vocabulary, .B1, ["everyday-vocab", "describing-people"],
              "Words that look English and aren't: actuellement, sensible, librairie."),
            c("leaving-verbs", "Partir, sortir, quitter, laisser", .vocabulary, .B1, ["common-verbs", "passe-compose-etre"],
              "Four French verbs where English only offers 'to leave'."),
            c("bringing-taking-verbs", "Apporter, amener, emporter, emmener", .vocabulary, .B1, ["common-verbs", "passe-compose-avoir"],
              "Bringing or taking, a thing or a person — French makes you choose both."),

            // MARK: B1 — sounding like the sentence you mean
            c("liaison-rules", "Liaison: compulsory, forbidden, optional", .pronunciation, .B1, ["liaison"],
              "Which links you must make, which you must never make, and which are a matter of style."),
            c("intonation", "Intonation", .pronunciation, .B1, ["rhythm-and-stress", "question-intonation"],
              "The melody that turns a statement into a question, or a request into an order."),
            c("sequencing-a-story", "Telling something in order", .phrasing, .B1, ["everyday-connectors", "imparfait-vs-pc"],
              "d'abord, ensuite, puis, enfin — holding a sequence of events together."),
            c("expressing-opinion", "Giving an opinion", .phrasing, .B1, ["everyday-connectors"],
              "je pense que, à mon avis, je trouve que — and what has to follow each one."),
            c("spoken-vs-written-french", "Spoken vs written French", .register, .B1, ["formal-register", "dropped-ne-in-speech"],
              "The dropped ne, on for nous, and questions asked by intonation alone."),

            // MARK: B1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("cause-and-consequence", "Cause & consequence", .phrasing, .B1, ["everyday-connectors"],
              "Giving reasons and results beyond the basic connectors."),
            c("complaints-and-problems", "Complaints & problems", .phrasing, .B1, ["polite-requests", "passe-compose-avoir"],
              "Explaining what is wrong, complaining and asking for it to be put right."),
            c("hopes-plans-ambitions", "Hopes, plans & ambitions", .phrasing, .B1, ["conditionnel-present", "futur-simple"],
              "Talking about wishes, intentions and plans."),
            c("reported-speech-present", "Reporting without a tense change", .grammar, .B1, ["questions", "possessive-adjectives"],
              "Reporting what someone says or asks with a present reporting verb, shifting pronouns but not tenses; relaying a message."),
            c("housing-vocab", "Housing", .vocabulary, .B1, ["home-vocab"],
              "Renting, moving and problems with a flat."),
            c("everyday-admin-vocab", "Everyday admin", .vocabulary, .B1, ["numbers-time", "polite-requests"],
              "Bank, post office, appointments and simple forms."),
            c("online-comments-and-replies", "Comments & replies online", .phrasing, .B1, ["expressing-opinion", "informal-messages"],
              "Commenting on posts about experiences and opinions, replying in some detail, and asking for clarification in a thread."),
            c("summarising-a-short-text", "Summarising a short text", .phrasing, .B1, ["relaying-the-main-point", "reported-speech-present"],
              "Passing on the information in a clear, well-structured text on a familiar subject."),
            c("checking-understanding", "Checking understanding", .phrasing, .B1, ["questions", "group-task-language"],
              "Repeating back, asking for clarification and confirming that everyone has understood."),
            c("informal-go-between", "Helping two people understand each other", .phrasing, .B1, ["reported-speech-present"],
              "Passing on in French the main sense of what someone said, for a person who could not follow it."),

            // MARK: B2 — the subjunctive completed
            c("subjunctive-after-conjunctions", "Subjunctive after conjunctions", .grammar, .B2, ["subjunctive-after-emotion"],
              "bien que, pour que, avant que, à moins que — conjunctions that force the mood."),
            c("subjunctive-past", "Past subjunctive", .grammar, .B2, ["subjunctive-after-conjunctions"],
              "qu'il ait fini — the subjunctive for something that is already done."),
            c("subjunctive-vs-indicative", "Subjunctive or indicative?", .grammar, .B2, ["subjunctive-after-conjunctions"],
              "je pense que against je ne pense pas que — where doubt tips the mood over."),

            // MARK: B2 — hypotheticals, reporting and the passive
            c("conditionnel-passe", "Past conditional", .grammar, .B2, ["conditionnel-present", "plus-que-parfait"],
              "J'aurais dû — what would have happened, and regret about what didn't."),
            c("si-clauses-past", "Si clauses: the past you can't change", .grammar, .B2, ["si-clauses-imperfect", "conditionnel-passe"],
              "Si + plus-que-parfait → past conditional: if I had known, I would have come."),
            c("reported-speech", "Reported speech", .grammar, .B2, ["plus-que-parfait", "conditionnel-present", "reported-speech-present"],
              "Il a dit qu'il viendrait — shifting the tense, the pronouns and the time words."),
            c("reported-questions", "Reported questions & orders", .grammar, .B2, ["reported-speech", "interrogative-pronouns"],
              "Il m'a demandé ce que je faisais, il m'a dit de partir."),
            c("passive-voice", "The passive", .grammar, .B2, ["past-participle-agreement"],
              "être + past participle, with par or de in front of the agent."),
            c("passive-alternatives", "What French uses instead of the passive", .grammar, .B2, ["passive-voice", "on-pronoun", "pronominal-verbs-uses"],
              "on, se faire and pronominal verbs, where English would reach for the passive."),
            c("causative-faire", "Faire + infinitive", .grammar, .B2, ["object-pronouns"],
              "Having something done: je fais réparer la voiture, je me fais couper les cheveux."),

            // MARK: B2 — precision in the sentence
            c("relative-lequel", "Relatives after a preposition (lequel)", .grammar, .B2, ["relative-dont-ou"],
              "la personne à laquelle, le sujet sur lequel, ce à quoi je pense."),
            c("futur-anterieur", "Future perfect", .grammar, .B2, ["futur-simple", "past-participle-agreement"],
              "Quand j'aurai fini — the future that is over before the other one starts."),
            c("participle-agreement-pronominal", "Agreement with pronominal verbs", .grammar, .B2, ["past-participle-agreement", "reflexive-verbs"],
              "elle s'est lavée, but elle s'est lavé les mains."),
            c("infinitive-clauses", "Avant de, après avoir + infinitive", .grammar, .B2, ["infinitive-complements"],
              "Where English uses -ing after a time word, French uses an infinitive."),
            c("adjective-position-meaning", "Adjectives that change meaning", .grammar, .B2, ["adjective-placement", "false-friends"],
              "un ancien élève against un bâtiment ancien — the position carries the meaning."),
            c("indefinite-pronouns", "Tout, chacun, n'importe quel", .grammar, .B2, ["demonstrative-pronouns"],
              "The indefinites: tout in all its forms, chacun, quelconque, n'importe quoi."),
            c("prepositions-nuance", "Prepositions with a fine edge", .grammar, .B2, ["prepositions-place-time", "infinitive-complements"],
              "en against dans for time, par against pour, and the preposition each verb insists on."),
            c("stylistic-inversion", "Inversion in writing", .grammar, .B2, ["questions", "spoken-vs-written-french"],
              "Peut-être a-t-il raison — the inversion that marks careful written French."),

            // MARK: B2 — vocabulary for opinions about the world
            c("news-and-media-vocab", "News & media", .vocabulary, .B2, ["everyday-vocab", "reported-speech"],
              "Following an article or a bulletin: what happened, to whom, and who says so."),
            c("society-politics-vocab", "Society & politics", .vocabulary, .B2, ["news-and-media-vocab"],
              "Elections, institutions, rights and the arguments that fill French media."),
            c("business-and-economy-vocab", "Work & the economy", .vocabulary, .B2, ["work-and-study-vocab"],
              "Companies, contracts, markets and money at a professional level."),
            c("science-environment-vocab", "Science & the environment", .vocabulary, .B2, ["news-and-media-vocab"],
              "Climate, energy, health and research as the press writes about them."),
            c("arts-culture-vocab", "Arts & culture", .vocabulary, .B2, ["everyday-vocab", "expressing-opinion"],
              "Books, films, exhibitions — and how to say what you thought of them."),
            c("word-building", "Word families & suffixes", .vocabulary, .B2, ["false-friends"],
              "Reading -tion, -ment, -eur and -able to work out a word you've never met."),

            // MARK: B2 — speech at speed
            c("spoken-reductions", "Fast speech reductions", .pronunciation, .B2, ["e-muet", "liaison-rules"],
              "chuis, t'as, y a, i'faut — what the words become at full speed."),
            c("linking-and-enchainement", "Enchaînement", .pronunciation, .B2, ["liaison-rules"],
              "Words running into each other so a whole phrase sounds like one long word."),

            // MARK: B2 — phrasing: saying it the way French says it
            c("verb-noun-collocations", "Collocations (prendre une décision)", .phrasing, .B2, ["idioms"],
              "The verb French puts with a noun: prendre une décision, faire attention, poser une question."),
            c("argument-connectors", "Connectors for an argument", .phrasing, .B2, ["everyday-connectors", "expressing-opinion"],
              "cependant, en revanche, néanmoins, d'ailleurs — the joints of a written argument."),
            c("structuring-an-argument", "Structuring an argument", .phrasing, .B2, ["argument-connectors"],
              "d'une part… d'autre part, en effet, ainsi — building a case that holds together."),
            c("hedging-and-nuance", "Hedging", .phrasing, .B2, ["conditionnel-present"],
              "il semblerait que, dans une certaine mesure, plutôt — saying it without committing to it."),
            c("polite-disagreement", "Disagreeing politely", .phrasing, .B2, ["expressing-opinion", "hedging-and-nuance"],
              "je ne suis pas convaincu, c'est discutable — pushing back without giving offence."),
            c("cleft-and-dislocation", "Emphasis (c'est… qui, moi, je…)", .phrasing, .B2, ["stressed-pronouns", "spoken-vs-written-french"],
              "French emphasises by moving words around, not by leaning on them."),
            c("reformulating", "Reformulating & summarising", .phrasing, .B2, ["argument-connectors"],
              "autrement dit, bref, c'est-à-dire — saying it again, shorter and clearer."),
            c("fixed-prepositional-phrases", "Set phrases built on prepositions", .phrasing, .B2, ["prepositions-nuance"],
              "en fonction de, à partir de, au fur et à mesure — learnt whole, never assembled."),

            // MARK: B2 — register you can choose
            c("soutenu-courant-familier", "The three registers", .register, .B2, ["formal-register"],
              "The same idea in soutenu, courant and familier — and what mixing them costs you."),
            c("professional-writing-register", "Professional email & letters", .register, .B2, ["formal-register", "polite-requests"],
              "How a work email opens, closes and keeps its distance."),

            // MARK: B2 — moved here (D2, owner decision 7 December 2026)
            c("passe-simple", "Passé simple", .grammar, .B2, ["imparfait-vs-pc", "stylistic-inversion"],
              "The written narrative past — il alla, ils furent — which you read but never speak."),
            c("conditional-of-report", "Conditional for unverified news", .grammar, .B2, ["conditionnel-present", "news-and-media-vocab"],
              "Le ministre aurait démissionné — the conditional that means 'reportedly'."),

            // MARK: B2 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("concession-and-opposition", "Conceding & contrasting", .phrasing, .B2, ["argument-connectors", "subjunctive-after-conjunctions"],
              "Conceding a point and contrasting two ideas, beyond what argument-connectors covers."),
            c("hypothesis-beyond-si", "Hypotheses without si", .grammar, .B2, ["si-clauses-past", "subjunctive-after-conjunctions"],
              "Conditions and hypotheses expressed with other conjunctions, the conditional or a gerund instead of si."),
            c("present-participle", "Present participle & verbal adjective", .grammar, .B2, ["gerund-en-participle"],
              "The present participle, as distinct from the gerund and from the verbal adjective that agrees."),
            c("nominalisation", "Nominalisation", .vocabulary, .B2, ["word-building"],
              "Turning verbs and adjectives into nouns, as written argument does."),
            c("online-collaboration", "Collaborating online", .phrasing, .B2, ["online-comments-and-replies", "polite-disagreement"],
              "Coordinating a group task in a thread or shared document: linking to others' contributions and sorting out misunderstandings."),
            c("relaying-detailed-arguments", "Relaying a text's arguments", .phrasing, .B2, ["summarising-a-short-text", "reformulating", "reported-speech"],
              "Passing on the detailed information and arguments of a complex text in your own field."),
            c("facilitating-a-discussion", "Facilitating a discussion", .phrasing, .B2, ["checking-understanding", "polite-disagreement"],
              "Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil."),

            // MARK: C1 — the literary and formal system
            c("literary-tenses", "The other literary tenses", .grammar, .C1, ["passe-simple", "subjunctive-past"],
              "Passé antérieur and the imperfect subjunctive, recognised in older or formal writing."),
            c("subjunctive-in-relative-clauses", "Subjunctive in relative clauses", .grammar, .C1, ["subjunctive-vs-indicative"],
              "je cherche quelqu'un qui sache — the mood admits the person may not exist."),
            c("subjunctive-after-superlative", "Subjunctive after a superlative", .grammar, .C1, ["subjunctive-vs-indicative", "comparatives-superlatives"],
              "le seul livre qui vaille — superlatives, le premier and le dernier take the subjunctive."),
            c("sequence-of-tenses", "Concordance des temps", .grammar, .C1, ["reported-speech", "subjunctive-past"],
              "Keeping every tense in step across a long, layered sentence."),
            c("ne-expletif", "The expletive ne", .grammar, .C1, ["subjunctive-after-conjunctions"],
              "The ne in avant qu'il ne parte that negates nothing at all."),
            c("soutenu-negation", "Ne on its own", .grammar, .C1, ["negation-beyond-pas", "soutenu-courant-familier"],
              "In careful French, pouvoir, savoir, oser and cesser are negated with ne alone."),
            c("participle-agreement-edge-cases", "Agreement: the hard cases", .grammar, .C1, ["participle-agreement-pronominal"],
              "With en, before an infinitive, and the fait / laissé rules natives argue about."),
            c("perception-and-causative-verbs", "Voir faire, entendre dire", .grammar, .C1, ["causative-faire"],
              "Perception verbs followed by an infinitive, and the word order they force."),
            c("aspectual-periphrases", "Aspect carried by verbs", .grammar, .C1, ["etre-en-train-de", "infinitive-clauses"],
              "se mettre à, être sur le point de, ne cesser de — aspect French carries with verbs, not tenses."),
            c("impersonal-soutenu", "Formal impersonal constructions", .grammar, .C1, ["impersonal-expressions", "soutenu-courant-familier"],
              "il convient de, il s'avère que, force est de constater."),

            // MARK: C1 — a lexicon with edges
            c("academic-lexicon", "Academic & formal vocabulary", .vocabulary, .C1, ["word-building"],
              "The words essays, reports and serious articles are actually built from."),
            c("administrative-french", "Administrative French", .vocabulary, .C1, ["professional-writing-register", "everyday-admin-vocab"],
              "The vocabulary of forms, contracts, la préfecture and la sécu."),
            c("proverbs-and-references", "Proverbs & cultural references", .vocabulary, .C1, ["idioms", "verb-noun-collocations"],
              "The sayings, films and history a French adult expects you to catch."),
            c("anglicisms-and-neologisms", "Anglicisms & new words", .vocabulary, .C1, ["false-friends", "word-building"],
              "Which English words French has taken, how it says them, and which it refuses."),
            c("french-varieties", "Varieties of French", .vocabulary, .C1, ["spoken-vs-written-french", "spoken-reductions"],
              "Québec, Belgium, Switzerland, West Africa — what changes and what doesn't."),
            c("synonym-precision", "Choosing between near-synonyms", .vocabulary, .C1, ["academic-lexicon"],
              "Where two French words translate one English word and only one of them fits."),

            // MARK: C1 — hearing everything
            c("expressive-intonation", "Intonation for attitude", .pronunciation, .C1, ["intonation", "spoken-reductions"],
              "The melody that carries irony, doubt, irritation or delight."),

            // MARK: C1 — phrasing that reads as native
            c("idiomatic-fluency", "Idiomatic phrasing", .phrasing, .C1, ["idioms", "verb-noun-collocations"],
              "Saying it the way it is said, rather than the way it translates."),
            c("irony-and-understatement", "Irony & understatement", .phrasing, .C1, ["expressive-intonation"],
              "Second degré and litote — ce n'est pas mauvais means it's very good."),
            c("written-cohesion", "Cohesion in writing", .phrasing, .C1, ["structuring-an-argument"],
              "Avoiding repetition with pronouns, synonyms and noun phrases that point back."),
            c("debate-and-persuasion", "Debating", .phrasing, .C1, ["structuring-an-argument", "polite-disagreement"],
              "Conceding a point, refuting one, and holding the floor while you do it."),
            c("storytelling-and-anecdote", "Telling an anecdote", .phrasing, .C1, ["sequencing-a-story", "spoken-fillers", "cleft-and-dislocation"],
              "Pacing, tenses and the small phrases that keep a listener with you."),

            // MARK: C1 — register, all the way down
            c("register-switching", "Switching register mid-conversation", .register, .C1, ["soutenu-courant-familier", "spoken-vs-written-french"],
              "Moving between registers as the room moves, without a false note."),
            c("argot-and-familiar-speech", "Familiar speech & argot", .register, .C1, ["soutenu-courant-familier"],
              "The everyday familiar lexicon, and what using it says about you."),
            c("verlan-and-youth-language", "Verlan & youth language", .register, .C1, ["argot-and-familiar-speech"],
              "How verlan is built — meuf, relou, chelou — and who actually says it."),
            c("strong-language-awareness", "Strong language", .register, .C1, ["argot-and-familiar-speech"],
              "What the taboo words really mean, and why recognising beats using them."),
            c("literary-and-journalistic-register", "Literary & journalistic style", .register, .C1, ["literary-tenses"],
              "The conventions of a novel, an editorial and a news report."),

            // MARK: C1 — added for the A1–C2 map (curriculum-map.md, D2, D3, D9)
            c("absolute-participial-clauses", "Absolute participle clauses", .grammar, .C1, ["present-participle", "past-participle-agreement"],
              "Participle clauses with their own subject, as in formal written narrative."),
            c("wordplay-and-humour", "Wordplay & humour", .phrasing, .C1, ["idiomatic-fluency", "written-homophones"],
              "Recognising and making puns and plays on words."),
            c("synthesis-of-sources", "Synthesising sources", .phrasing, .C1, ["relaying-detailed-arguments", "written-cohesion"],
              "Summarising and combining several documents into one coherent account."),
            c("online-tone-and-register", "Tone & register online", .register, .C1, ["online-collaboration", "register-switching"],
              "Reading the intent and implication behind online messages, and matching register to the platform and the reader."),
            c("steering-a-discussion", "Steering a discussion", .phrasing, .C1, ["facilitating-a-discussion", "debate-and-persuasion"],
              "Weighing up viewpoints, summarising what has been said and tactfully steering a group towards a conclusion."),
            c("explaining-cultural-references", "Explaining cultural references", .phrasing, .C1, ["proverbs-and-references", "facilitating-a-discussion"],
              "Explaining a cultural reference or an implicit meaning, and heading off a misunderstanding before it happens."),

            // MARK: C2 — moved here (D2, owner decision 7 December 2026)
            c("regional-accents", "Understanding accents", .pronunciation, .C2, ["intonation", "linking-and-enchainement"],
              "Marseille, Québec, Brussels — following French that doesn't come from the news."),

            // MARK: C2 — added for the A1–C2 map (curriculum-map.md, D1, D3, D9)
            c("written-narrative-tenses", "Writing in the literary tenses", .grammar, .C2, ["literary-tenses"],
              "Using the passé simple and passé antérieur actively and consistently in a written narrative."),
            c("literary-concession-and-hypothesis", "Formal concession & hypothesis", .grammar, .C2, ["concession-and-opposition", "hypothesis-beyond-si", "stylistic-inversion", "literary-tenses"],
              "The rarer concessive patterns (quelque… que, quoi que and their kin) and the inverted hypotheticals of formal writing."),
            c("nominal-style", "Nominal & verbless sentences", .grammar, .C2, ["nominalisation", "literary-and-journalistic-register"],
              "The noun-heavy style of headlines, notes and formal reports, and the verbless sentence used for effect."),
            c("connotation-and-nuance", "Connotation", .vocabulary, .C2, ["synonym-precision"],
              "The social and emotional charge of near-synonyms: pejorative, appreciative, dated or ironic."),
            c("rare-and-literary-lexicon", "Rare & literary words", .vocabulary, .C2, ["academic-lexicon"],
              "Low-frequency and literary vocabulary met in demanding reading, recognised rather than produced."),
            c("prosody-for-precision", "Prosody for precision", .pronunciation, .C2, ["expressive-intonation"],
              "Using stress, rhythm and intonation to make finer points of meaning clear."),
            c("fine-modification", "Finer shades of meaning", .phrasing, .C2, ["hedging-and-nuance", "synonym-precision"],
              "Degree adverbs, limiting clauses and modal nuance that pin a claim down exactly."),
            c("genre-conventions", "Genres & their structure", .phrasing, .C2, ["written-cohesion", "literary-and-journalistic-register"],
              "How a review, critique, report, formal letter and essay are organised, and writing each to its conventions."),
            c("self-repair-and-restructuring", "Restructuring mid-sentence", .phrasing, .C2, ["reformulating", "spoken-fillers"],
              "Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices."),
            c("allusion-and-wordplay", "Allusion & play with language", .phrasing, .C2, ["wordplay-and-humour", "proverbs-and-references"],
              "Catching and making allusions, twisted set phrases and jokes that rely on shared references."),
            c("social-meaning-of-variation", "What speech says about the speaker", .register, .C2, ["register-switching", "argot-and-familiar-speech"],
              "What word choice, grammar and pronunciation signal about a speaker's age, background and attitude."),
            c("institutional-and-diplomatic-register", "Institutional & diplomatic language", .register, .C2, ["administrative-french", "impersonal-soutenu"],
              "The language of official speeches, institutional statements and diplomatic letters, euphemism included."),
            c("explaining-how-a-text-works", "Explaining how a text works", .phrasing, .C2, ["synthesis-of-sources", "irony-and-understatement"],
              "Explaining how a text presents its facts and arguments: its evaluative slant, register, understatement and irony."),
            c("building-consensus", "Building consensus", .phrasing, .C2, ["steering-a-discussion"],
              "Guiding a discussion of complex, abstract topics: drawing out reasoning, then summarising, evaluating and linking contributions towards agreement."),
            c("cross-cultural-mediation", "Mediating between cultures", .register, .C2, ["explaining-cultural-references", "social-meaning-of-variation"],
              "Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences."),
            c("managing-online-friction", "Handling friction online", .phrasing, .C2, ["online-tone-and-register"],
              "Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting."),
        ]
    }()

    /// Quick lookup helper used by the offline heuristic tagger fallback.
    static let ids: Set<String> = Set(all.map { $0.id })

    /// The taxonomy by id (first wins, as everywhere else ids are indexed).
    private static let byId: [String: Concept] = Dictionary(all.map { ($0.id, $0) }, uniquingKeysWith: { a, _ in a })

    /// The taxonomy's level for a concept id, nil for an id it does not define.
    static func level(of id: String) -> CEFRLevel? { byId[id]?.cefrLevel }

    // MARK: Refreshing stored concepts

    /// Stored concepts brought in line with this taxonomy, for `AppStore` to run on
    /// every load and every applied cloud snapshot.
    ///
    /// A stored concept is a copy of its taxonomy entry plus the learner's evidence,
    /// so a device that saved it before a change keeps the old name, band and
    /// prerequisites until something replaces them: appending only the missing ids
    /// left the 17 concepts re-levelled on 7 December 2026 at their old band on
    /// every existing install, and on every device that restored an older cloud
    /// snapshot. Here the taxonomy-owned fields (name, category, CEFR level,
    /// prerequisites, description) are refreshed for every id the taxonomy defines,
    /// including an id the on-device tagger proposed before the taxonomy adopted it;
    /// everything else on the stored concept is learner state and is kept exactly as
    /// it was. Concepts the taxonomy does not define (tagger-proposed) are untouched,
    /// stored order is kept, and taxonomy concepts the record lacks are appended.
    static func refreshed(_ stored: [Concept]) -> [Concept] {
        var result = stored.map { concept -> Concept in
            guard let entry = byId[concept.id] else { return concept }
            var updated = concept
            updated.name = entry.name
            updated.category = entry.category
            updated.cefrLevel = entry.cefrLevel
            updated.prerequisites = entry.prerequisites
            updated.description = entry.description
            updated.productive = entry.productive
            return updated
        }
        let present = Set(stored.map { $0.id })
        result.append(contentsOf: all.filter { !present.contains($0.id) })
        return result
    }

    /// Recognition-only concepts of this map (the per-concept `productive` flag, wave 4;
    /// owner, 8 December 2026: "a grammar form that is correct but rarely produced in real
    /// native speech is taught for recognition only … French passé simple"). Read, never
    /// spoken: the written narrative past and the other literary tenses. Mastered on
    /// recognition and comprehension evidence (`MasteryRule`); never asked for in production.
    /// Writing in those tenses is its own, productive concept (`written-narrative-tenses`).
    static let recognitionOnlyIds: Set<String> = ["passe-simple", "literary-tenses"]

    /// The A1 base concepts that define "the basics" — used as the coverage proxy
    /// for the readiness gate and as the Foundation track's spine. Only vocabulary,
    /// grammar and core greetings count: pronunciation roots are excluded because a
    /// text placement test can't fairly judge them. This now spans the full A1 set
    /// (vocabulary themes + core grammar), so reading unlocks only once a learner has
    /// genuinely built the basics — not just the original 9-skill sliver.
    /// Deliberately NOT widened to the concepts re-levelled to A1 on 7 December 2026:
    /// it is the reading-unlock gate, and that is an open owner question
    /// (curriculum-map.md, companion change 5).
    static let baseConceptIds: Set<String> = [
        // Core A1 grammar
        "definite-articles", "indefinite-articles", "noun-gender", "subject-pronouns",
        "present-er-verbs", "present-irregular", "basic-prepositions", "plurals",
        "negation", "questions", "possessive-adjectives", "c-est-il-y-a",
        // A1 vocabulary themes
        "everyday-vocab", "numbers-time", "family-vocab", "food-drink-vocab",
        "home-vocab", "colors-vocab", "body-vocab", "clothing-vocab", "weather-vocab",
        "places-town-vocab", "directions-vocab", "jobs-vocab", "days-months-seasons",
        "common-adjectives", "common-verbs",
        // Core greetings (taught in Foundation; not seeded by the text test)
        "greetings-politeness",
    ]
}
