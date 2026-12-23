public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct PointLight: W3C.SVG.Element, Sendable, Equatable {

        public let x: Double?

        public let y: Double?

        public let z: Double?

        public init(
            x: Double? = nil,
            y: Double? = nil,
            z: Double? = nil
        ) {
            self.x = x
            self.y = y
            self.z = z
        }
    }
}

extension W3C.SVG.Filters.PointLight {

    public static let tagName = "fePointLight"
}

extension W3C.SVG.Filters.PointLight: Swift.Hashable {}
