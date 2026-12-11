public import W3C

extension W3C.SVG.`2`.Text.Text {
    @frozen public enum LengthAdjust: String, Sendable, Equatable {

        case spacing

        case spacingAndGlyphs
    }
}
