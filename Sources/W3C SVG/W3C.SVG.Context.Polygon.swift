public import Geometry
public import W3C

extension W3C.SVG.Context {
    /// A polygon read as the SVG `polygon` element.
    public struct Polygon {

        public let polygon: Geometry<Double, W3C.SVG.Space>.Polygon

        public init(_ polygon: Geometry<Double, W3C.SVG.Space>.Polygon) {
            self.polygon = polygon
        }
    }
}
