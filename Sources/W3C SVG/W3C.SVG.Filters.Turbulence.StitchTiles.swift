public import W3C

extension W3C.SVG.Filters.Turbulence {
    @frozen public enum StitchTiles: String, Sendable, Equatable, W3C.SVG.Keyword {

        case stitch

        case noStitch
    }
}
