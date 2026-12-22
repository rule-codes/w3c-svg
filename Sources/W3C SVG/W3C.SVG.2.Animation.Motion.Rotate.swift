import Formatter
public import W3C

extension W3C.SVG.`2`.Animation.Motion {
    @frozen public enum Rotate: Sendable, Equatable, CustomStringConvertible {

        case auto

        case autoReverse

        case angle(Double)
    }
}

extension W3C.SVG.`2`.Animation.Motion.Rotate {

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .autoReverse: return "auto-reverse"
        case .angle(let degrees): return degrees.formatted(Formatter.Number())
        }
    }
}

extension W3C.SVG.`2`.Animation.Motion.Rotate: Swift.Hashable {}
