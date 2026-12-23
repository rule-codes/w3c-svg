import IETF_RFC_3987
public import W3C

extension W3C.SVG.Paint.Gradient {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Spread: String, Sendable, Equatable, W3C.SVG.Keyword {

        case pad

        case reflect

        case `repeat`
    }
}
