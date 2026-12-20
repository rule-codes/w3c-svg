public import W3C

extension W3C.SVG.`2`.Rendering {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Visibility: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case visible

        case hidden

        case collapse
    }
}
