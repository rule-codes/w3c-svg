public import W3C

extension W3C.SVG.SVGGeometry.Rectangle {

    @inlinable
    public var x: W3C.SVG.SVGGeometry.X { llx }

    @inlinable
    public var y: W3C.SVG.SVGGeometry.Y { lly }
}

extension W3C.SVG.SVGGeometry.Rectangle: W3C.SVG.Element {

    public static let tagName = "rect"
}
