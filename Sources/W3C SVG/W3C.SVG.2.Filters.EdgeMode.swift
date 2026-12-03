public import W3C

extension W3C.SVG.`2`.Filters {
    /// How a filter reads pixels beyond the edge of its input (Filter Effects 1, the `edgeMode` attribute).
    public enum EdgeMode: String, Sendable, Equatable {

        case duplicate

        case wrap

        case none
    }
}
