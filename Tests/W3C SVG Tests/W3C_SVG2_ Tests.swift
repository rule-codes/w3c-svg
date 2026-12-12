import IETF_RFC_3987
import Testing
@testable import W3C_SVG

enum `W3C_SVG2_ Tests` {}

extension `W3C_SVG2_ Tests` {
    @Suite
    struct `W3C SVG2 - Basic Functionality` {
    }
}

extension `W3C_SVG2_ Tests`.`W3C SVG2 - Basic Functionality` {
    @Suite
    struct `Paint - Gradient Units and Spread Methods` {
        @Test
        func `Gradient.Linear GradientUnits`() {
            let userSpace = W3C.SVG.`2`.Paint.Gradient.Units.userSpaceOnUse
            let objectBBox = W3C.SVG.`2`.Paint.Gradient.Units.objectBoundingBox
            #expect(userSpace.rawValue == "userSpaceOnUse")
            #expect(objectBBox.rawValue == "objectBoundingBox")
        }

        @Test
        func `Gradient.Linear SpreadMethod`() {
            let pad = W3C.SVG.`2`.Paint.Gradient.Spread.pad
            let reflect = W3C.SVG.`2`.Paint.Gradient.Spread.reflect
            let repeatSpread = W3C.SVG.`2`.Paint.Gradient.Spread.repeat
            #expect(pad.rawValue == "pad")
            #expect(reflect.rawValue == "reflect")
            #expect(repeatSpread.rawValue == "repeat")
        }

        @Test
        func `Gradient.Radial GradientUnits`() {
            let userSpace = W3C.SVG.`2`.Paint.Gradient.Units.userSpaceOnUse
            let objectBBox = W3C.SVG.`2`.Paint.Gradient.Units.objectBoundingBox
            #expect(userSpace.rawValue == "userSpaceOnUse")
            #expect(objectBBox.rawValue == "objectBoundingBox")
        }

        @Test
        func `Gradient.Radial SpreadMethod`() {
            let pad = W3C.SVG.`2`.Paint.Gradient.Spread.pad
            let reflect = W3C.SVG.`2`.Paint.Gradient.Spread.reflect
            let repeatSpread = W3C.SVG.`2`.Paint.Gradient.Spread.repeat
            #expect(pad.rawValue == "pad")
            #expect(reflect.rawValue == "reflect")
            #expect(repeatSpread.rawValue == "repeat")
        }

        @Test
        func `Pattern Units`() {
            let userSpace = W3C.SVG.`2`.Paint.Pattern.Units.userSpaceOnUse
            let objectBBox = W3C.SVG.`2`.Paint.Pattern.Units.objectBoundingBox
            #expect(userSpace.rawValue == "userSpaceOnUse")
            #expect(objectBBox.rawValue == "objectBoundingBox")
        }
    }
}

enum `W3C.SVG.2.Document.SVG Tests` {}

extension `W3C.SVG.2.Document.SVG Tests` {
    @Suite
    struct Test {
        @Test
        func `SVG creation`() {
            let svg = W3C.SVG.`2`.Document.SVG(
                width: .number(100),
                height: .number(100),
                viewBox: W3C.SVG.`2`.Types.View.Box(width: 100, height: 100)
            )
            #expect(svg.width == .number(100))
            #expect(svg.height == .number(100))
            #expect(svg.viewBox?.description == "0 0 100 100")
        }

        @Test
        func `SVG tag name`() {
            #expect(W3C.SVG.`2`.Document.SVG.tagName == "svg")
        }

        @Test
        func `SVG with position`() {
            let svg = W3C.SVG.`2`.Document.SVG(
                x: .number(10),
                y: .number(20),
                width: .number(100),
                height: .number(100)
            )
            #expect(svg.x == .number(10))
            #expect(svg.y == .number(20))
        }
    }
}

enum `W3C.SVG.2.Types.Length Tests` {}

extension `W3C.SVG.2.Types.Length Tests` {
    @Suite
    struct Test {
        @Test
        func `Length pixels`() {
            #expect(W3C.SVG.`2`.Types.Length.px(100).description == "100px")
        }

