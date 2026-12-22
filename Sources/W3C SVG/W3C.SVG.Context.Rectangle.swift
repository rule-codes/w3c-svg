public import Geometry
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Rectangle {

        public let rectangle: Geometry<Double, W3C.SVG.Space>.Rectangle

        public init(_ rectangle: Geometry<Double, W3C.SVG.Space>.Rectangle) {
            self.rectangle = rectangle
        }
    }
}

extension W3C.SVG.Context.Rectangle: Swift.Equatable {}
extension W3C.SVG.Context.Rectangle: Swift.Hashable {}
