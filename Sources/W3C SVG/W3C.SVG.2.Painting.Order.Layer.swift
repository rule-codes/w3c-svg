public import W3C

extension W3C.SVG.`2`.Painting.Order {
    @frozen public enum Layer: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case fill

        case stroke

        case markers
    }
}