        @Test
        func `Length percentage`() {
            #expect(W3C.SVG.`2`.Types.Length.percentage(50).description == "50%")
        }

        @Test
        func `Length em`() {
            #expect(W3C.SVG.`2`.Types.Length.em(2.5).description == "2.5em")
        }

        @Test
        func `Length formatted`() {
            let length1: W3C.SVG.`2`.Types.Length = 1
            #expect(length1.description == "1")
        }
    }
}

enum `W3C.SVG.2.Types.Color Tests` {}

extension `W3C.SVG.2.Types.Color Tests` {
    @Suite
    struct Test {
        @Test
        func `Color named`() {
            #expect(W3C.SVG.`2`.Types.Color.named("red").description == "red")
        }

        @Test
        func `Color hex`() {
            #expect(W3C.SVG.`2`.Types.Color.hex("FF0000").description == "#FF0000")
        }

        @Test
        func `Color RGB`() {
            #expect(W3C.SVG.`2`.Types.Color.rgb(r: 255, g: 0, b: 0).description == "rgb(255, 0, 0)")
        }
    }
}

enum `W3C.SVG.2.Types.Transform Tests` {}

extension `W3C.SVG.2.Types.Transform Tests` {
    @Suite
    struct Test {
        @Test
        func `Transform translate`() {
            #expect(
                W3C.SVG.`2`.Types.Transform.translate(x: 10, y: 20).description == "translate(10 20)"
            )
        }

        @Test
        func `Transform rotate`() {
            #expect(W3C.SVG.`2`.Types.Transform.rotate(angle: 45).description == "rotate(45)")
        }

        @Test
        func `Transform scale`() {
            #expect(W3C.SVG.`2`.Types.Transform.scale(x: 2, y: 3).description == "scale(2 3)")
        }
    }
}

enum `W3C.SVG.2.Types.View.Box Tests` {}

extension `W3C.SVG.2.Types.View.Box Tests` {
    @Suite
    struct Test {
        @Test
        func `View.Box creation`() {
            let vb = W3C.SVG.`2`.Types.View.Box(width: 100, height: 200)
            #expect(vb.description == "0 0 100 200")
        }

        @Test
        func `View.Box with offset`() {
            let vb = W3C.SVG.`2`.Types.View.Box(minX: 10, minY: 20, width: 100, height: 200)
            #expect(vb.description == "10 20 100 200")
        }
    }
}

@Suite
struct `Circle Tests` {
    @Test
    func `Circle creation`() {
        let circle = W3C.SVG.`2`.SVGGeometry.Circle(cx: 50, cy: 50, r: 40)
        #expect(circle.cx == 50)
        #expect(circle.cy == 50)
        #expect(circle.r == 40)
    }

    @Test
    func `Circle from a radius read from outside`() throws {
        let valid: W3C.SVG.`2`.SVGGeometry.Radius = 3.5
        let circle = try W3C.SVG.`2`.SVGGeometry.Circle(cx: 9, cy: 8, r: valid)
        #expect(circle == W3C.SVG.`2`.SVGGeometry.Circle(cx: 9, cy: 8, r: 3.5))
        let negative: W3C.SVG.`2`.SVGGeometry.Radius = -1
        #expect(throws: Magnitude<Double>.Error.negative) {
            try W3C.SVG.`2`.SVGGeometry.Circle(cx: 9, cy: 8, r: negative)
        }
    }

    @Test
    func `Circle tag name`() {
        #expect(W3C.SVG.`2`.SVGGeometry.Circle.tagName == "circle")
    }
}

@Suite
struct `Rectangle Tests` {
    @Test
    func `Rectangle creation`() {
        let rect = W3C.SVG.`2`.SVGGeometry.Rectangle(x: 10, y: 10, width: 100, height: 80)
        #expect(rect.x == 10)
        #expect(rect.y == 10)
        #expect(rect.width == 100)
        #expect(rect.height == 80)
    }

}

