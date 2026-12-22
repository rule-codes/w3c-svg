import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    @frozen public enum RepeatCount: Sendable, Equatable, CustomStringConvertible {

        case count(Double)

        case indefinite
    }
}

extension W3C.SVG.`2`.Animation.RepeatCount {

    public var description: String {
        switch self {
        case .count(let value): return value.formatted(Formatter.Number())
        case .indefinite: return "indefinite"
        }
    }
}

extension W3C.SVG.`2`.Animation.RepeatCount: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        self = .count(Double(value))
    }
}

extension W3C.SVG.`2`.Animation.RepeatCount: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self = .count(value)
    }
}

extension W3C.SVG.`2`.Animation.RepeatCount: Swift.Hashable {}
