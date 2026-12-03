import Formatter
public import W3C

extension W3C.SVG.`2`.Animation.AnimateMotion {
    /// How the element turns as it moves along the path (the `rotate` attribute of `animateMotion`).
    public enum Rotate: Sendable, Equatable, CustomStringConvertible {

        /// Turned to follow the direction of the path.
        case auto

        /// Turned to follow the path, plus 180 degrees.
        case autoReverse

        /// A fixed angle in degrees.
        case angle(Double)
    }
}

extension W3C.SVG.`2`.Animation.AnimateMotion.Rotate {

    public var description: String {
        switch self {
        case .auto: return "auto"
        case .autoReverse: return "auto-reverse"
        case .angle(let degrees): return degrees.formatted(Formatter.Number())
        }
    }
}