@Suite
struct `Ellipse Tests` {
    @Test
    func `Ellipse creation`() {
        let ellipse = W3C.SVG.`2`.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: 80, ry: 40)
        #expect(ellipse.cx == 100)
        #expect(ellipse.cy == 50)
        #expect(ellipse.rx == 80)
        #expect(ellipse.ry == 40)
    }

    @Test
    func `Ellipse from semi-axes read from outside`() throws {
        let rx: W3C.SVG.`2`.SVGGeometry.Width = 80
        let ry: W3C.SVG.`2`.SVGGeometry.Height = 40
        let ellipse = try W3C.SVG.`2`.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: rx, ry: ry)
        #expect(ellipse == W3C.SVG.`2`.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: 80, ry: 40))
        let negative: W3C.SVG.`2`.SVGGeometry.Height = -1
        #expect(throws: Magnitude<Double>.Error.negative) {
            try W3C.SVG.`2`.SVGGeometry.Ellipse(cx: 100, cy: 50, rx: rx, ry: negative)
        }
    }
}

@Suite
struct `Line Tests` {
    @Test
    func `Line creation`() {
        let line = W3C.SVG.`2`.Shapes.Line(x1: 0, y1: 0, x2: 100, y2: 100)
        #expect(line.x1 == 0)
        #expect(line.y1 == 0)
        #expect(line.x2 == 100)
        #expect(line.y2 == 100)
    }
}

enum `W3C.SVG.2.Shapes.Polyline Tests` {}

extension `W3C.SVG.2.Shapes.Polyline Tests` {
    @Suite
    struct Test {
        @Test
        func `Polyline creation`() {
            let polyline = W3C.SVG.`2`.Shapes.Polyline(points: "0,0 50,50 100,0")
            #expect(polyline.points == "0,0 50,50 100,0")
        }

        @Test
        func `Polyline tag name`() {
            #expect(W3C.SVG.`2`.Shapes.Polyline.tagName == "polyline")
        }

        @Test
        func `Polyline with space-separated points`() {
            let polyline = W3C.SVG.`2`.Shapes.Polyline(points: "0 0 50 50 100 0")
            #expect(polyline.points == "0 0 50 50 100 0")
        }
    }
}

@Suite
struct `Polygon Tests` {
    @Test
    func `Polygon creation`() throws {
        let polygon = try W3C.SVG.`2`.SVGGeometry.Polygon(coordinates: [(50, 0), (100, 100), (0, 100)])
        #expect(polygon.vertices.count == 3)
    }

    @Test
    func `Polygon from three or more coordinates`() throws {
        let triangle = W3C.SVG.`2`.SVGGeometry.Polygon((50, 0), (100, 100), (0, 100))
        #expect(triangle == (try W3C.SVG.`2`.SVGGeometry.Polygon(coordinates: [(50, 0), (100, 100), (0, 100)])))
        let square = W3C.SVG.`2`.SVGGeometry.Polygon((0, 0), (10, 0), (10, 10), (0, 10))
        #expect(square.points == "0,0 10,0 10,10 0,10")
    }

    @Test
    func `Polygon from fewer than three coordinates throws`() {
        #expect(throws: W3C.SVG.`2`.SVGGeometry.Polygon.Error.self) {
            try W3C.SVG.`2`.SVGGeometry.Polygon(coordinates: [(0, 0), (10, 0)])
        }
    }

    @Test
    func `Polygon triangle`() throws {
        let triangle = try W3C.SVG.`2`.SVGGeometry.Polygon(coordinates: [(50, 0), (100, 100), (0, 100)])
        #expect(triangle.vertices.count == 3)
        #expect(triangle.vertices[0].x == 50)
        #expect(triangle.vertices[0].y == 0)
    }
}

enum `W3C.SVG.2.Document.Group Tests` {}

extension `W3C.SVG.2.Document.Group Tests` {
    @Suite
    struct Test {
        @Test
        func `Group creation`() {
            let group = W3C.SVG.`2`.Document.Group(id: "myGroup")
            #expect(group.id == "myGroup")
        }

