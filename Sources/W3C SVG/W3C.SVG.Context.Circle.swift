public import Geometry
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Circle {

        public let circle: Geometry<Double, W3C.SVG.Space>.Circle

        public init(_ circle: Geometry<Double, W3C.SVG.Space>.Circle) {
            self.circle = circle
        }
    }
}

extension W3C.SVG.Context.Circle: Swift.Equatable {}
extension W3C.SVG.Context.Circle: Swift.Hashable {}
