public import W3C

extension W3C.SVG.`2`.Filters.Filter {
    /// The coordinate system of a filter's region or of its primitives (the `filterUnits` and `primitiveUnits` attributes).
    public enum Units: String, Sendable, Equatable {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
