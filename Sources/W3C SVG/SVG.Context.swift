import Formatter
public import Geometry
public import Segment
public import W3C

extension Geometry<Double, W3C.SVG.Space>.Circle {

    public var svg: W3C.SVG.Context.Circle { W3C.SVG.Context.Circle(self) }
}

extension W3C.SVG.Context.Circle {

    public var element: W3C.SVG.`2`.SVGGeometry.Circle? {
        circle
    }
}

extension Geometry.Orthotope where N == 2, Scalar == Double, Space == W3C.SVG.Space {

    public var svg: W3C.SVG.Context.Rectangle { W3C.SVG.Context.Rectangle(self) }
}

extension W3C.SVG.Context.Rectangle {

    public var element: W3C.SVG.`2`.SVGGeometry.Rectangle? {
        guard rectangle.width.underlying >= 0, rectangle.height.underlying >= 0 else {
            return nil
        }
        return W3C.SVG.`2`.SVGGeometry.Rectangle(
            x: rectangle.llx,
            y: rectangle.lly,
            width: rectangle.width,
            height: rectangle.height
        )
    }
}

extension Geometry<Double, W3C.SVG.Space>.Ellipse {

    public var svg: W3C.SVG.Context.Ellipse { W3C.SVG.Context.Ellipse(self) }
}

extension W3C.SVG.Context.Ellipse {

    public var element: W3C.SVG.`2`.SVGGeometry.Ellipse? {
        guard ellipse.orientation.angle.underlying == 0 else { return nil }
        return ellipse
    }
}

extension Segment::Segment where Point == Geometry<Double, W3C.SVG.Space>.Point<2> {
    public var svg: W3C.SVG.Context.Segment { .init(self) }
}

extension W3C.SVG.Context.Segment {

    public var element: W3C.SVG.`2`.Shapes.Line {
        W3C.SVG.`2`.Shapes.Line(
            x1: segment.start.x,
            y1: segment.start.y,
            x2: segment.end.x,
            y2: segment.end.y
        )
    }
}

extension Geometry<Double, W3C.SVG.Space>.Polygon {

    public var svg: W3C.SVG.Context.Polygon { W3C.SVG.Context.Polygon(self) }
}

extension W3C.SVG.Context.Polygon {

    public var element: W3C.SVG.`2`.SVGGeometry.Polygon {
        polygon
    }
}

extension Geometry.Path where Scalar == Double, Space == W3C.SVG.Space {

    public var svg: W3C.SVG.Context.Path { W3C.SVG.Context.Path(self) }
}

extension W3C.SVG.Context.Path {

    public var element: W3C.SVG.`2`.Paths.Path {
        W3C.SVG.`2`.Paths.Path(geometry: path)
    }
}
