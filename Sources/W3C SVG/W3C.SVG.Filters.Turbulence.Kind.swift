public import W3C

extension W3C.SVG.Filters.Turbulence {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Kind: String, Sendable, Equatable, W3C.SVG.Keyword {

        case fractalNoise

        case turbulence
    }
}
