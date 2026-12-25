import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct SpecularLighting: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let `in`: Input?

        @Default(nil) public let surfaceScale: Double?

        @Default(nil) public let specularConstant: Double?

        @Default(nil) public let specularExponent: Double?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.SpecularLighting {

    public static let tagName = "feSpecularLighting"
}

extension W3C.SVG.Filters.SpecularLighting: Swift.Hashable {}
