public import W3C

extension W3C.SVG.Shapes {
    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Line: Sendable, Hashable {

        public let segment: W3C.SVG.SVGGeometry.LineSegment

        public init(_ segment: W3C.SVG.SVGGeometry.LineSegment) {
            self.segment = segment
        }
    }
}

extension W3C.SVG.Shapes.Line {

    @inlinable
    public var x1: W3C.SVG.SVGGeometry.X { segment.start.x }

    @inlinable
    public var y1: W3C.SVG.SVGGeometry.Y { segment.start.y }

    @inlinable
    public var x2: W3C.SVG.SVGGeometry.X { segment.end.x }

    @inlinable
    public var y2: W3C.SVG.SVGGeometry.Y { segment.end.y }

    public init(
        x1: W3C.SVG.SVGGeometry.X = .quantized(0),
        y1: W3C.SVG.SVGGeometry.Y = .quantized(0),
        x2: W3C.SVG.SVGGeometry.X = .quantized(0),
        y2: W3C.SVG.SVGGeometry.Y = .quantized(0)
    ) {
        self.init(.init(start: .init(x: x1, y: y1), end: .init(x: x2, y: y2)))
    }
}

extension W3C.SVG.Shapes.Line: W3C.SVG.Element {

    public static let tagName = "line"
}
