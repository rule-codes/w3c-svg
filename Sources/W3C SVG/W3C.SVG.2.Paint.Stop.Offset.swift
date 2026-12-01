import Formatter
public import W3C

extension W3C.SVG.`2`.Paint.Stop {

    /// Where a stop sits along its gradient (SVG 2, section 14.3.6, `offset`):
    /// a number or a percentage, clamped to 0 through 1.
    public struct Offset: Sendable, Hashable, CustomStringConvertible {

        /// The position as a number from 0, the start of the gradient, to 1, its end.
        public let value: Double

        public init(_ value: Double) {
            self.value = Swift.min(Swift.max(value, 0), 1)
        }
    }
}

extension W3C.SVG.`2`.Paint.Stop.Offset {

    /// The position given as a percentage, 0 through 100.
    public static func percentage(_ value: Double) -> Self {
        Self(value / 100)
    }

    public var description: String {
        value.formatted(Formatter.Number())
    }
}

extension W3C.SVG.`2`.Paint.Stop.Offset: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self.init(value)
    }
}

extension W3C.SVG.`2`.Paint.Stop.Offset: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}
