public import W3C

extension W3C.SVG.`2`.Text.Font {

    /// One entry of `font-family`: a family named by the author, or a generic family.
    public enum Family: Sendable, Hashable, CustomStringConvertible {

        case named(String)

        case serif

        case sansSerif

        case monospace

        case cursive

        case fantasy

        case systemUI
    }
}

extension W3C.SVG.`2`.Text.Font.Family {

    public var description: String {
        switch self {
        case .named(let name):
            // A name that is one CSS identifier is written bare; any other name,
            // and a name that would read as a keyword, is quoted.
            let keywords: Set<String> = [
                "serif", "sans-serif", "monospace", "cursive", "fantasy", "system-ui",
                "inherit", "initial", "unset", "default",
            ]
            let isIdentifier =
                name.first?.isLetter == true
                && name.allSatisfy { $0.isLetter || $0.isNumber || $0 == "-" }
                && !keywords.contains(name.lowercased())
            guard isIdentifier else {
                return "'" + name.replacing("'", with: "\\'") + "'"
            }
            return name

        case .serif:
            return "serif"

        case .sansSerif:
            return "sans-serif"

        case .monospace:
            return "monospace"

        case .cursive:
            return "cursive"

        case .fantasy:
            return "fantasy"

        case .systemUI:
            return "system-ui"
        }
    }
}

extension W3C.SVG.`2`.Text.Font.Family: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self = .named(value)
    }
}
