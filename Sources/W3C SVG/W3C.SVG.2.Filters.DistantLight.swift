public import W3C

extension W3C.SVG.`2`.Filters {

    /// A light infinitely far away, for the lighting primitives (the `feDistantLight` element).
    public struct DistantLight: W3C.SVG.Element, Sendable, Equatable {

        /// The direction of the light in the xy plane, in degrees clockwise from the x axis.
        public let azimuth: Double?

        /// The angle of the light above the xy plane, in degrees.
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

    public static let isSelfClosing = false
}
