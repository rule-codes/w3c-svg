public import W3C

extension W3C.SVG.`2`.Filters.Morphology {
    @frozen public enum Operator: String, Sendable, Equatable {

        case erode

        case dilate
    }
}
