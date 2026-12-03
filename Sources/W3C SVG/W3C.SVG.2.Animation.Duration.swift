import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    /// A clock value or keyword (the `dur` and `repeatDur` attributes).
    public enum Duration: Sendable, Equatable, CustomStringConvertible {

        case seconds(Double)

        case milliseconds(Double)

        /// The duration of the media played, or indefinite for an animation element.
        case media

        case indefinite
    }
}

extension W3C.SVG.`2`.Animation.Duration {

    public var description: String {
        switch self {
        case .seconds(let value): return value.formatted(Formatter.Number()) + "s"
        case .milliseconds(let value): return value.formatted(Formatter.Number()) + "ms"
        case .media: return "media"
        case .indefinite: return "indefinite"
        }
    }
}
