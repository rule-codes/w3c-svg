public import W3C

extension W3C.SVG.`2`.Painting {
    /// What text drawing favours (SVG 2, section 13.8, the `text-rendering` property).
    public enum TextRendering: String, Sendable, Equatable {

        case auto

        case optimizeSpeed

        case optimizeLegibility

        case geometricPrecision
    }
}
