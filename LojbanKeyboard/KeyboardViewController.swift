import UIKit

struct Word: Decodable {
    let w: String
    let d: String
}

final class KeyboardViewController: UIInputViewController {
    private var words: [Word] = []
    private var currentWord = ""
    private var pinnedDefinition: String?

    private let candidateBar = UIStackView()
    private let definitionLabel = UILabel()

    // 候補バー34 + 定義32 + キー44×4行 + 間隔6×5 + 上下余白4×2
    private let normalDefinitionHeight: CGFloat = 32
    private let normalKeyboardHeight: CGFloat = 280
    private var definitionHeightConstraint: NSLayoutConstraint?
    private var keyboardHeightConstraint: NSLayoutConstraint?

    // QWERTY without h/q/w; apostrophe on main layer
    private let rows: [[String]] = [
        ["'", "e", "r", "t", "y", "u", "i", "o", "p"],
        ["a", "s", "d", "f", "g", "j", "k", "l"],
        ["z", "x", "c", "v", "b", "n", "m", ",", "."],
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        loadWords()
        buildUI()
    }

    private func loadWords() {
        guard let url = Bundle.main.url(forResource: "words", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([Word].self, from: data)
        else {
            print("LojbanKeyboard: failed to load words.json")
            definitionLabel.text = "words.json の読み込みに失敗しました"
            return
        }
        words = decoded
    }

    private func buildUI() {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 4),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -4),
            stack.topAnchor.constraint(equalTo: view.topAnchor, constant: 4),
            stack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -4),
        ])

        candidateBar.axis = .horizontal
        candidateBar.spacing = 6
        candidateBar.distribution = .fillEqually
        candidateBar.heightAnchor.constraint(equalToConstant: 34).isActive = true
        stack.addArrangedSubview(candidateBar)

        definitionLabel.font = .systemFont(ofSize: 12)
        definitionLabel.textColor = .secondaryLabel
        definitionLabel.numberOfLines = 2
        definitionLabel.lineBreakMode = .byTruncatingTail
        definitionLabel.minimumScaleFactor = 0.85
        definitionLabel.adjustsFontSizeToFitWidth = true
        let definitionHeight = definitionLabel.heightAnchor
            .constraint(equalToConstant: normalDefinitionHeight)
        definitionHeight.isActive = true
        definitionHeightConstraint = definitionHeight
        stack.addArrangedSubview(definitionLabel)

        // 長押しで定義を全文表示するとき、キーボード自体の高さも一緒に伸ばす。
        // 定義ラベルの高さだけ変えても、固定された全体の高さの中で潰れてしまう。
        let keyboardHeight = view.heightAnchor
            .constraint(equalToConstant: normalKeyboardHeight)
        keyboardHeight.priority = .defaultHigh
        keyboardHeight.isActive = true
        keyboardHeightConstraint = keyboardHeight

        for row in rows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 4
            rowStack.distribution = .fillEqually
            for key in row {
                rowStack.addArrangedSubview(makeKey(key))
            }
            stack.addArrangedSubview(rowStack)
        }

        let bottom = UIStackView()
        bottom.axis = .horizontal
        bottom.spacing = 4
        bottom.distribution = .fillEqually

        let globe = UIButton(type: .system)
        globe.setTitle("🌐", for: .normal)
        globe.addTarget(self, action: #selector(handleInputModeList(from:with:)), for: .allTouchEvents)
        bottom.addArrangedSubview(globe)

        bottom.addArrangedSubview(makeKey(" ", title: "space"))
        bottom.addArrangedSubview(makeKey("\n", title: "return"))

        let delete = UIButton(type: .system)
        delete.setTitle("⌫", for: .normal)
        delete.addTarget(self, action: #selector(deleteBackward), for: .touchUpInside)
        bottom.addArrangedSubview(delete)

        stack.addArrangedSubview(bottom)
        updateCandidates()
    }

    private func makeKey(_ key: String, title: String? = nil) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title ?? key, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 20)
        button.backgroundColor = .secondarySystemBackground
        button.layer.cornerRadius = 6
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        button.accessibilityIdentifier = key
        button.addTarget(self, action: #selector(keyTapped(_:)), for: .touchUpInside)
        return button
    }

    private func isLojbanWordChar(_ ch: Character) -> Bool {
        ("a"..."z").contains(ch) || ch == "'"
    }

    override func textDidChange(_ textInput: UITextInput?) {
        super.textDidChange(textInput)
        syncCurrentWord()
    }

    override func selectionDidChange(_ textInput: UITextInput?) {
        super.selectionDidChange(textInput)
        syncCurrentWord()
    }

    private func syncCurrentWord() {
        let before = textDocumentProxy.documentContextBeforeInput ?? ""
        let prefix = String(before.reversed().prefix { isLojbanWordChar($0) }.reversed())
        if prefix != currentWord {
            pinnedDefinition = nil
        }
        currentWord = prefix
        updateCandidates()
    }

    @objc private func keyTapped(_ sender: UIButton) {
        guard let key = sender.accessibilityIdentifier else { return }
        pinnedDefinition = nil
        textDocumentProxy.insertText(key)
        syncCurrentWord()
    }

    @objc private func deleteBackward() {
        pinnedDefinition = nil
        textDocumentProxy.deleteBackward()
        syncCurrentWord()
    }

    private func updateCandidates() {
        candidateBar.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let matches: [Word]
        if currentWord.isEmpty {
            matches = []
        } else {
            matches = Array(words.filter { $0.w.hasPrefix(currentWord) }.prefix(4))
        }

        for word in matches {
            let button = UIButton(type: .system)
            button.setTitle(word.w, for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
            button.backgroundColor = .tertiarySystemBackground
            button.layer.cornerRadius = 6
            button.accessibilityIdentifier = word.w
            button.addTarget(self, action: #selector(candidateTapped(_:)), for: .touchUpInside)

            let longPress = UILongPressGestureRecognizer(
                target: self,
                action: #selector(candidateLongPressed(_:))
            )
            button.addGestureRecognizer(longPress)
            candidateBar.addArrangedSubview(button)
        }

        if let pinned = pinnedDefinition {
            definitionLabel.numberOfLines = 0
            definitionLabel.text = pinned
            setDefinitionHeight(expandedText: pinned)
        } else if let first = matches.first {
            definitionLabel.numberOfLines = 2
            definitionLabel.text = "\(first.w): \(first.d)"
            setDefinitionHeight(expandedText: nil)
        } else {
            definitionLabel.numberOfLines = 2
            definitionLabel.text = ""
            setDefinitionHeight(expandedText: nil)
        }
    }

    /// expandedText があるときは、その全文が入る高さまで定義欄と
    /// キーボード全体を伸ばす。nil のときは通常の高さに戻す。
    private func setDefinitionHeight(expandedText: String?) {
        let height: CGFloat
        if let text = expandedText {
            let width = max(view.bounds.width - 8, 100)
            let rect = (text as NSString).boundingRect(
                with: CGSize(width: width, height: .greatestFiniteMagnitude),
                options: [.usesLineFragmentOrigin, .usesFontLeading],
                attributes: [.font: definitionLabel.font as Any],
                context: nil
            )
            height = min(max(ceil(rect.height) + 4, normalDefinitionHeight), 112)
        } else {
            height = normalDefinitionHeight
        }
        guard definitionHeightConstraint?.constant != height else { return }
        definitionHeightConstraint?.constant = height
        keyboardHeightConstraint?.constant =
            normalKeyboardHeight + (height - normalDefinitionHeight)
        view.layoutIfNeeded()
    }

    @objc private func candidateTapped(_ sender: UIButton) {
        guard let word = sender.accessibilityIdentifier else { return }

        let before = textDocumentProxy.documentContextBeforeInput ?? ""
        if !currentWord.isEmpty && before.hasSuffix(currentWord) {
            for _ in currentWord {
                textDocumentProxy.deleteBackward()
            }
        }

        let after = textDocumentProxy.documentContextAfterInput ?? ""
        let needsSpaceAfter: Bool
        if let firstAfter = after.first {
            needsSpaceAfter = !firstAfter.isWhitespace && firstAfter != "." && firstAfter != ","
        } else {
            needsSpaceAfter = true
        }

        let insertion = needsSpaceAfter ? (word + " ") : word
        pinnedDefinition = nil
        textDocumentProxy.insertText(insertion)
        syncCurrentWord()
    }

    @objc private func candidateLongPressed(_ gesture: UILongPressGestureRecognizer) {
        guard gesture.state == .began,
              let word = (gesture.view as? UIButton)?.accessibilityIdentifier,
              let entry = words.first(where: { $0.w == word }) else { return }

        pinnedDefinition = "\(entry.w): \(entry.d)"
        updateCandidates()
    }
}