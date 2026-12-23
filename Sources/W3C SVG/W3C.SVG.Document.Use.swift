public import IETF_RFC_3987
public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Use: W3C.SVG.Element, Sendable, Equatable {

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let width: W3C.SVG.SVGGeometry.Width?

        public let height: W3C.SVG.SVGGeometry.Height?

        public init(
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            width: W3C.SVG.SVGGeometry.Width? = nil,
            height: W3C.SVG.SVGGeometry.Height? = nil
        ) {
            self.href = href
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}

extension W3C.SVG.Document.Use {

    public static let tagName = "use"
}

extension W3C.SVG.Document.Use: Swift.Hashable {}
