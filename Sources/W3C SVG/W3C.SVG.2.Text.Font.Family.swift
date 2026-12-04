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
            guard Self.isBare(name) else {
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

extension W3C.SVG.`2`.Text.Font.Family {

    /// Whether `name` is written bare: it is one CSS identifier and does not read as a keyword.
    /// Any other name is quoted.
    private static func isBare(_ name: String) -> Bool {
        let keywords: Set<String> = [
            "serif", "sans-serif", "monospace", "cursive", "fantasy", "system-ui",
            "inherit", "initial", "unset", "default",
        ]
        return name.first?.isLetter == true
            && name.allSatisfy { $0.isLetter || $0.isNumber || $0 == "-" }
            && !keywords.contains(name.lowercased())
    }
}
