public import W3C

extension W3C.SVG.`2`.Animation.AnimateTransform {
    /// The transform function animated (the `type` attribute of `animateTransform`).
    public enum Kind: String, Sendable, Equatable {

        case translate

        case scale

        case rotate

        case skewX

        case skewY
    }
}