        @Test
        func `Group tag name`() {
            #expect(W3C.SVG.`2`.Document.Group.tagName == "g")
        }

        @Test
        func `Group without id`() {
            let group = W3C.SVG.`2`.Document.Group()
            #expect(group.id == nil)
        }
    }
}

enum `W3C.SVG.2.Document.Defs Tests` {}

extension `W3C.SVG.2.Document.Defs Tests` {
    @Suite
    struct Test {
        @Test
        func `Defs creation`() {
            let defs = W3C.SVG.`2`.Document.Defs()
            #expect(defs.id == nil)
        }

        @Test
        func `Defs tag name`() {
            #expect(W3C.SVG.`2`.Document.Defs.tagName == "defs")
        }

        @Test
        func `Defs with id`() {
            let defs = W3C.SVG.`2`.Document.Defs(id: "myDefs")
            #expect(defs.id == "myDefs")
        }
    }
}

enum `W3C.SVG.2.Document.Symbol Tests` {}

extension `W3C.SVG.2.Document.Symbol Tests` {
    @Suite
    struct Test {
        @Test
        func `Symbol creation`() {
            let symbol = W3C.SVG.`2`.Document.Symbol(
                id: "icon",
                viewBox: W3C.SVG.`2`.Types.View.Box(width: 24, height: 24)
            )
            #expect(symbol.id == "icon")
            #expect(symbol.viewBox?.description == "0 0 24 24")
        }

        @Test
        func `Symbol tag name`() {
            #expect(W3C.SVG.`2`.Document.Symbol.tagName == "symbol")
        }

        @Test
        func `Symbol with geometry`() {
            let symbol = W3C.SVG.`2`.Document.Symbol(
                id: "icon",
                x: 10,
                y: 20,
                width: 100,
                height: 100
            )
            #expect(symbol.x == 10)
            #expect(symbol.y == 20)
            #expect(symbol.width == 100)
            #expect(symbol.height == 100)
        }
    }
}

enum `W3C.SVG.2.Document.Use Tests` {}

extension `W3C.SVG.2.Document.Use Tests` {
    @Suite
    struct Test {
        @Test
        func `Use creation`() throws {
            let use = W3C.SVG.`2`.Document.Use(href: try IETF.RFC.`3987`.IRI.Reference("#icon"), x: 50, y: 50)
            #expect(use.href?.value == "#icon")
            #expect(use.x == 50)
            #expect(use.y == 50)
        }

        @Test
        func `Use tag name`() {
            #expect(W3C.SVG.`2`.Document.Use.tagName == "use")
        }

        @Test
        func `Use with dimensions`() throws {
            let use = W3C.SVG.`2`.Document.Use(
                href: try IETF.RFC.`3987`.IRI.Reference("#icon"),
                x: 10,
                y: 20,
                width: 100,
                height: 100
            )
            #expect(use.width == 100)
            #expect(use.height == 100)
        }
    }
}

enum `W3C.SVG.2.Paint.Gradient.Linear Tests` {}

extension `W3C.SVG.2.Paint.Gradient.Linear Tests` {
    @Suite
    struct Test {
        @Test
        func `Gradient.Linear creation`() {
            let gradient = W3C.SVG.`2`.Paint.Gradient.Linear(
                id: "myGradient",
                x1: .percentage(0),
                y1: .percentage(0),
                x2: .percentage(100),
                y2: .percentage(100)
            )
            #expect(gradient.id == "myGradient")
            #expect(gradient.x1 == .percentage(0))
            #expect(gradient.y1 == .percentage(0))
            #expect(gradient.x2 == .percentage(100))
            #expect(gradient.y2 == .percentage(100))
        }

        @Test
        func `Gradient.Linear tag name`() {
            #expect(W3C.SVG.`2`.Paint.Gradient.Linear.tagName == "linearGradient")
        }

