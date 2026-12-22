public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint.Gradient {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Radial: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let cx: W3C.SVG.`2`.Types.Length?

        public let cy: W3C.SVG.`2`.Types.Length?

        public let r: W3C.SVG.`2`.Types.Length?

        public let fx: W3C.SVG.`2`.Types.Length?

        public let fy: W3C.SVG.`2`.Types.Length?

        public let fr: W3C.SVG.`2`.Types.Length?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let gradientUnits: Units?

        public let gradientTransform: W3C.SVG.`2`.Types.Transform.List?

        public let spreadMethod: Spread?

        public init(
            id: String? = nil,
            cx: W3C.SVG.`2`.Types.Length? = nil,
            cy: W3C.SVG.`2`.Types.Length? = nil,
            r: W3C.SVG.`2`.Types.Length? = nil,
            fx: W3C.SVG.`2`.Types.Length? = nil,
            fy: W3C.SVG.`2`.Types.Length? = nil,
            fr: W3C.SVG.`2`.Types.Length? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            gradientUnits: Units? = nil,
            gradientTransform: W3C.SVG.`2`.Types.Transform.List? = nil,
            spreadMethod: Spread? = nil
        ) {
            self.id = id
            self.cx = cx
            self.cy = cy
            self.r = r
            self.fx = fx
            self.fy = fy
            self.fr = fr
            self.href = href
            self.gradientUnits = gradientUnits
            self.gradientTransform = gradientTransform
            self.spreadMethod = spreadMethod
        }
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Radial {

    public static let tagName = "radialGradient"
}

extension W3C.SVG.`2`.Paint.Gradient.Radial: Swift.Hashable {}
