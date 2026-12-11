import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint.Gradient {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Spread: String, Sendable, Equatable {

        case pad

        case reflect

        case `repeat`
    }
}