        @Test
        func `Gradient.Linear with href`() throws {
            let gradient = W3C.SVG.`2`.Paint.Gradient.Linear(
                id: "gradient2",
                href: try IETF.RFC.`3987`.IRI.Reference("#gradient1")
            )
            #expect(gradient.href?.value == "#gradient1")
        }
    }
}

enum `W3C.SVG.2.Paint.Gradient.Radial Tests` {}

extension `W3C.SVG.2.Paint.Gradient.Radial Tests` {
    @Suite
    struct Test {
        @Test
        func `Gradient.Radial creation`() {
            let gradient = W3C.SVG.`2`.Paint.Gradient.Radial(
                id: "radialGrad",
                cx: .percentage(50),
                cy: .percentage(50),
                r: .percentage(50)
            )
            #expect(gradient.id == "radialGrad")
            #expect(gradient.cx == .percentage(50))
            #expect(gradient.cy == .percentage(50))
            #expect(gradient.r == .percentage(50))
        }

        @Test
        func `Gradient.Radial tag name`() {
            #expect(W3C.SVG.`2`.Paint.Gradient.Radial.tagName == "radialGradient")
        }

        @Test
        func `Gradient.Radial with focal point`() {
            let gradient = W3C.SVG.`2`.Paint.Gradient.Radial(
                id: "radial",
                cx: .percentage(50),
                cy: .percentage(50),
                r: .percentage(50),
                fx: .percentage(30),
                fy: .percentage(30),
                fr: .percentage(10)
            )
            #expect(gradient.fx == .percentage(30))
            #expect(gradient.fy == .percentage(30))
            #expect(gradient.fr == .percentage(10))
        }
    }
}

enum `W3C.SVG.2.Paint.Stop Tests` {}

extension `W3C.SVG.2.Paint.Stop Tests` {
    @Suite
    struct Test {
        @Test
        func `Stop creation`() {
            let stop = W3C.SVG.`2`.Paint.Stop(offset: .percentage(50))
            #expect(stop.offset == 0.5)
        }

        @Test
        func `Stop tag name`() {
            #expect(W3C.SVG.`2`.Paint.Stop.tagName == "stop")
        }

        @Test
        func `Stop with numeric offset`() {
            let stop = W3C.SVG.`2`.Paint.Stop(offset: 0.5)
            #expect(stop.offset?.description == "0.5")
        }
    }
}

enum `W3C.SVG.2.Paint.Pattern Tests` {}

extension `W3C.SVG.2.Paint.Pattern Tests` {
    @Suite
    struct Test {
        @Test
        func `Pattern creation`() {
            let pattern = W3C.SVG.`2`.Paint.Pattern(
                id: "dots",
                x: 0,
                y: 0,
                width: 10,
                height: 10
            )
            #expect(pattern.id == "dots")
            #expect(pattern.x == 0)
            #expect(pattern.y == 0)
            #expect(pattern.width == 10)
            #expect(pattern.height == 10)
        }

        @Test
        func `Pattern tag name`() {
            #expect(W3C.SVG.`2`.Paint.Pattern.tagName == "pattern")
        }

        @Test
        func `Pattern with viewBox`() {
            let pattern = W3C.SVG.`2`.Paint.Pattern(
                id: "pattern",
                width: 20,
                height: 20,
                viewBox: W3C.SVG.`2`.Types.View.Box(width: 10, height: 10)
            )
            #expect(pattern.viewBox?.description == "0 0 10 10")
        }
    }
}

enum `W3C.SVG.2.Painting.Line.Cap Tests` {}

extension `W3C.SVG.2.Painting.Line.Cap Tests` {
    @Suite
    struct Test {
        @Test
        func `LineCap butt`() {
            let lineCap = W3C.SVG.`2`.Painting.Line.Cap.butt
            #expect(lineCap.rawValue == "butt")
        }

        @Test
        func `LineCap round`() {
            let lineCap = W3C.SVG.`2`.Painting.Line.Cap.round
            #expect(lineCap.rawValue == "round")
        }

