public import W3C

extension W3C.SVG.`2`.Styled {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct Rectangle: Sendable, Hashable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.Rectangle

        public var fill: W3C.SVG.`2`.Types.Color?

        public var stroke: Stroke?

        public var rx: W3C.SVG.`2`.SVGGeometry.Width?

        public var ry: W3C.SVG.`2`.SVGGeometry.Height?

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.Rectangle,
            fill: W3C.SVG.`2`.Types.Color? = nil,
            stroke: Stroke? = nil,
            rx: W3C.SVG.`2`.SVGGeometry.Width? = nil,
            ry: W3C.SVG.`2`.SVGGeometry.Height? = nil
        ) {
            self.geometry = geometry
            self.fill = fill
            self.stroke = stroke
            self.rx = rx
            self.ry = ry
        }
    }
}
