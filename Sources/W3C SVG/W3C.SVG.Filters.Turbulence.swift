public import Cardinal
import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Turbulence: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let baseFrequency: NumberOptionalNumber?

        @Default(nil) public let numOctaves: Cardinal?

        @Default(nil) public let seed: Double?

        @Default(nil) public let stitchTiles: StitchTiles?

        @Default(nil) public let type: Kind?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.Turbulence {

    public static let tagName = "feTurbulence"
}

extension W3C.SVG.Filters.Turbulence: Swift.Hashable {}
