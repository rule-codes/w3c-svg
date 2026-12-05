public import W3C

extension W3C.SVG.`2`.Shapes {

    public typealias Ellipse = W3C.SVG.`2`.Ellipse
}

extension W3C.SVG.`2`.Ellipse {

    @inlinable
    public var cx: W3C.SVG.`2`.X { center.x }

    @inlinable
    public var cy: W3C.SVG.`2`.Y { center.y }

    @inlinable
    public var rx: W3C.SVG.`2`.Width { W3C.SVG.`2`.Width.quantized(semiaxes.major.underlying) }

    @inlinable
    public var ry: W3C.SVG.`2`.Height { W3C.SVG.`2`.Height.quantized(semiaxes.minor.underlying) }

    @inlinable
    public init(
        cx: W3C.SVG.`2`.X = .quantized(0),
        cy: W3C.SVG.`2`.Y = .quantized(0),
        rx: W3C.SVG.`2`.Width = .quantized(0),
        ry: W3C.SVG.`2`.Height = .quantized(0)
    ) {
        self.init(
            center: .init(x: cx, y: cy),
            semiaxes: .init(major: .quantized(rx.underlying), minor: .quantized(ry.underlying))
        )
    }
}

extension W3C.SVG.`2`.Ellipse: W3C.SVG.Element {

    public static let tagName = "ellipse"

    public static let isSelfClosing = false
}
