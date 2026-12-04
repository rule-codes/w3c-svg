public import Geometry
public import W3C

extension W3C.SVG.Context {
    /// A circle read as the SVG `circle` element.
    public struct Circle {

        public let circle: Geometry<Double, W3C.SVG.Space>.Circle

        public init(_ circle: Geometry<Double, W3C.SVG.Space>.Circle) {
            self.circle = circle
        }
    }
}
