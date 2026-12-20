public import W3C

extension W3C.SVG.`2`.Filters.Composite {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Operator: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case over

        case `in`

        case out

        case atop

        case xor

        case lighter

        case arithmetic
    }
}
