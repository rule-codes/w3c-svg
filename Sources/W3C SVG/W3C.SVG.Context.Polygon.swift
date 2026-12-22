public import Geometry
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Polygon {

        public let polygon: Geometry<Double, W3C.SVG.Space>.Polygon

        public init(_ polygon: Geometry<Double, W3C.SVG.Space>.Polygon) {
            self.polygon = polygon
        }
    }
}

extension W3C.SVG.Context.Polygon: Swift.Equatable {}
extension W3C.SVG.Context.Polygon: Swift.Hashable {}
