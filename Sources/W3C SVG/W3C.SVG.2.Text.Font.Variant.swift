public import W3C

extension W3C.SVG.`2`.Text.Font {
    /// Which glyph forms are used for letters (the `font-variant` property, SVG 2 section 11.3, with the capital forms of CSS Fonts 3).
    public enum Variant: String, Sendable, Equatable {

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
