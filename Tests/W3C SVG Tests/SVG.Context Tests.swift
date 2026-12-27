import Angle
import Testing
import W3C_SVG

enum `SVG.Context Tests` {}

extension `SVG.Context Tests` {
    @Suite
    struct `Shape contexts` {
        @Test
        func `a circle becomes a circle element`() {
            let circle = W3C.SVG.SVGGeometry.Circle(cx: 10, cy: 20, r: 5)
            #expect(circle.svg.element == circle)
        }

        @Test
        func `a rectangle becomes a rect element`() {
            let rectangle = W3C.SVG.SVGGeometry.Rectangle(x: 1, y: 2, width: 30, height: 40)
            let element = rectangle.svg.element
            #expect(element?.x == 1)
            #expect(element?.y == 2)
            #expect(element?.width == 30)
            #expect(element?.height == 40)
        }

        @Test
        func `a rectangle of negative size has no rect element, and one without size has`() {
            #expect(W3C.SVG.SVGGeometry.Rectangle(x: 1, y: 2, width: -30, height: 40).svg.element == nil)
            #expect(W3C.SVG.SVGGeometry.Rectangle(x: 1, y: 2, width: 30, height: -40).svg.element == nil)
            #expect(W3C.SVG.SVGGeometry.Rectangle(x: 1, y: 2, width: 0, height: 0).svg.element != nil)
        }

        @Test
        func `an unrotated ellipse maps the semi-major axis to rx`() {
            let ellipse = W3C.SVG.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: 80, ry: 40)
            let element = ellipse.svg.element
            #expect(element?.cx == 100)
            #expect(element?.cy == 50)
            #expect(element?.rx == 80)
            #expect(element?.ry == 40)
        }

        @Test
        func `a rotated ellipse has no ellipse element`() throws {
            let unrotated = W3C.SVG.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: 80, ry: 40)
            let ellipse = try #require(unrotated.rotated(by: Angle.Radian.Value<Double>(_unchecked: 0.5)))
            #expect(ellipse.svg.element == nil)
        }

        @Test
        func `a polygon becomes a polygon element`() throws {
            let polygon = try W3C.SVG.SVGGeometry.Polygon(vertices: [
                W3C.SVG.SVGGeometry.Point<2>(x: 0, y: 0),
                W3C.SVG.SVGGeometry.Point<2>(x: 10, y: 0),
                W3C.SVG.SVGGeometry.Point<2>(x: 0, y: 10),
            ])
            let element = polygon.svg.element
            let expected = try W3C.SVG.SVGGeometry.Polygon(coordinates: [(0, 0), (10, 0), (0, 10)])
            #expect(element.points == expected.points)
        }

        @Test
        func `a line segment becomes a line element`() {
            let segment = W3C.SVG.SVGGeometry.LineSegment(start: .init(x: 1, y: 2), end: .init(x: 3, y: 4))
            let element = segment.svg.element
            #expect(element.x1 == 1)
            #expect(element.y1 == 2)
            #expect(element.x2 == 3)
            #expect(element.y2 == 4)
        }

        @Test
        func `a path becomes a path element that writes its geometry`() throws {
            let path = try W3C.SVG.Paths.Path.Parser.parse("M 0 0 L 10 10 Z")
            let element = path.svg.element
            #expect(element.geometry == path)
            #expect(element.d == "M0,0 L10,10 Z")
        }
    }
}
