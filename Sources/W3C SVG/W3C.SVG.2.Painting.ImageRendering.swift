public import W3C

extension W3C.SVG.`2`.Painting {
    /// How a scaled image is resampled (SVG 2, section 13.8, the `image-rendering` property, with the values of CSS Images 3).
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
