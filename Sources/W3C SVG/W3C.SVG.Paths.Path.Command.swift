public import Geometry
public import W3C

extension W3C.SVG.Paths.Path {

    @frozen public enum Command: Sendable, Equatable {

        case moveTo(W3C.SVG.SVGGeometry.Point<2>)

        case lineTo(W3C.SVG.SVGGeometry.Point<2>)

        case horizontalLineTo(x: W3C.SVG.SVGGeometry.X)

        case verticalLineTo(y: W3C.SVG.SVGGeometry.Y)

        case cubicBezier(W3C.SVG.SVGGeometry.Bezier)

        case smoothCubicBezier(
            control2: W3C.SVG.SVGGeometry.Point<2>,
            end: W3C.SVG.SVGGeometry.Point<2>
        )

        case quadraticBezier(
            control: W3C.SVG.SVGGeometry.Point<2>,
            end: W3C.SVG.SVGGeometry.Point<2>
        )

        case smoothQuadraticBezier(end: W3C.SVG.SVGGeometry.Point<2>)

        case arc(Arc)

        case closePath
    }
}

extension W3C.SVG.Paths.Path.Command: Swift.Hashable {}
