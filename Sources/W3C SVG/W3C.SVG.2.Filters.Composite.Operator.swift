public import W3C

extension W3C.SVG.`2`.Filters.Composite {
    /// The Porter-Duff operation, or `arithmetic` with `k1` to `k4` (the `operator` attribute of `feComposite`).
    public enum Operator: String, Sendable, Equatable {

        case over

        case `in`

        case out

        case atop

        case xor

        case lighter

        case arithmetic
    }
}
