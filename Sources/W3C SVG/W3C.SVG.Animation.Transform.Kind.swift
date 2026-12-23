public import W3C

extension W3C.SVG.Animation.Transform {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Kind: String, Sendable, Equatable, W3C.SVG.Keyword {

        case translate

        case scale

        case rotate

        case skewX

        case skewY
    }
}
