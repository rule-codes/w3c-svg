public import W3C

extension W3C.SVG.Text.Font {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Variant: String, Sendable, Equatable, W3C.SVG.Keyword {

        case normal

        case none

        case smallCaps = "small-caps"

        case allSmallCaps = "all-small-caps"

        case petiteCaps = "petite-caps"

        case allPetiteCaps = "all-petite-caps"

        case unicase

        case titlingCaps = "titling-caps"
    }
}
