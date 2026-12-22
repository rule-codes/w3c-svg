public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint.Gradient {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Linear: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x1: W3C.SVG.`2`.Types.Length?

        public let y1: W3C.SVG.`2`.Types.Length?

        public let x2: W3C.SVG.`2`.Types.Length?

        public let y2: W3C.SVG.`2`.Types.Length?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let gradientUnits: Units?

        public let gradientTransform: W3C.SVG.`2`.Types.Transform.List?

        public let spreadMethod: Spread?

        public init(
            id: String? = nil,
            x1: W3C.SVG.`2`.Types.Length? = nil,
            y1: W3C.SVG.`2`.Types.Length? = nil,
            x2: W3C.SVG.`2`.Types.Length? = nil,
            y2: W3C.SVG.`2`.Types.Length? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            gradientUnits: Units? = nil,
            gradientTransform: W3C.SVG.`2`.Types.Transform.List? = nil,
            spreadMethod: Spread? = nil
        ) {
            self.id = id
            self.x1 = x1
            self.y1 = y1
            self.x2 = x2
            self.y2 = y2
            self.href = href
            self.gradientUnits = gradientUnits
            self.gradientTransform = gradientTransform
            self.spreadMethod = spreadMethod
        }
    }
}

extension W3C.SVG.`2`.Paint.Gradient.Linear {

    public static let tagName = "linearGradient"
}

extension W3C.SVG.`2`.Paint.Gradient.Linear: Swift.Hashable {}
