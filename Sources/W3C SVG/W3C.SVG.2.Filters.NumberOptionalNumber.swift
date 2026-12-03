import Formatter
public import W3C

extension W3C.SVG.`2`.Filters {
    /// One number for both directions, or one for x and one for y (the `<number-optional-number>` of
    /// `stdDeviation`, `baseFrequency`, `radius` and `order`).
    public struct NumberOptionalNumber: Sendable, Equatable, CustomStringConvertible {

        public let x: Double

        public let y: Double?

        public init(_ x: Double, _ y: Double? = nil) {
            self.x = x
            self.y = y
        }
    }
}

extension W3C.SVG.`2`.Filters.NumberOptionalNumber {

    public var description: String {
        guard let y else { return x.formatted(Formatter.Number()) }
        return x.formatted(Formatter.Number()) + " " + y.formatted(Formatter.Number())
    }
}

extension W3C.SVG.`2`.Filters.NumberOptionalNumber: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}

extension W3C.SVG.`2`.Filters.NumberOptionalNumber: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self.init(value)
    }
}
