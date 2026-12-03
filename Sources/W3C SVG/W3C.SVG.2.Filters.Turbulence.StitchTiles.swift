public import W3C

extension W3C.SVG.`2`.Filters.Turbulence {
    /// Whether the noise is made to tile without seams (the `stitchTiles` attribute of `feTurbulence`).
    public enum StitchTiles: String, Sendable, Equatable {

        case stitch

        case noStitch
    }
}
