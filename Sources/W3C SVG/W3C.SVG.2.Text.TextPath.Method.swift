public import W3C

extension W3C.SVG.`2`.Text.TextPath {
    /// How each glyph is placed on the path (the `method` attribute).
    public enum Method: String, Sendable, Equatable {

        case align

        case stretch
    }
}
