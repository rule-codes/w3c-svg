public import W3C

extension W3C.SVG.`2`.Animation.Transform {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Kind: String, Sendable, Equatable {

        case translate

        case scale

        case rotate

        case skewX

        case skewY
    }
}
