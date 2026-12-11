public import Geometry
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Ellipse {

        public let ellipse: Geometry<Double, W3C.SVG.Space>.Ellipse

        public init(_ ellipse: Geometry<Double, W3C.SVG.Space>.Ellipse) {
            self.ellipse = ellipse
        }
    }
}
