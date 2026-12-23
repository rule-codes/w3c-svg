public import W3C

extension W3C.SVG.Text {

    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Baseline: String, Sendable, Equatable, W3C.SVG.Keyword {

        case auto

        case textBottom = "text-bottom"

        case alphabetic

        case ideographic

        case middle

        case central

        case mathematical

        case hanging

        case textTop = "text-top"
    }
}
