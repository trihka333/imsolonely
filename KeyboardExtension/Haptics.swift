import UIKit

final class Haptics {
    private let generator = UIImpactFeedbackGenerator(style: .light)
    func prepare() { generator.prepare() }
    func tick() { generator.impactOccurred() }
}
