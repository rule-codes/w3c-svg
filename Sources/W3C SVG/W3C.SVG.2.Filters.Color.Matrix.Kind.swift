public import W3C

extension W3C.SVG.`2`.Filters.Color.Matrix {
    /// The kind of colour matrix (the `type` attribute of `feColorMatrix`).
    public enum Kind: String, Sendable, Equatable {

        case matrix

        case saturate

        case hueRotate

        case luminanceToAlpha
    }
}
