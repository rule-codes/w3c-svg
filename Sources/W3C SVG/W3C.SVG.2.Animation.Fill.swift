public import W3C

extension W3C.SVG.`2`.Animation {
    /// Whether the last value is kept once the animation ends (the `fill` attribute of an animation element).
    public enum Fill: String, Sendable, Equatable {

        case freeze

        case remove
    }
}
