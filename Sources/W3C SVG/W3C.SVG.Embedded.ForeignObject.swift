public import W3C

extension W3C.SVG.Embedded {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct ForeignObject: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let width: W3C.SVG.SVGGeometry.Width?

        public let height: W3C.SVG.SVGGeometry.Height?

        public init(
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            width: W3C.SVG.SVGGeometry.Width? = nil,
            height: W3C.SVG.SVGGeometry.Height? = nil
        ) {
            self.x = x
            self.y = y
            self.width = width
            self.height = height
        }
    }
}

extension W3C.SVG.Embedded.ForeignObject {

    public static let tagName = "foreignObject"
}

extension W3C.SVG.Embedded.ForeignObject: Swift.Hashable {}
