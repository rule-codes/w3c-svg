public import W3C

extension W3C.SVG.`2`.Styled {
    public struct Line: Sendable, Hashable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.Line.Segment

        public var stroke: Stroke?

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.Line.Segment,
            stroke: Stroke? = nil
        ) {
            self.geometry = geometry
            self.stroke = stroke
        }
    }
}
