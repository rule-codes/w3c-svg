public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct DistantLight: W3C.SVG.Element, Sendable, Equatable {

        public let azimuth: Double?

        public let elevation: Double?

        public init(
            azimuth: Double? = nil,
            elevation: Double? = nil
        ) {
            self.azimuth = azimuth
            self.elevation = elevation
        }
    }
}

extension W3C.SVG.`2`.Filters.DistantLight {

    public static let tagName = "feDistantLight"
}

extension W3C.SVG.`2`.Filters.DistantLight: Swift.Hashable {}
