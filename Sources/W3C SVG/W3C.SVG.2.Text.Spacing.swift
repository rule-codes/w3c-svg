public import W3C

extension W3C.SVG.`2`.Text {
    /// Extra space between letters or words (the `letter-spacing` and `word-spacing` properties, SVG 2 section 11.11).
    public enum Spacing: Sendable, Equatable, CustomStringConvertible {

        case normal

        case length(W3C.SVG.`2`.Types.Length)
    }
}

extension W3C.SVG.`2`.Text.Spacing {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .length(let length):
            return length.description
        }
    }
}

extension W3C.SVG.`2`.Text.Spacing: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .length(.number(Double(value)))
    }
}

extension W3C.SVG.`2`.Text.Spacing: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self = .length(.number(value))
    }
}
