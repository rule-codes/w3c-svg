public import W3C

extension W3C.SVG.`2`.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum TextRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case optimizeLegibility

        case geometricPrecision
    }
}
