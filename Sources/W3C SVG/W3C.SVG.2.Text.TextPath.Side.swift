public import W3C

extension W3C.SVG.`2`.Text.TextPath {
    /// Which side of the path the text is drawn on (the `side` attribute).
    public enum Side: String, Sendable, Equatable {

        case left

        case right
    }
}
