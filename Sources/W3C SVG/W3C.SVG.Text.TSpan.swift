import Product_Macro
public import W3C

extension W3C.SVG.Text {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct TSpan: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let x: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let y: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let dx: W3C.SVG.SVGGeometry.Dx?

        @Default(nil) public let dy: W3C.SVG.SVGGeometry.Dy?

        @Default(nil) public let rotate: W3C.SVG.Types.NumberList?

        @Default(nil) public let textLength: W3C.SVG.Types.Length?

        @Default(nil) public let lengthAdjust: W3C.SVG.Text.Text.LengthAdjust?

        @Default(nil) public let content: String?
    }
}

extension W3C.SVG.Text.TSpan {

    public static let tagName = "tspan"
}

extension W3C.SVG.Text.TSpan: Swift.Hashable {}
