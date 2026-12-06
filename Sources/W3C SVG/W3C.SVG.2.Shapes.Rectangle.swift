public import W3C

extension W3C.SVG.`2`.SVGGeometry.Rectangle {

    @inlinable
    public var x: W3C.SVG.`2`.SVGGeometry.X { llx }

    @inlinable
    public var y: W3C.SVG.`2`.SVGGeometry.Y { lly }
}

extension W3C.SVG.`2`.SVGGeometry.Rectangle: W3C.SVG.Element {

    public static let tagName = "rect"

    public static let isSelfClosing = false
}
