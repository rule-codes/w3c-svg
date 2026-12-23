public import W3C

extension W3C.SVG.SVGGeometry.Ellipse {

    @inlinable
    public var cx: W3C.SVG.SVGGeometry.X { center.x }

    @inlinable
    public var cy: W3C.SVG.SVGGeometry.Y { center.y }

    @inlinable
    public var rx: W3C.SVG.SVGGeometry.Width { W3C.SVG.SVGGeometry.Width.quantized(semiaxes.major.value) }

    @inlinable
    public var ry: W3C.SVG.SVGGeometry.Height { W3C.SVG.SVGGeometry.Height.quantized(semiaxes.minor.value) }

    @inlinable
    public init(
        cx: W3C.SVG.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.SVGGeometry.Y = .quantized(0),
        rx: Magnitude<Double> = 0,
        ry: Magnitude<Double> = 0
    ) {
        self.init(center: .init(x: cx, y: cy), semiaxes: .init(major: rx, minor: ry))
    }

    @inlinable
    @_disfavoredOverload
    public init(
        cx: W3C.SVG.SVGGeometry.X = .quantized(0),
        cy: W3C.SVG.SVGGeometry.Y = .quantized(0),
        rx: W3C.SVG.SVGGeometry.Width = .quantized(0),
        ry: W3C.SVG.SVGGeometry.Height = .quantized(0)
    ) throws(Magnitude<Double>.Error) {
        self.init(
            center: .init(x: cx, y: cy),
            semiaxes: try .init(major: rx.underlying, minor: ry.underlying)
        )
    }
}

extension W3C.SVG.SVGGeometry.Ellipse: W3C.SVG.Element {

    public static let tagName = "ellipse"
}
