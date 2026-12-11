public import Geometry
public import W3C

extension W3C.SVG.`2` {

    public typealias SVGGeometry = Geometry<Double, W3C.SVG.Space>

    public typealias Degrees = Angle.Degree.Value<Double>

    public typealias Transform = Linear<Double, W3C.SVG.Space>.Matrix<3, 3>
}