        @Test
        func `LineCap square`() {
            let lineCap = W3C.SVG.`2`.Painting.Line.Cap.square
            #expect(lineCap.rawValue == "square")
        }
    }
}

enum `W3C.SVG.2.Painting.Line.Join Tests` {}

extension `W3C.SVG.2.Painting.Line.Join Tests` {
    @Suite
    struct Test {
        @Test
        func `LineJoin miter`() {
            let lineJoin = W3C.SVG.`2`.Painting.Line.Join.miter
            #expect(lineJoin.rawValue == "miter")
        }

        @Test
        func `LineJoin round`() {
            let lineJoin = W3C.SVG.`2`.Painting.Line.Join.round
            #expect(lineJoin.rawValue == "round")
        }

        @Test
        func `LineJoin bevel`() {
            let lineJoin = W3C.SVG.`2`.Painting.Line.Join.bevel
            #expect(lineJoin.rawValue == "bevel")
        }
    }
}

enum `W3C.SVG.2.Painting.FillRule Tests` {}

extension `W3C.SVG.2.Painting.FillRule Tests` {
    @Suite
    struct Test {
        @Test
        func `FillRule nonzero`() {
            let fillRule = W3C.SVG.`2`.Painting.FillRule.nonzero
            #expect(fillRule.rawValue == "nonzero")
        }

        @Test
        func `FillRule evenodd`() {
            let fillRule = W3C.SVG.`2`.Painting.FillRule.evenodd
            #expect(fillRule.rawValue == "evenodd")
        }
    }
}

enum `W3C.SVG.2.Painting.Clip Tests` {}

extension `W3C.SVG.2.Painting.Clip Tests` {
    @Suite
    struct Test {
        @Test
        func `Clip creation`() {
            let clipPath = W3C.SVG.`2`.Painting.Clip(id: "myClip")
            #expect(clipPath.id == "myClip")
        }

        @Test
        func `Clip tag name`() {
            #expect(W3C.SVG.`2`.Painting.Clip.tagName == "clipPath")
        }

        @Test
        func `Clip units`() {
            let userSpace = W3C.SVG.`2`.Painting.Clip.Units.userSpaceOnUse
            let objectBBox = W3C.SVG.`2`.Painting.Clip.Units.objectBoundingBox
            #expect(userSpace.rawValue == "userSpaceOnUse")
            #expect(objectBBox.rawValue == "objectBoundingBox")
        }
    }
}

enum `W3C.SVG.2.Painting.Mask Tests` {}

extension `W3C.SVG.2.Painting.Mask Tests` {
    @Suite
    struct Test {
        @Test
        func `Mask creation`() {
            let mask = W3C.SVG.`2`.Painting.Mask(
                id: "myMask",
                x: 0,
                y: 0,
                width: 100,
                height: 100
            )
            #expect(mask.id == "myMask")
            #expect(mask.x == 0)
            #expect(mask.y == 0)
            #expect(mask.width == 100)
            #expect(mask.height == 100)
        }

        @Test
        func `Mask tag name`() {
            #expect(W3C.SVG.`2`.Painting.Mask.tagName == "mask")
        }

        @Test
        func `Mask units`() {
            let userSpace = W3C.SVG.`2`.Painting.Mask.Units.userSpaceOnUse
            let objectBBox = W3C.SVG.`2`.Painting.Mask.Units.objectBoundingBox
            #expect(userSpace.rawValue == "userSpaceOnUse")
            #expect(objectBBox.rawValue == "objectBoundingBox")
        }
    }
}

enum `W3C.SVG.2.Painting.Marker Tests` {}

extension `W3C.SVG.2.Painting.Marker Tests` {
    @Suite
    struct Test {
        @Test
        func `Marker creation`() {
            let marker = W3C.SVG.`2`.Painting.Marker(
                id: "arrow",
                viewBox: W3C.SVG.`2`.Types.View.Box(width: 10, height: 10),
                refX: 5,
                refY: 5,
                markerWidth: 6,
                markerHeight: 6,
                orient: "auto"
            )
            #expect(marker.id == "arrow")
            #expect(marker.refX == 5)
            #expect(marker.refY == 5)
            #expect(marker.markerWidth == 6)
            #expect(marker.markerHeight == 6)
            #expect(marker.orient == "auto")
        }

