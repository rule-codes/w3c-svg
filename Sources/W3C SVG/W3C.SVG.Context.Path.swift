public import Geometry
public import W3C

extension W3C.SVG.Context {
    /// A path read as the SVG `path` element.
    public struct Path {

        public let path: Geometry<Double, W3C.SVG.Space>.Path

        public init(_ path: Geometry<Double, W3C.SVG.Space>.Path) {
            self.path = path
        }
    }
}
