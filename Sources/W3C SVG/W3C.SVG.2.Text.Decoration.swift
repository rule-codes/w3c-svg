public import W3C

extension W3C.SVG.`2`.Text {
    /// The lines drawn with text (the `text-decoration` property, SVG 2 section 11.12). No lines is `none`.
    public struct Decoration: Sendable, Equatable, CustomStringConvertible {

        public let lines: [Line]

        public init(_ lines: Line...) {
            self.lines = lines
        }
    }
}

extension W3C.SVG.`2`.Text.Decoration {

    public static let none = Self()

    public static let underline = Self(.underline)

    public static let overline = Self(.overline)

    public static let lineThrough = Self(.lineThrough)

    public var description: String {
        guard !lines.isEmpty else { return "none" }
        var value = ""
        for (index, line) in lines.enumerated() {
            if index > 0 { value += " " }
            value += line.rawValue
        }
        return value
    }
}
