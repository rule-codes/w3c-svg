public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Symbol: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let width: W3C.SVG.SVGGeometry.Width?

        public let height: W3C.SVG.SVGGeometry.Height?

        public let viewBox: W3C.SVG.Types.View.Box?

        public let refX: W3C.SVG.SVGGeometry.X?

        public let refY: W3C.SVG.SVGGeometry.Y?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            id: String? = nil,
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            width: W3C.SVG.SVGGeometry.Width? = nil,
            height: W3C.SVG.SVGGeometry.Height? = nil,
            viewBox: W3C.SVG.Types.View.Box? = nil,
            refX: W3C.SVG.SVGGeometry.X? = nil,
            refY: W3C.SVG.SVGGeometry.Y? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
        ) {
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.viewBox = viewBox
            self.refX = refX
            self.refY = refY
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.Document.Symbol {

    public static let tagName = "symbol"
}

extension W3C.SVG.Document.Symbol: Swift.Hashable {}
