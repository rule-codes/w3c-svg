public import W3C

extension W3C.SVG.Animation {
    @frozen public enum Fill: String, Sendable, Equatable, W3C.SVG.Keyword {

        case freeze

        case remove
    }
}
