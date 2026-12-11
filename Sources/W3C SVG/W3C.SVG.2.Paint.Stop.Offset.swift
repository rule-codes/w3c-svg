import Formatter
public import W3C

extension W3C.SVG.`2`.Paint.Stop {

    @frozen public struct Offset: Sendable, Hashable, CustomStringConvertible {

        public let value: Double

        public init(_ value: Double) {
            self.value = Swift.min(Swift.max(value, 0), 1)
        }
    }
}

extension W3C.SVG.`2`.Paint.Stop.Offset {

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
