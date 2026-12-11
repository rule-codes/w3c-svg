public import W3C

extension W3C.SVG.`2`.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum ImageRendering: String, Sendable, Equatable {

        case auto

        case smooth

        case highQuality = "high-quality"

        case crispEdges = "crisp-edges"

        case pixelated

        case optimizeSpeed

        case optimizeQuality
    }
}
