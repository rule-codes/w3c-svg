import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint.Gradient {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Spread: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case pad

        case reflect

        case `repeat`
    }
}