        @Test
        func `Marker tag name`() {
            #expect(W3C.SVG.`2`.Painting.Marker.tagName == "marker")
        }

        @Test
        func `Marker units`() {
            let strokeWidth = W3C.SVG.`2`.Painting.Marker.Units.strokeWidth
            let userSpace = W3C.SVG.`2`.Painting.Marker.Units.userSpaceOnUse
            #expect(strokeWidth.rawValue == "strokeWidth")
            #expect(userSpace.rawValue == "userSpaceOnUse")
        }
    }
}

enum `W3C.SVG.2.Text.Text Tests` {}

extension `W3C.SVG.2.Text.Text Tests` {
    @Suite
    struct Test {
        @Test
        func `Text creation`() {
            let text = W3C.SVG.`2`.Text.Text(
                x: 10,
                y: 20,
                content: "Hello SVG"
            )
            #expect(text.x == 10)
            #expect(text.y == 20)
            #expect(text.content == "Hello SVG")
        }

        @Test
        func `Text tag name`() {
            #expect(W3C.SVG.`2`.Text.Text.tagName == "text")
        }

        @Test
        func `Text with offsets`() {
            let text = W3C.SVG.`2`.Text.Text(
                x: 10,
                y: 20,
                dx: 5,
                dy: 10,
                content: "Offset text"
            )
            #expect(text.dx == 5)
            #expect(text.dy == 10)
        }

        @Test
        func `LengthAdjust enum`() {
            let spacing = W3C.SVG.`2`.Text.Text.LengthAdjust.spacing
            let spacingAndGlyphs = W3C.SVG.`2`.Text.Text.LengthAdjust.spacingAndGlyphs
            #expect(spacing.rawValue == "spacing")
            #expect(spacingAndGlyphs.rawValue == "spacingAndGlyphs")
        }
    }
}

enum `W3C.SVG.2.Text.TSpan Tests` {}

extension `W3C.SVG.2.Text.TSpan Tests` {
    @Suite
    struct Test {
        @Test
        func `TSpan creation`() {
            let tspan = W3C.SVG.`2`.Text.TSpan(
                dx: 5,
                dy: 10,
                content: "styled text"
            )
            #expect(tspan.dx == 5)
            #expect(tspan.dy == 10)
            #expect(tspan.content == "styled text")
        }

        @Test
        func `TSpan tag name`() {
            #expect(W3C.SVG.`2`.Text.TSpan.tagName == "tspan")
        }

        @Test
        func `TSpan with position`() {
            let tspan = W3C.SVG.`2`.Text.TSpan(x: 100, y: 200, content: "positioned")
            #expect(tspan.x == 100)
            #expect(tspan.y == 200)
        }
    }
}

enum `W3C.SVG.2.Types.View.Box.Parse Tests` {}

extension `W3C.SVG.2.Types.View.Box.Parse Tests` {
    @Suite
    struct `View box values` {
        private static func parse(
            _ text: String
        ) throws(W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>.Failure) -> W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>.Output {
            var input = ByteSlice(text)
            return try W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>().parse(&input)
        }

        @Test
        func `four numbers parse with a negative origin`() throws {
            #expect(try Self.parse("-10, -20 100 50") == .init(minX: -10, minY: -20, width: 100, height: 50))
        }

        @Test
        func `a negative width or height is refused`() {
            #expect(throws: W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>.Error.negativeSize) {
                try Self.parse("0 0 -100 50")
            }
            #expect(throws: W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>.Error.negativeSize) {
                try Self.parse("0 0 100 -50")
            }
        }

        @Test
        func `fewer than four numbers is refused`() {
            #expect(throws: W3C.SVG.`2`.Types.View.Box.Parse<ByteSlice>.Error.expectedFourNumbers) {
                try Self.parse("0 0 100")
            }
        }
    }
}
