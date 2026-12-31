public import W3C

extension W3C.SVG.Text.Text {
    @frozen public enum LengthAdjust: String, Equatable, W3C.SVG.Keyword {

        case spacing

        case spacingAndGlyphs
    }
}
