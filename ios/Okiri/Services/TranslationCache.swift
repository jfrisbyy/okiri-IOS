//  TranslationCache.swift
//  Glosses stay available on this device. Free-form sentence translations are
//  session-only. The legacy anonymous translation table was closed by 0020.
import CryptoKit
import Foundation

@MainActor
final class TranslationCache {
    static let shared = TranslationCache(defaults: .standard)
    private let defaults: UserDefaults
    private let localKey = "translation_glosses_v2"
    private(set) var generation = UUID()
    private var sentences = LocalStore()

    init(defaults: UserDefaults) {
        self.defaults = defaults
        // The old store mixed anonymous cloud responses with typed translations.
        defaults.removeObject(forKey: "translation_cache_local_v1")
    }

    func clear() {
        generation = UUID()
        sentences = LocalStore()
        defaults.removeObject(forKey: localKey)
    }

    // MARK: Fingerprint

    /// A stable, normalized fingerprint of the lookup so identical taps collapse
    /// to one cache entry — context-aware, so the same word in a clearly
    /// different sentence is stored separately. Callers pass the CONTAINING
    /// SENTENCE (`SentenceExtractor.sentence(containing:in:)`), never a whole
    /// article, so the same word in the same sentence always hits (E5).
    nonisolated static func fingerprint(kind: String, term: String, context: String, direction: String) -> String {
        let raw = "\(kind)|\(direction)|\(normalize(term))|\(normalize(context))"
        let digest = SHA256.hash(data: Data(raw.utf8))
        return digest.map { String(format: "%02x", $0) }.joined()
    }

    nonisolated private static func normalize(_ value: String) -> String {
        let lowered = value.lowercased()
        let collapsed = lowered
            .components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
            .joined(separator: " ")
        let trimChars = CharacterSet(charactersIn: " \"'`.,!?;:()[]{}«»…—–-")
        return collapsed.trimmingCharacters(in: trimChars)
    }

    private struct LocalStore: Codable {
        var order: [String] = []
        var items: [String: [String: String]] = [:]

        mutating func insert(_ payload: [String: String], key: String) {
            order.removeAll { $0 == key }
            order.append(key)
            items[key] = payload
            while order.count > Tuning.translationCacheLocalLimit {
                items[order.removeFirst()] = nil
            }
        }
    }

    private func loadGlossary() -> LocalStore {
        guard let data = defaults.data(forKey: localKey),
              let result = try? JSONDecoder().decode(LocalStore.self, from: data) else { return LocalStore() }
        return result
    }

    func cached(key: String, glossary: Bool) -> [String: String]? {
        glossary ? loadGlossary().items[key] : sentences.items[key]
    }

    func store(key: String, payload: [String: String], glossary: Bool, generation: UUID) {
        guard generation == self.generation,
              payload.values.contains(where: { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) else { return }
        if glossary {
            var content = loadGlossary()
            content.insert(payload, key: key)
            if let data = try? JSONEncoder().encode(content) { defaults.set(data, forKey: localKey) }
        } else {
            sentences.insert(payload, key: key)
        }
    }
}
