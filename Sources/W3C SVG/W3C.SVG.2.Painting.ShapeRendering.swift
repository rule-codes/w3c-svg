public import W3C

extension W3C.SVG.`2`.Painting {
    @frozen public enum ShapeRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case crispEdges

        case geometricPrecision
    }
}
