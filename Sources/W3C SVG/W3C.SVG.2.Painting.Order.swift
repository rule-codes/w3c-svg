public import W3C

extension W3C.SVG.`2`.Painting {
    @frozen public struct Order: Sendable, Equatable, CustomStringConvertible {

        public let layers: [Layer]

        public init(_ layers: [Layer]) {
            self.layers = layers
        }

        public init(_ layers: Layer...) {
            self.layers = layers
        }
    }
}

extension W3C.SVG.`2`.Painting.Order {

    public static let normal = Self([Layer]())

    public var description: String {
        guard !layers.isEmpty else { return "normal" }
        var value = ""
        for (index, layer) in layers.enumerated() {
            if index > 0 { value += " " }
            value += layer.rawValue
        }
        return value
    }
}

extension W3C.SVG.`2`.Painting.Order: Swift.Hashable {}
