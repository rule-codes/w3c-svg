public import Geometry
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Path {

        public let path: Geometry<Double, W3C.SVG.Space>.Path

        public init(_ path: Geometry<Double, W3C.SVG.Space>.Path) {
            self.path = path
        }
    }
}

extension W3C.SVG.Context.Path: Swift.Equatable {}
extension W3C.SVG.Context.Path: Swift.Hashable {}
