public import W3C

extension W3C.SVG.`2`.Painting.Order {
    /// A layer of a shape: its fill, its stroke or its markers.
    public enum Layer: String, Sendable, Equatable {

        case fill

        case stroke

        case markers
    }
}
