public import W3C

extension W3C.SVG.`2`.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum ShapeRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case crispEdges

        case geometricPrecision
    }
}
