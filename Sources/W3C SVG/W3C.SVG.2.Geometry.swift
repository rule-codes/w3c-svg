public import Geometry
public import W3C

extension W3C.SVG.`2` {

    public typealias SVGGeometry = Geometry<Double, W3C.SVG.Space>
}

extension W3C.SVG.`2` {

    public typealias Circle = SVGGeometry.Circle

    public typealias Rectangle = SVGGeometry.Rectangle

    public typealias Ellipse = SVGGeometry.Ellipse

    public typealias Polygon = SVGGeometry.Polygon

    public typealias Path = SVGGeometry.Path

    public typealias Bezier = SVGGeometry.Bezier
}

extension W3C.SVG.`2` {

    public typealias X = SVGGeometry.X

    public typealias Y = SVGGeometry.Y

    public typealias Width = SVGGeometry.Width

    public typealias Height = SVGGeometry.Height

    public typealias Dx = SVGGeometry.Dx

    public typealias Dy = SVGGeometry.Dy

    public typealias Radius = SVGGeometry.Radius

    public typealias Point = SVGGeometry.Point<2>

    public typealias Vector = SVGGeometry.Vector<2>

    public typealias Degrees = Angle.Degree.Value<Double>
}

extension W3C.SVG.`2` {

    /// Homogeneous column-vector matrix; Space remains part of the type.
    public typealias Transform = Linear<Double, W3C.SVG.Space>.Matrix<3, 3>
}
