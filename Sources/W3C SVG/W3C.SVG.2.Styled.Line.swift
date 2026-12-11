public import W3C

extension W3C.SVG.`2`.Styled {
    @frozen public struct Line: Sendable, Hashable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.LineSegment

        public var stroke: Stroke?

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.LineSegment,
            stroke: Stroke? = nil
        ) {
            self.geometry = geometry
            self.stroke = stroke
        }
    }
}
