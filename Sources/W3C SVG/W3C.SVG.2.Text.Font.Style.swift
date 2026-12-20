public import W3C

extension W3C.SVG.`2`.Text.Font {

    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Style: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case normal

        case italic

        case oblique
    }
}
