public import W3C

extension W3C.SVG.Animation {
    @frozen public enum Accumulate: String, Sendable, Equatable, W3C.SVG.Keyword {

        case none

        case sum
    }
}
