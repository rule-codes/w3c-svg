public import W3C

extension W3C.SVG.`2`.Painting.Line {

    @frozen public enum Dashes: Sendable, Equatable, CustomStringConvertible {

        case none

        case lengths([W3C.SVG.`2`.Types.Length])
    }
}

extension W3C.SVG.`2`.Painting.Line.Dashes {

    public var description: String {
        switch self {
        case .none:
            return "none"

        case .lengths(let lengths):
            var value = ""
            for (index, length) in lengths.enumerated() {
                if index > 0 { value += " " }
                value += length.description
            }
            return value
        }
    }
}

extension W3C.SVG.`2`.Painting.Line.Dashes: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: W3C.SVG.`2`.Types.Length...) {
        self = .lengths(elements)
    }
}

extension W3C.SVG.`2`.Painting.Line.Dashes: Swift.Hashable {}
