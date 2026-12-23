import Formatter
public import W3C

extension W3C.SVG.Types {
    @frozen public struct NumberList: Sendable, Equatable, CustomStringConvertible {

        public let values: [Double]

        public init(_ values: [Double]) {
            self.values = values
        }
    }
}

extension W3C.SVG.Types.NumberList {

    public var description: String {
        var value = ""
        for (index, number) in values.enumerated() {
            if index > 0 { value += " " }
            value += number.formatted(Formatter.Number())
        }
        return value
    }
}

extension W3C.SVG.Types.NumberList: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Double...) {
        self.init(elements)
    }
}

extension W3C.SVG.Types.NumberList: Swift.Hashable {}
