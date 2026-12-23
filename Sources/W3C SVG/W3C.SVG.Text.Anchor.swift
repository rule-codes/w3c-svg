public import W3C

extension W3C.SVG.Text {

    @frozen public enum Anchor: String, Sendable, Equatable, W3C.SVG.Keyword {

        case start

        case middle

        case end
    }
}
