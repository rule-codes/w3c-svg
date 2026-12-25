import Product_Macro
public import W3C

extension W3C.SVG.Painting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Marker: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let viewBox: W3C.SVG.Types.View.Box?

        @Default(nil) public let refX: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let refY: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let markerWidth: W3C.SVG.SVGGeometry.Width?

        @Default(nil) public let markerHeight: W3C.SVG.SVGGeometry.Height?

        @Default(nil) public let orient: String?

        @Default(nil) public let markerUnits: Units?

        @Default(nil) public let preserveAspectRatio: W3C.SVG.Types.Fit?
    }
}

extension W3C.SVG.Painting.Marker {

    public static let tagName = "marker"
}

extension W3C.SVG.Painting.Marker: Swift.Hashable {}
