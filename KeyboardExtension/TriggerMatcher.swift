import Foundation

final class TriggerMatcher {
    private let triggers: [String]
    private let maxTriggerLen: Int
    private var lastFireAt: Date = .distantPast

    init(triggers: [String]) {
        self.triggers = triggers.map { $0.lowercased() }
        self.maxTriggerLen = self.triggers.map { $0.count }.max() ?? 64
    }

    func updateAndShouldFire(buffer: inout String, newChar: Character) -> Bool {
        buffer.append(newChar)
        if buffer.count > maxTriggerLen + Config.bufferPadding {
            buffer.removeFirst(buffer.count - (maxTriggerLen + Config.bufferPadding))
        }
        let hay = buffer.lowercased()
        let hit = triggers.contains { hay.contains($0) }
        let cooldown = Date().timeIntervalSince(lastFireAt) > Config.debounceSeconds
        if hit && cooldown {
            lastFireAt = Date()
            return true
        }
        return false
    }
}
