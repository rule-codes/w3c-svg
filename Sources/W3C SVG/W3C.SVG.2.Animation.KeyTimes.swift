import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    /// When each of `values` is reached, as fractions of the duration from 0 to 1
    /// (the `keyTimes` and `keyPoints` attributes, separated by semicolons).
    public struct KeyTimes: Sendable, Equatable, CustomStringConvertible {

        public let times: [Double]

        public init(_ times: [Double]) {
            self.times = times
        }
    }
}

extension W3C.SVG.`2`.Animation.KeyTimes {

    public var description: String {
        times.map { $0.formatted(Formatter.Number()) }.joined(separator: ";")
    }
}

extension W3C.SVG.`2`.Animation.KeyTimes: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Double...) {
        self.init(elements)
    }
}
