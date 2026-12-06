import Formatter
public import W3C

extension W3C.SVG.`2`.Types {
    /// A list of numbers separated by spaces, such as `rotate` on text or `values` of `feColorMatrix`.
    public struct NumberList: Sendable, Equatable, CustomStringConvertible {

        public let values: [Double]

        public init(_ values: [Double]) {
            self.values = values
        }
    }
}

extension W3C.SVG.`2`.Types.NumberList {

    public var description: String {
        var value = ""
        for (index, number) in values.enumerated() {
            if index > 0 { value += " " }
            value += number.formatted(Formatter.Number())
        }
        return value
    }
}

extension W3C.SVG.`2`.Types.NumberList: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Double...) {
        self.init(elements)
    }
}
