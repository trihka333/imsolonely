import UIKit

final class KeyboardViewController: UIInputViewController {
    private var buffer: String = ""
    private lazy var matcher = TriggerMatcher(triggers: TriggerStore.load())
    private let haptics = Haptics()

    private let keysRow1 = ["й","ц","у","к","е","н","г","ш","щ","з"]
    private let keysRow2 = ["х","ъ","ф","ы","в","а","п","р","о","л"]
    private let keysRow3 = ["д","ж","э","я","ч","с","м","и","т","ь"]

    override func viewDidLoad() {
        super.viewDidLoad()
        haptics.prepare()
        setupKeyboard()
    }

    private func setupKeyboard() {
        view.backgroundColor = .systemBackground
        let v = UIStackView()
        v.axis = .vertical
        v.alignment = .fill
        v.distribution = .fillEqually
        v.spacing = 6
        v.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(v)
        NSLayoutConstraint.activate([
            v.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 6),
            v.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -6),
            v.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            v.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8)
        ])

        addRow(keysRow1, to: v)
        addRow(keysRow2, to: v)
        addRowWithControls(keysRow3, to: v)
    }

    private func addRow(_ chars: [String], to stack: UIStackView) {
        let row = UIStackView()
        row.axis = .horizontal
        row.alignment = .fill
        row.distribution = .fillEqually
        row.spacing = 6
        for ch in chars {
            row.addArrangedSubview(makeKey(title: ch) { [weak self] in self?.tap(ch) })
        }
        stack.addArrangedSubview(row)
    }

    private func addRowWithControls(_ chars: [String], to stack: UIStackView) {
        let row = UIStackView()
        row.axis = .horizontal
        row.alignment = .fill
        row.spacing = 6

        let deleteKey = makeSystemKey(title: "⌫") { [weak self] in self?.backspace() }
        let spaceKey  = makeSystemKey(title: "space") { [weak self] in self?.tap(" ") }
        let enterKey  = makeSystemKey(title: "↵") { [weak self] in self?.tap("\n") }

        row.addArrangedSubview(deleteKey)
        for ch in chars { row.addArrangedSubview(makeKey(title: ch) { [weak self] in self?.tap(ch) }) }
        row.addArrangedSubview(spaceKey)
        row.addArrangedSubview(enterKey)

        stack.addArrangedSubview(row)
    }

    private func makeKey(title: String, action: @escaping () -> Void) -> UIView {
        let b = UIButton(type: .system)
        b.setTitle(title, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 20)
        b.backgroundColor = .secondarySystemBackground
        b.layer.cornerRadius = 8
        b.addAction(UIAction { _ in action() }, for: .primaryActionTriggered)
        return b
    }

    private func makeSystemKey(title: String, action: @escaping () -> Void) -> UIView {
        let v = makeKey(title: title, action: action)
        v.backgroundColor = .tertiarySystemBackground
        return v
    }

    private func tap(_ s: String) {
        textDocumentProxy.insertText(s)
        for ch in s { // feed matcher per character
            if matcher.updateAndShouldFire(buffer: &buffer, newChar: ch) {
                haptics.tick()
                BannerPresenter.present(over: view, text: Config.bannerText)
            }
        }
    }

    private func backspace() {
        textDocumentProxy.deleteBackward()
        if !buffer.isEmpty { buffer.removeLast() }
    }
}
