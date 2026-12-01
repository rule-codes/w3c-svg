import Formatter
public import W3C

extension W3C.SVG.`2`.Types {

    /// An `<alpha-value>`, the value of `opacity`, `fill-opacity`, `stroke-opacity` and
    /// `stop-opacity` (SVG 2, section 13.2, and CSS Color 4): a number or a percentage,
    /// clamped to 0 through 1.
    public struct Opacity: Sendable, Hashable, CustomStringConvertible {

        /// The opacity as a number from 0, fully transparent, to 1, fully opaque.
        public let value: Double

        public init(_ value: Double) {
            self.value = Swift.min(Swift.max(value, 0), 1)
        }
    }
}

extension W3C.SVG.`2`.Types.Opacity {

    /// The opacity given as a percentage, 0 through 100.
    public static func percentage(_ value: Double) -> Self {
        Self(value / 100)
    }

    public var description: String {
        value.formatted(Formatter.Number())
    }
}

extension W3C.SVG.`2`.Types.Opacity: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension W3C.SVG.`2`.Types.Opacity: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}
