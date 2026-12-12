import Formatter
public import W3C

extension W3C.SVG.`2`.SVGGeometry.Polygon {

    public var points: String {
        var value = ""
        for (index, vertex) in vertices.enumerated() {
            if index > 0 { value += " " }
            value += vertex.x.formatted(Formatter.Number())
            value += "," + vertex.y.formatted(Formatter.Number())
        }
        return value
    }

    public init(
        coordinates: [(W3C.SVG.`2`.SVGGeometry.X, W3C.SVG.`2`.SVGGeometry.Y)]
    ) throws(W3C.SVG.`2`.SVGGeometry.Polygon.Error) {
        try self.init(vertices: coordinates.map { .init(x: $0.0, y: $0.1) })
    }

    public init(
        _ first: (W3C.SVG.`2`.SVGGeometry.X, W3C.SVG.`2`.SVGGeometry.Y),
        _ second: (W3C.SVG.`2`.SVGGeometry.X, W3C.SVG.`2`.SVGGeometry.Y),
        _ third: (W3C.SVG.`2`.SVGGeometry.X, W3C.SVG.`2`.SVGGeometry.Y),
        _ remaining: (W3C.SVG.`2`.SVGGeometry.X, W3C.SVG.`2`.SVGGeometry.Y)...
    ) {
        self.init(
            .init(x: first.0, y: first.1),
            .init(x: second.0, y: second.1),
            .init(x: third.0, y: third.1),
            remaining: remaining.map { .init(x: $0.0, y: $0.1) }
        )
    }
}

extension W3C.SVG.`2`.SVGGeometry.Polygon: W3C.SVG.Element {

    public static let tagName = "polygon"

    public static let isSelfClosing = false
}
