public import W3C

extension W3C.SVG.`2`.Styled {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct Polygon: Sendable, Hashable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.Polygon

        public var fill: W3C.SVG.`2`.Types.Color?

        public var stroke: Stroke?

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.Polygon,
            fill: W3C.SVG.`2`.Types.Color? = nil,
            stroke: Stroke? = nil
        ) {
            self.geometry = geometry
            self.fill = fill
            self.stroke = stroke
        }
    }
}
