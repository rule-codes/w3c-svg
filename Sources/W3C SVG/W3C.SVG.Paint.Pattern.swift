public import IETF_RFC_3987
public import W3C

extension W3C.SVG.Paint {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Pattern: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let width: W3C.SVG.SVGGeometry.Width?

        public let height: W3C.SVG.SVGGeometry.Height?

        public let viewBox: W3C.SVG.Types.View.Box?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let patternUnits: Units?

        public let patternContentUnits: Units?

        public let patternTransform: W3C.SVG.Types.Transform.List?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            id: String? = nil,
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            width: W3C.SVG.SVGGeometry.Width? = nil,
            height: W3C.SVG.SVGGeometry.Height? = nil,
            viewBox: W3C.SVG.Types.View.Box? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            patternUnits: Units? = nil,
            patternContentUnits: Units? = nil,
            patternTransform: W3C.SVG.Types.Transform.List? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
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

extension W3C.SVG.Paint.Pattern {

    public static let tagName = "pattern"
}

extension W3C.SVG.Paint.Pattern: Swift.Hashable {}
