public import W3C

extension W3C.SVG.`2`.Filters.Turbulence {
    /// The noise function (the `type` attribute of `feTurbulence`).
    public enum Kind: String, Sendable, Equatable {

        case fractalNoise

        case turbulence
    }
}
