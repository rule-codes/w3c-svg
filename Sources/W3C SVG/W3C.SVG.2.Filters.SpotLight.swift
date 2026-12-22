public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct SpotLight: W3C.SVG.Element, Sendable, Equatable {

        public let x: Double?

        public let y: Double?

        public let z: Double?

        public let pointsAtX: Double?

        public let pointsAtY: Double?

        public let pointsAtZ: Double?

        public let specularExponent: Double?

        public let limitingConeAngle: Double?

        public init(
            x: Double? = nil,
            y: Double? = nil,
            z: Double? = nil,
            pointsAtX: Double? = nil,
            pointsAtY: Double? = nil,
            pointsAtZ: Double? = nil,
            specularExponent: Double? = nil,
            limitingConeAngle: Double? = nil
        ) {
            self.x = x
            self.y = y
            self.z = z
            self.pointsAtX = pointsAtX
            self.pointsAtY = pointsAtY
            self.pointsAtZ = pointsAtZ
            self.specularExponent = specularExponent
            self.limitingConeAngle = limitingConeAngle
        }
    }
}

extension W3C.SVG.`2`.Filters.SpotLight {

    public static let tagName = "feSpotLight"
}

extension W3C.SVG.`2`.Filters.SpotLight: Swift.Hashable {}
