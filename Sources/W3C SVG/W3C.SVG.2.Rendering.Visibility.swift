public import W3C

extension W3C.SVG.`2`.Rendering {
    @frozen public enum Visibility: String, Sendable, Equatable {

        case visible

        case hidden

        case collapse
    }
}
