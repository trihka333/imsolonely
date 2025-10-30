import Foundation

enum TriggerStore {
    static func load() -> [String] {
        let bundles: [Bundle] = [Bundle.main]
        for bundle in bundles {
            if let url = bundle.url(forResource: "triggers", withExtension: "txt") {
                if let data = try? Data(contentsOf: url), let text = String(data: data, encoding: .utf8) {
                    let lines = text.components(separatedBy: .newlines)
                    var unique = Set<String>()
                    for raw in lines {
                        let norm = normalize(raw)
                        if !norm.isEmpty { unique.insert(norm) }
                    }
                    return Array(unique)
                }
            }
        }
        return []
    }

    private static func normalize(_ line: String) -> String {
        var s = line.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("- ") { s.removeFirst(2) }
        let quoteChars = CharacterSet(charactersIn: "\"“”„«»'")
        s = s.trimmingCharacters(in: quoteChars)
        s = s.lowercased()
        return s
    }
}


