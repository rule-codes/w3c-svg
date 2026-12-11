public import W3C

extension W3C.SVG.`2`.Filters {
    @frozen public enum EdgeMode: String, Sendable, Equatable {

        case duplicate

        case wrap

        case none
    }
}
