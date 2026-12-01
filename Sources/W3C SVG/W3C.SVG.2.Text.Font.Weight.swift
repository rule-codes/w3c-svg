import Formatter
public import W3C

extension W3C.SVG.`2`.Text.Font {

    /// The value of `font-weight`: a keyword, or a number from 1 through 1000.
    public enum Weight: Sendable, Equatable, CustomStringConvertible {

        case normal

        case bold

        /// One step bolder than the parent's weight.
        case bolder

        /// One step lighter than the parent's weight.
        case lighter

        case number(Double)
    }
}

extension W3C.SVG.`2`.Text.Font.Weight {

    public var description: String {
        switch self {
        case .normal: return "normal"
        case .bold: return "bold"
        case .bolder: return "bolder"
        case .lighter: return "lighter"
        case .number(let value): return Swift.min(Swift.max(value, 1), 1000).formatted(Formatter.Number())
        }
    }
}

extension W3C.SVG.`2`.Text.Font.Weight: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .number(Double(value))
    }
}
