public import W3C

extension W3C.SVG.`2`.Text.Decoration {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Line: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case underline

        case overline

        case lineThrough = "line-through"
    }
}
