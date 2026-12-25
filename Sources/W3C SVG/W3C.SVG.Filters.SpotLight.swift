import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct SpotLight: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let x: Double?

        @Default(nil) public let y: Double?

        @Default(nil) public let z: Double?

        @Default(nil) public let pointsAtX: Double?

        @Default(nil) public let pointsAtY: Double?

        @Default(nil) public let pointsAtZ: Double?

        @Default(nil) public let specularExponent: Double?

        @Default(nil) public let limitingConeAngle: Double?
    }
}

extension W3C.SVG.Filters.SpotLight {

    public static let tagName = "feSpotLight"
}

extension W3C.SVG.Filters.SpotLight: Swift.Hashable {}
