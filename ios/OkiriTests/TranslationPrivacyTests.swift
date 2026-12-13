import Foundation
import Testing
@testable import Okiri

@MainActor
struct TranslationPrivacyTests {
    @Test func typedSentencesStayInMemoryAndOldLookupsCannotSurviveReset() {
        let disk = ScratchDefaults()
        disk.defaults.set(Data("previous translations".utf8), forKey: "translation_cache_local_v1")
        let cache = TranslationCache(defaults: disk.defaults)
        #expect(disk.defaults.data(forKey: "translation_cache_local_v1") == nil)
        let session = cache.generation
        let payload = ["translation": "sensitive result"]
        cache.store(key: "typed", payload: payload, glossary: false, generation: session)
        #expect(cache.cached(key: "typed", glossary: false) == payload)
        let fresh = TranslationCache(defaults: disk.defaults)
        #expect(fresh.cached(key: "typed", glossary: false) == nil)
        cache.store(key: "word", payload: ["translation": "meaning"], glossary: true, generation: session)
        #expect(fresh.cached(key: "word", glossary: true)?["translation"] == "meaning")
        cache.clear()
        cache.store(key: "late", payload: payload, glossary: true, generation: session)
        #expect(cache.cached(key: "late", glossary: true) == nil)
        #expect(cache.cached(key: "typed", glossary: false) == nil)
        #expect(fresh.cached(key: "word", glossary: true) == nil)
    }
}
