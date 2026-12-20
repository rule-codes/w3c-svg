public import W3C

extension W3C.SVG.`2`.Filters.Filter {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
