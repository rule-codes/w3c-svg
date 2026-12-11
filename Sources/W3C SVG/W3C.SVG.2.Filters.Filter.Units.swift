public import W3C

extension W3C.SVG.`2`.Filters.Filter {
    @frozen public enum Units: String, Sendable, Equatable {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
