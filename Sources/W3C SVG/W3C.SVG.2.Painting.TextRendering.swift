public import W3C

extension W3C.SVG.`2`.Painting {
    @frozen public enum TextRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case optimizeLegibility

        case geometricPrecision
    }
}
