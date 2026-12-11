public import W3C

extension W3C.SVG.`2`.Filters.Color.Matrix {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Kind: String, Sendable, Equatable {

        case matrix

        case saturate

        case hueRotate

        case luminanceToAlpha
    }
}
