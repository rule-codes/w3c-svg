public import W3C

extension W3C.SVG.`2`.Painting {
    /// How a shape's edges are drawn (SVG 2, section 13.8, the `shape-rendering` property).
    public enum ShapeRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case crispEdges

        case geometricPrecision
    }
}
