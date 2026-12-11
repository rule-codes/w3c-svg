public import W3C

extension W3C.SVG.`2`.Filters.Function {
    @frozen public enum Kind: String, Sendable, Equatable {

        case identity

        case table

        case discrete

        case linear

        case gamma
    }
}
