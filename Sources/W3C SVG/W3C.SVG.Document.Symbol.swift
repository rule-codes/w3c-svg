import Product_Macro
public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Symbol: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let x: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let y: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let width: W3C.SVG.SVGGeometry.Width?

        @Default(nil) public let height: W3C.SVG.SVGGeometry.Height?

        @Default(nil) public let viewBox: W3C.SVG.Types.View.Box?

        @Default(nil) public let refX: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let refY: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let preserveAspectRatio: W3C.SVG.Types.Fit?
    }
}

extension W3C.SVG.Document.Symbol {

    public static let tagName = "symbol"
}

extension W3C.SVG.Document.Symbol: Swift.Hashable {}
