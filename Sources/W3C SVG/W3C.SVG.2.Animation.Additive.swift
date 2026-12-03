public import W3C

extension W3C.SVG.`2`.Animation {
    /// Whether the animation replaces the attribute's value or adds to it (the `additive` attribute).
    public enum Additive: String, Sendable, Equatable {

        case replace

        case sum
    }
}
