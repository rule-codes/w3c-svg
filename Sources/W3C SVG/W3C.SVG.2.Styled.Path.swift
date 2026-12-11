public import W3C

extension W3C.SVG.`2`.Styled {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct Path: Sendable, Hashable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.Path

        public var fill: W3C.SVG.`2`.Types.Color?

        public var fillRule: W3C.SVG.`2`.Painting.FillRule?

        public var stroke: Stroke?

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.Path,
            fill: W3C.SVG.`2`.Types.Color? = nil,
            fillRule: W3C.SVG.`2`.Painting.FillRule? = nil,
            stroke: Stroke? = nil
        ) {
            self.geometry = geometry
            self.fill = fill
            self.fillRule = fillRule
            self.stroke = stroke
        }
    }
}
