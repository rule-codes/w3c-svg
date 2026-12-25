public import IETF_RFC_3987
import Product_Macro
public import W3C

extension W3C.SVG.Paint.Gradient {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Radial: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let cx: W3C.SVG.Types.Length?

        @Default(nil) public let cy: W3C.SVG.Types.Length?

        @Default(nil) public let r: W3C.SVG.Types.Length?

        @Default(nil) public let fx: W3C.SVG.Types.Length?

        @Default(nil) public let fy: W3C.SVG.Types.Length?

        @Default(nil) public let fr: W3C.SVG.Types.Length?

        @Default(nil) public let href: IETF.RFC.`3987`.IRI.Reference?

        @Default(nil) public let gradientUnits: Units?

        @Default(nil) public let gradientTransform: W3C.SVG.Types.Transform.List?

        @Default(nil) public let spreadMethod: Spread?
    }
}

extension W3C.SVG.Paint.Gradient.Radial {

    public static let tagName = "radialGradient"
}

extension W3C.SVG.Paint.Gradient.Radial: Swift.Hashable {}
