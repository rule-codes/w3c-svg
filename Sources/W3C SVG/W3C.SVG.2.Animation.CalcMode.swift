public import W3C

extension W3C.SVG.`2`.Animation {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum CalcMode: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case discrete

        case linear

        case paced

        case spline
    }
}
