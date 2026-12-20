public import W3C

extension W3C.SVG.`2`.Filters {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum EdgeMode: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case duplicate

        case wrap

        case none
    }
}
