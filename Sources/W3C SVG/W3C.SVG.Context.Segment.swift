import Formatter
public import Geometry
public import Segment
public import W3C

extension W3C.SVG.Context {
    @frozen public struct Segment {

        public let segment: Geometry<Double, W3C.SVG.Space>.LineSegment

        public init(_ segment: Geometry<Double, W3C.SVG.Space>.LineSegment) {
            self.segment = segment
        }
    }
}

extension W3C.SVG.Context.Segment: Swift.Equatable {}
extension W3C.SVG.Context.Segment: Swift.Hashable {}
