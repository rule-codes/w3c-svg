public import W3C

extension W3C.SVG.SVGGeometry.Circle {

    @inlinable
    public var cx: W3C.SVG.SVGGeometry.X { center.x }

    @inlinable
    public var cy: W3C.SVG.SVGGeometry.Y { center.y }

    @inlinable
    public var r: W3C.SVG.SVGGeometry.Radius { .quantized(radius.value) }

    @inlinable
    public init(
        cx: W3C.SVG.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.SVGGeometry.Y = .quantized(0),
        r: Magnitude<Double> = 0
    ) {
        self.init(center: .init(x: cx, y: cy), radius: r)
    }

    @inlinable
    @_disfavoredOverload
    public init(
        cx: W3C.SVG.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.SVGGeometry.Y = .quantized(0),
        r: W3C.SVG.SVGGeometry.Radius = .quantized(0)
    ) throws(Magnitude<Double>.Error) {
        try self.init(center: .init(x: cx, y: cy), radius: r)
    }
}

extension W3C.SVG.SVGGeometry.Circle: W3C.SVG.Element {

    public static let tagName = "circle"
}
