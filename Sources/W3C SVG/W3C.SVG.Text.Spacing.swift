public import W3C

extension W3C.SVG.Text {
    @frozen public enum Spacing: Sendable, Equatable, CustomStringConvertible {

        case normal

        case length(W3C.SVG.Types.Length)
    }
}

extension W3C.SVG.Text.Spacing {

    public var description: String {
        switch self {
        case .normal:
            return "normal"

        case .length(let length):
            return length.description
        }
    }
}

extension W3C.SVG.Text.Spacing: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .length(.number(Double(value)))
    }
}

extension W3C.SVG.Text.Spacing: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self = .length(.number(value))
    }
}

extension W3C.SVG.Text.Spacing: Swift.Hashable {}
