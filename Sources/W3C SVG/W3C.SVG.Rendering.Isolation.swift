public import W3C

extension W3C.SVG.Rendering {
    @frozen public enum Isolation: String, Equatable, W3C.SVG.Keyword {

        case auto

        case isolate
    }
}
