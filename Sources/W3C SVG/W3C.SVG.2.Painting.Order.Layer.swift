public import W3C

extension W3C.SVG.`2`.Painting.Order {
    @frozen public enum Layer: String, Sendable, Equatable {

        case fill

        case stroke

        case markers
    }
}
