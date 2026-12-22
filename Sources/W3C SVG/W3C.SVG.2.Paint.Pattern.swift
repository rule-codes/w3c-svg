public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Pattern: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.`2`.SVGGeometry.X?

        public let y: W3C.SVG.`2`.SVGGeometry.Y?

        public let width: W3C.SVG.`2`.SVGGeometry.Width?

        public let height: W3C.SVG.`2`.SVGGeometry.Height?

        public let viewBox: W3C.SVG.`2`.Types.View.Box?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let patternUnits: Units?

        public let patternContentUnits: Units?

        public let patternTransform: W3C.SVG.`2`.Types.Transform.List?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.Fit?

        public init(
            id: String? = nil,
            x: W3C.SVG.`2`.SVGGeometry.X? = nil,
            y: W3C.SVG.`2`.SVGGeometry.Y? = nil,
            width: W3C.SVG.`2`.SVGGeometry.Width? = nil,
            height: W3C.SVG.`2`.SVGGeometry.Height? = nil,
            viewBox: W3C.SVG.`2`.Types.View.Box? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            patternUnits: Units? = nil,
            patternContentUnits: Units? = nil,
            patternTransform: W3C.SVG.`2`.Types.Transform.List? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.Fit? = nil
        ) {
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.viewBox = viewBox
            self.href = href
            self.patternUnits = patternUnits
            self.patternContentUnits = patternContentUnits
            self.patternTransform = patternTransform
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.`2`.Paint.Pattern {

    public static let tagName = "pattern"
}

extension W3C.SVG.`2`.Paint.Pattern: Swift.Hashable {}
