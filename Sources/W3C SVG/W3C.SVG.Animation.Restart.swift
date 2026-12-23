public import W3C

extension W3C.SVG.Animation {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Restart: String, Sendable, Equatable, W3C.SVG.Keyword {

        case always

        case whenNotActive

        case never
    }
}
