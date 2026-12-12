public import W3C

extension W3C.SVG.`2`.SVGGeometry.Circle {

    @inlinable
    public var cx: W3C.SVG.`2`.SVGGeometry.X { center.x }

    @inlinable
    public var cy: W3C.SVG.`2`.SVGGeometry.Y { center.y }

    @inlinable
    public var r: W3C.SVG.`2`.SVGGeometry.Radius { .quantized(radius.value) }

    @inlinable
    public init(
        cx: W3C.SVG.`2`.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.`2`.SVGGeometry.Y = .quantized(0),
        r: Magnitude<Double> = 0
    ) {
        self.init(center: .init(x: cx, y: cy), radius: r)
    }

    @inlinable
    @_disfavoredOverload
    public init(
        cx: W3C.SVG.`2`.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.`2`.SVGGeometry.Y = .quantized(0),
        r: W3C.SVG.`2`.SVGGeometry.Radius = .quantized(0)
    ) throws(Magnitude<Double>.Error) {
        try self.init(center: .init(x: cx, y: cy), radius: r)
    }
}

extension W3C.SVG.`2`.SVGGeometry.Circle: W3C.SVG.Element {

    public static let tagName = "circle"

    public static let isSelfClosing = false
}
