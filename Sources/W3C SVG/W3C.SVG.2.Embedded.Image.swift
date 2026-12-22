public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Embedded {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Image: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.`2`.SVGGeometry.X?

        public let y: W3C.SVG.`2`.SVGGeometry.Y?

        public let width: W3C.SVG.`2`.SVGGeometry.Width?

        public let height: W3C.SVG.`2`.SVGGeometry.Height?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.Fit?

        public init(
            x: W3C.SVG.`2`.SVGGeometry.X? = nil,
            y: W3C.SVG.`2`.SVGGeometry.Y? = nil,
            width: W3C.SVG.`2`.SVGGeometry.Width? = nil,
            height: W3C.SVG.`2`.SVGGeometry.Height? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.Fit? = nil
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

extension W3C.SVG.`2`.Embedded.Image {

    public static let tagName = "image"
}

extension W3C.SVG.`2`.Embedded.Image: Swift.Hashable {}
