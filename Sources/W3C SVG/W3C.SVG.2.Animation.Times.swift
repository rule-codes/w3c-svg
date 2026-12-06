import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    /// When each of `values` is reached, as fractions of the duration from 0 to 1
    /// (the `keyTimes` and `keyPoints` attributes, separated by semicolons).
    public struct Times: Sendable, Equatable, CustomStringConvertible {

        public let times: [Double]

        public init(_ times: [Double]) {
            self.times = times
        }
    }
}

extension W3C.SVG.`2`.Animation.Times {

    public var description: String {
        var value = ""
        for (index, time) in times.enumerated() {
            if index > 0 { value += ";" }
            value += time.formatted(Formatter.Number())
        }
        return value
    }
}

extension W3C.SVG.`2`.Animation.Times: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Double...) {
        self.init(elements)
    }
}
