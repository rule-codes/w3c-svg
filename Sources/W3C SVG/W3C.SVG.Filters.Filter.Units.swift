public import W3C

extension W3C.SVG.Filters.Filter {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.Keyword {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
