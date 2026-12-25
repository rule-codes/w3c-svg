public import IETF_RFC_3987
import Product_Macro
public import W3C

extension W3C.SVG.Paint {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Pattern: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let x: W3C.SVG.SVGGeometry.X?

        @Default(nil) public let y: W3C.SVG.SVGGeometry.Y?

        @Default(nil) public let width: W3C.SVG.SVGGeometry.Width?

        @Default(nil) public let height: W3C.SVG.SVGGeometry.Height?

        @Default(nil) public let viewBox: W3C.SVG.Types.View.Box?

        @Default(nil) public let href: IETF.RFC.`3987`.IRI.Reference?

        @Default(nil) public let patternUnits: Units?

        @Default(nil) public let patternContentUnits: Units?

        @Default(nil) public let patternTransform: W3C.SVG.Types.Transform.List?

        @Default(nil) public let preserveAspectRatio: W3C.SVG.Types.Fit?
    }
}

extension W3C.SVG.Paint.Pattern {

    public static let tagName = "pattern"
}

extension W3C.SVG.Paint.Pattern: Swift.Hashable {}
