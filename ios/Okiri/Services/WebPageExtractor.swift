//
//  WebPageExtractor.swift
//  Okiri
//
//  A web result opens in the app's own reader (tap-to-translate, Key Vocabulary)
//  when its text can be read out of the page, and in the in-app browser when it
//  cannot (docs/redesign-pass3-notes.md: "Pages that block extraction open in an
//  in-app browser"). This decides which, from the page's HTML, on the device:
//
//    • scripts, styles, navigation, headers, footers, forms and comments go;
//    • the page's <article> (the longest one), else <main>, else <body>, is read;
//    • headings (h1–h3) become "## " lines and paragraphs (p, blockquote, long list
//      items) become lines, in page order — the reader's own block format;
//    • entities are decoded and whitespace collapsed;
//    • fewer than `smartSearchReaderMinChars` of paragraph text (a paywall, an app
//      shell, a consent wall) is `.blocked`.
//
//  Pure and network-free: `SmartSearchPageLoader` fetches, this only reads text.
//  Nothing is invented: every line is the page's own.
//

import Foundation

/// A page the reader can show.
nonisolated struct WebPageArticle: Hashable, Sendable {
    let title: String
    /// The site's own name (og:site_name), when it gives one.
    let siteName: String?
    /// The page's lead image (og:image), https only.
    let imageUrl: String?
    /// Lines in the reader's format ("## " headings, paragraphs).
    let body: String
}

nonisolated enum WebPageExtraction: Hashable, Sendable {
    case readable(WebPageArticle)
    /// Too little readable text: open the page in the in-app browser instead.
    case blocked
}

