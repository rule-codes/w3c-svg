public import W3C

extension W3C.SVG.`2`.Text.Decoration {
    /// A line drawn with text.
    public enum Line: String, Sendable, Equatable {

        case underline

        case overline

        case lineThrough = "line-through"
    }
}
