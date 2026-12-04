public import Geometry
public import W3C

extension W3C.SVG.Context {
    /// A rectangle read as the SVG `rect` element.
    public struct Rectangle {

        public let rectangle: Geometry<Double, W3C.SVG.Space>.Rectangle

        public init(_ rectangle: Geometry<Double, W3C.SVG.Space>.Rectangle) {
            self.rectangle = rectangle
        }
    }
}
