public import W3C

extension W3C.SVG.Text.Path {
    @frozen public enum Spacing: String, Sendable, Equatable, W3C.SVG.Keyword {

        case auto

        case exact
    }
}
