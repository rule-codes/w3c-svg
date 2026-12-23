public import W3C

extension W3C.SVG.Text.Path {
    @frozen public enum Method: String, Sendable, Equatable, W3C.SVG.Keyword {

        case align

        case stretch
    }
}
