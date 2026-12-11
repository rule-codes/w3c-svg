public import W3C

extension W3C.SVG.`2`.Filters.Composite {
    @frozen public enum Operator: String, Sendable, Equatable {

        case over

        case `in`

        case out

        case atop

        case xor

        case lighter

        case arithmetic
    }
}
