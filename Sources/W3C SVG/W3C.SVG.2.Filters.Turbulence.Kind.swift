public import W3C

extension W3C.SVG.`2`.Filters.Turbulence {
    @frozen public enum Kind: String, Sendable, Equatable {

        case fractalNoise

        case turbulence
    }
}
