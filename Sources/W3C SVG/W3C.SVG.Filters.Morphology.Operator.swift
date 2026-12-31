public import W3C

extension W3C.SVG.Filters.Morphology {
    @frozen public enum Operator: String, Equatable, W3C.SVG.Keyword {

        case erode

        case dilate
    }
}
