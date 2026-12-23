public import W3C

extension W3C.SVG.Painting.Order {
    @frozen public enum Layer: String, Sendable, Equatable, W3C.SVG.Keyword {

        case fill

        case stroke

        case markers
    }
}
