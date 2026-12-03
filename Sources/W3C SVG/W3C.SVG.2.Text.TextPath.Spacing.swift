public import W3C

extension W3C.SVG.`2`.Text.TextPath {
    /// How the space between glyphs is chosen (the `spacing` attribute).
    public enum Spacing: String, Sendable, Equatable {

        case auto

        case exact
    }
}
