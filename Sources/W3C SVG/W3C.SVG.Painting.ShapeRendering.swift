public import W3C

extension W3C.SVG.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum ShapeRendering: String, Sendable, Equatable, W3C.SVG.Keyword {

        case auto

        case optimizeSpeed

        case crispEdges

        case geometricPrecision
    }
}
