public import W3C

extension W3C.SVG.`2`.Painting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Mask: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.`2`.SVGGeometry.X?

        public let y: W3C.SVG.`2`.SVGGeometry.Y?

        public let width: W3C.SVG.`2`.SVGGeometry.Width?

        public let height: W3C.SVG.`2`.SVGGeometry.Height?

        public let maskUnits: Units?

        public let maskContentUnits: Units?

        public init(
            id: String? = nil,
            x: W3C.SVG.`2`.SVGGeometry.X? = nil,
            y: W3C.SVG.`2`.SVGGeometry.Y? = nil,
            width: W3C.SVG.`2`.SVGGeometry.Width? = nil,
            height: W3C.SVG.`2`.SVGGeometry.Height? = nil,
            maskUnits: Units? = nil,
            maskContentUnits: Units? = nil
        ) {
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.maskUnits = maskUnits
            self.maskContentUnits = maskContentUnits
        }
    }
}

extension W3C.SVG.`2`.Painting.Mask {

    public static let tagName = "mask"
}

extension W3C.SVG.`2`.Painting.Mask: Swift.Hashable {}
