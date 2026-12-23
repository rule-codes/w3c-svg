public import IETF_RFC_3987
public import W3C

extension W3C.SVG.Embedded {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Image: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let width: W3C.SVG.SVGGeometry.Width?

        public let height: W3C.SVG.SVGGeometry.Height?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            width: W3C.SVG.SVGGeometry.Width? = nil,
            height: W3C.SVG.SVGGeometry.Height? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
        ) {
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.href = href
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.Embedded.Image {

    public static let tagName = "image"
}

extension W3C.SVG.Embedded.Image: Swift.Hashable {}
