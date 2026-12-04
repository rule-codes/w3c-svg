public import W3C

extension W3C.SVG.`2`.Painting {

    public struct Marker: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let viewBox: W3C.SVG.`2`.Types.View.Box?

        public let refX: W3C.SVG.`2`.X?

        public let refY: W3C.SVG.`2`.Y?

        public let markerWidth: W3C.SVG.`2`.Width?

        public let markerHeight: W3C.SVG.`2`.Height?

        public let orient: String?

        public let markerUnits: Units?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.Fit?

        public init(
            id: String? = nil,
            viewBox: W3C.SVG.`2`.Types.View.Box? = nil,
            refX: W3C.SVG.`2`.X? = nil,
            refY: W3C.SVG.`2`.Y? = nil,
            markerWidth: W3C.SVG.`2`.Width? = nil,
            markerHeight: W3C.SVG.`2`.Height? = nil,
            orient: String? = nil,
            markerUnits: Units? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.Fit? = nil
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

extension W3C.SVG.`2`.Painting.Marker {

    public static let tagName = "marker"

    public static let isSelfClosing = false
}
