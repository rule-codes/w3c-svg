public import W3C

extension W3C.SVG.Painting {

    @frozen public enum FillRule: String, Sendable, Equatable, W3C.SVG.Keyword {

        case nonzero

        case evenodd
    }
}