nonisolated enum WebPageExtractor {
    static func extract(html raw: String,
                        minChars: Int = Tuning.smartSearchReaderMinChars,
                        minParagraphChars: Int = Tuning.smartSearchReaderMinParagraphChars,
                        maxChars: Int = Tuning.smartSearchReaderMaxChars) -> WebPageExtraction {
        var html = raw
        html = replacing(#"<!--[\s\S]*?-->"#, in: html, with: " ")
        let dropped = "script|style|noscript|svg|nav|header|footer|aside|form|iframe|button|select|template|figure"
        html = replacing("<(\(dropped))\\b[^>]*>[\\s\\S]*?</\\1\\s*>", in: html, with: " ")

        let title = meta("og:title", in: html) ?? tagText("title", in: html) ?? tagText("h1", in: html) ?? ""
        let siteName = meta("og:site_name", in: html)
        let image = meta("og:image", in: html).flatMap { $0.hasPrefix("https://") ? $0 : nil }

        let scope = longestBlock("article", in: html) ?? longestBlock("main", in: html) ?? longestBlock("body", in: html) ?? html
        var lines: [String] = []
        var paragraphChars = 0
        var total = 0
        for (tag, inner) in blocks(in: scope) {
            let text = clean(inner)
            guard !text.isEmpty else { continue }
            let line: String
            if tag.hasPrefix("h") {
                guard text.count >= 3, text.count <= 140, text != clean(title) else { continue }
                line = "## \(text)"
            } else {
                guard text.count >= minParagraphChars else { continue }
                line = tag == "li" ? "- \(text)" : text
                paragraphChars += text.count
            }
            if total + line.count > maxChars { break }
            if lines.last != line { lines.append(line) }
            total += line.count + 2
        }
        // A trailing heading with nothing under it carries nothing.
        while let last = lines.last, last.hasPrefix("## ") { lines.removeLast() }
        guard paragraphChars >= minChars else { return .blocked }
        return .readable(WebPageArticle(title: clean(title), siteName: siteName.map(clean), imageUrl: image,
                                        body: lines.joined(separator: "\n\n")))
    }

    // MARK: Pieces

    /// (tag, inner HTML) of every h1–h3, p, blockquote and li, in page order.
    static func blocks(in html: String) -> [(String, String)] {
        guard let regex = try? NSRegularExpression(pattern: #"<(h[1-3]|p|blockquote|li)\b[^>]*>([\s\S]*?)</\1\s*>"#,
                                                   options: [.caseInsensitive]) else { return [] }
        let ns = html as NSString
        return regex.matches(in: html, range: NSRange(location: 0, length: ns.length)).map {
            (ns.substring(with: $0.range(at: 1)).lowercased(), ns.substring(with: $0.range(at: 2)))
        }
    }

    /// The longest <tag>…</tag> block's inner HTML, or nil.
    static func longestBlock(_ tag: String, in html: String) -> String? {
        guard let regex = try? NSRegularExpression(pattern: "<\(tag)\\b[^>]*>([\\s\\S]*?)</\(tag)\\s*>",
                                                   options: [.caseInsensitive]) else { return nil }
        let ns = html as NSString
        let inner = regex.matches(in: html, range: NSRange(location: 0, length: ns.length))
            .map { ns.substring(with: $0.range(at: 1)) }
        return inner.max { $0.count < $1.count }
    }

    /// A <meta property|name="key" content="…"> value, decoded; nil when absent or empty.
    static func meta(_ key: String, in html: String) -> String? {
        let escaped = NSRegularExpression.escapedPattern(for: key)
        let patterns = [
            "<meta[^>]+(?:property|name)\\s*=\\s*[\"']\(escaped)[\"'][^>]*content\\s*=\\s*[\"']([^\"']*)[\"']",
            "<meta[^>]+content\\s*=\\s*[\"']([^\"']*)[\"'][^>]*(?:property|name)\\s*=\\s*[\"']\(escaped)[\"']",
        ]
        for pattern in patterns {
            if let value = firstCapture(pattern, in: html).map(decodeEntities)?.trimmingCharacters(in: .whitespacesAndNewlines),
               !value.isEmpty { return value }
        }
        return nil
    }

    /// The text of the first <tag>, cleaned; nil when absent or empty.
    static func tagText(_ tag: String, in html: String) -> String? {
        guard let inner = firstCapture("<\(tag)\\b[^>]*>([\\s\\S]*?)</\(tag)\\s*>", in: html) else { return nil }
        let text = clean(inner)
        return text.isEmpty ? nil : text
    }

    /// Tags stripped, entities decoded, whitespace (no-break spaces included) collapsed.
    static func clean(_ fragment: String) -> String {
        let noTags = replacing("<br\\s*/?>", in: fragment, with: " ")
        let stripped = replacing("<[^>]+>", in: noTags, with: "")
        return decodeEntities(stripped)
            .split(whereSeparator: { $0.isWhitespace })
            .joined(separator: " ")
    }

    /// Named entities the web commonly uses, and every numeric one.
    static func decodeEntities(_ text: String) -> String {
        guard text.contains("&") else { return text }
        var out = text
        if let regex = try? NSRegularExpression(pattern: "&#(x[0-9a-fA-F]+|[0-9]+);") {
            let ns = out as NSString
            var result = ""
            var last = 0
            for m in regex.matches(in: out, range: NSRange(location: 0, length: ns.length)) {
                result += ns.substring(with: NSRange(location: last, length: m.range.location - last))
                let code = ns.substring(with: m.range(at: 1))
                let value = code.hasPrefix("x") || code.hasPrefix("X") ? UInt32(code.dropFirst(), radix: 16) : UInt32(code)
                if let value, let scalar = Unicode.Scalar(value) { result.unicodeScalars.append(scalar) }
                last = m.range.location + m.range.length
            }
            result += ns.substring(from: last)
            out = result
        }
        for (name, value) in namedEntities { out = out.replacingOccurrences(of: name, with: value) }
        return out
    }

    /// `&amp;` last, so "&amp;lt;" reads "&lt;" rather than "<".
    static let namedEntities: [(String, String)] = [
        ("&nbsp;", " "), ("&lt;", "<"), ("&gt;", ">"), ("&quot;", "\""), ("&apos;", "'"), ("&rsquo;", "\u{2019}"),
        ("&lsquo;", "\u{2018}"), ("&rdquo;", "\u{201D}"), ("&ldquo;", "\u{201C}"), ("&laquo;", "\u{00AB}"),
        ("&raquo;", "\u{00BB}"), ("&hellip;", "\u{2026}"), ("&ndash;", "\u{2013}"), ("&mdash;", "\u{2014}"),
        ("&eacute;", "\u{00E9}"), ("&egrave;", "\u{00E8}"), ("&ecirc;", "\u{00EA}"), ("&euml;", "\u{00EB}"),
        ("&agrave;", "\u{00E0}"), ("&acirc;", "\u{00E2}"), ("&ccedil;", "\u{00E7}"), ("&icirc;", "\u{00EE}"),
        ("&iuml;", "\u{00EF}"), ("&ocirc;", "\u{00F4}"), ("&ugrave;", "\u{00F9}"), ("&ucirc;", "\u{00FB}"),
        ("&uuml;", "\u{00FC}"), ("&oelig;", "\u{0153}"), ("&Eacute;", "\u{00C9}"), ("&Agrave;", "\u{00C0}"),
        ("&Ccedil;", "\u{00C7}"), ("&euro;", "\u{20AC}"), ("&amp;", "&"),
    ]

    private static func firstCapture(_ pattern: String, in text: String) -> String? {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return nil }
        let ns = text as NSString
        guard let m = regex.firstMatch(in: text, range: NSRange(location: 0, length: ns.length)), m.numberOfRanges > 1,
              m.range(at: 1).location != NSNotFound else { return nil }
        return ns.substring(with: m.range(at: 1))
    }

    private static func replacing(_ pattern: String, in text: String, with template: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return text }
        let ns = text as NSString
        return regex.stringByReplacingMatches(in: text, range: NSRange(location: 0, length: ns.length), withTemplate: template)
    }

    /// The page's text from its bytes: the charset the response or the page names, else UTF-8, else Latin-1.
    static func decode(_ data: Data, contentType: String?) -> String? {
        let declared = (contentType ?? "").lowercased()
        let head = String(decoding: data.prefix(2048), as: UTF8.self).lowercased()
        let latin = ["iso-8859-1", "latin1", "windows-1252"].contains { declared.contains($0) || head.contains("charset=\($0)") }
        if !latin, let utf8 = String(data: data, encoding: .utf8) { return utf8 }
        return String(data: data, encoding: .windowsCP1252) ?? String(data: data, encoding: .isoLatin1)
    }
}
