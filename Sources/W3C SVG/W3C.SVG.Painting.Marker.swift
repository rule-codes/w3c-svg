public import W3C

extension W3C.SVG.Painting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Marker: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let viewBox: W3C.SVG.Types.View.Box?

        public let refX: W3C.SVG.SVGGeometry.X?

        public let refY: W3C.SVG.SVGGeometry.Y?

        public let markerWidth: W3C.SVG.SVGGeometry.Width?

        public let markerHeight: W3C.SVG.SVGGeometry.Height?

        public let orient: String?

        public let markerUnits: Units?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            id: String? = nil,
            viewBox: W3C.SVG.Types.View.Box? = nil,
            refX: W3C.SVG.SVGGeometry.X? = nil,
            refY: W3C.SVG.SVGGeometry.Y? = nil,
            markerWidth: W3C.SVG.SVGGeometry.Width? = nil,
            markerHeight: W3C.SVG.SVGGeometry.Height? = nil,
            orient: String? = nil,
            markerUnits: Units? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
        ) {
            self.id = id
            self.viewBox = viewBox
            self.refX = refX
            self.refY = refY
            self.markerWidth = markerWidth
            self.markerHeight = markerHeight
            self.orient = orient
            self.markerUnits = markerUnits
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.Painting.Marker {

    public static let tagName = "marker"
}

extension W3C.SVG.Painting.Marker: Swift.Hashable {}
