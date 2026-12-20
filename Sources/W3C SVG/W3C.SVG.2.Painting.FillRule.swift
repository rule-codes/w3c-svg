public import W3C

extension W3C.SVG.`2`.Painting {

    @frozen public enum FillRule: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case nonzero

        case evenodd
    }
}
