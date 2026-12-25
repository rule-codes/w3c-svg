import Product_Macro
public import W3C

extension W3C.SVG.Painting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Mask: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let x: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let y: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let width: W3C.SVG.SVGGeometry.Width?

        @Default(nil) public let height: W3C.SVG.SVGGeometry.Height?

        @Default(nil) public let maskUnits: Units?

        @Default(nil) public let maskContentUnits: Units?
    }
}

extension W3C.SVG.Painting.Mask {

    public static let tagName = "mask"
}

extension W3C.SVG.Painting.Mask: Swift.Hashable {}
