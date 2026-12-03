public import W3C

extension W3C.SVG.`2`.Painting {
    /// The order in which fill, stroke and markers are painted (SVG 2, section 13.7, the `paint-order` property).
    ///
    /// Layers not named are painted after the named ones, in their normal order. No layers is `normal`.
    public struct PaintOrder: Sendable, Equatable, CustomStringConvertible {

        public let layers: [Layer]

        public init(_ layers: [Layer]) {
            self.layers = layers
        }

        public init(_ layers: Layer...) {
            self.layers = layers
        }
    }
}

extension W3C.SVG.`2`.Painting.PaintOrder {

    public enum Layer: String, Sendable, Equatable {

        case fill

        case stroke

        case markers
    }

    /// Fill, then stroke, then markers.
    public static let normal = Self([Layer]())

    public var description: String {
        layers.isEmpty ? "normal" : layers.map(\.rawValue).joined(separator: " ")
    }
}
