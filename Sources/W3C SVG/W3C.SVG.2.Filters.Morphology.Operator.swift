public import W3C

extension W3C.SVG.`2`.Filters.Morphology {
    @frozen public enum Operator: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case erode

        case dilate
    }
}
