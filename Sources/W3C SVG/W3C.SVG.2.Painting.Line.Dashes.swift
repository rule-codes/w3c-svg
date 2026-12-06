public import W3C

extension W3C.SVG.`2`.Painting.Line {

    /// The value of `stroke-dasharray` (SVG 2, section 13.5.6): no dashes, or the
    /// lengths of dashes and gaps in turn.
    public enum Dashes: Sendable, Equatable, CustomStringConvertible {

        /// A solid stroke.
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
