import IETF_RFC_3987
import Testing
import W3C_SVG

@Suite
struct `W3C.SVG.2.Elements Tests` {
    typealias Reference = IETF.RFC.`3987`.IRI.Reference

    @Test
    func `the flattened set and animateTransform initialisers fill the timing and value groups`() throws {
        let timing = W3C.SVG.`2`.Animation.Timing(
            begin: "1s",
            dur: .seconds(2),
            end: "9s",
            min: .seconds(3),
            max: .seconds(4),
            restart: .never,
            repeatCount: 2.5,
            repeatDur: .seconds(5),
            fill: .freeze
        )
        let set = W3C.SVG.`2`.Animation.Set(
            attributeName: "fill",
            to: "red",
            href: try Reference("#dot"),
            begin: "1s",
            dur: .seconds(2),
            end: "9s",
            min: .seconds(3),
            max: .seconds(4),
            restart: .never,
            repeatCount: 2.5,
            repeatDur: .seconds(5),
            fill: .freeze
        )
        #expect(set.attributeName == "fill")
        #expect(set.to == "red")
        #expect(set.href?.value == "#dot")
        #expect(set.timing == timing)

        let transform = W3C.SVG.`2`.Animation.Transform(
            attributeName: "transform",
            type: .rotate,
            href: try Reference("#dot"),
            begin: "1s",
            dur: .seconds(2),
            end: "9s",
            min: .seconds(3),
            max: .seconds(4),
            restart: .never,
            repeatCount: 2.5,
            repeatDur: .seconds(5),
            fill: .freeze,
            calcMode: .spline,
            values: "0;90",
            keyTimes: [0, 1],
            keySplines: [.init(0, 0, 1, 1)],
            from: "0",
            to: "90",
            by: "10",
            additive: .sum,
            accumulate: W3C.SVG.`2`.Animation.Accumulate.none
        )
        #expect(transform.attributeName == "transform")
        #expect(transform.type == .rotate)
        #expect(transform.href?.value == "#dot")
        #expect(transform.timing == timing)
        #expect(
            transform.values
                == W3C.SVG.`2`.Animation.Values(
                    calcMode: .spline,
                    values: "0;90",
                    keyTimes: [0, 1],
                    keySplines: [.init(0, 0, 1, 1)],
                    from: "0",
                    to: "90",
                    by: "10",
                    additive: .sum,
                    accumulate: W3C.SVG.`2`.Animation.Accumulate.none
                )
        )
        #expect(W3C.SVG.`2`.Animation.MPath(href: try Reference("#track")).href?.value == "#track")
    }

    @Test
    func `an embedded image and a foreign object keep their boxes`() throws {
        let image = W3C.SVG.`2`.Embedded.Image(
            x: 1,
            y: 2,
            width: 30,
            height: 40,
            href: try Reference("leaf.png"),
            preserveAspectRatio: .stretch
        )
        #expect(image.x == 1)
        #expect(image.y == 2)
        #expect(image.width == 30)
        #expect(image.height == 40)
        #expect(image.href?.value == "leaf.png")
        #expect(image.preserveAspectRatio == .stretch)

        let object = W3C.SVG.`2`.Embedded.ForeignObject(x: 1, y: 2, width: 30, height: 40)
        #expect(object.x == 1)
        #expect(object.y == 2)
        #expect(object.width == 30)
        #expect(object.height == 40)
    }

    @Test
    func `a link and a view keep their attributes`() throws {
        let anchor = W3C.SVG.`2`.Linking.Anchor(
            href: try Reference("/leaf"),
            target: "_blank",
            download: "leaf.svg",
            ping: "/ping",
            rel: "noopener",
            hreflang: "en",
            type: "image/svg+xml",
            referrerpolicy: "origin"
        )
        #expect(anchor.href?.value == "/leaf")
        #expect(anchor.target == "_blank")
        #expect(anchor.download == "leaf.svg")
        #expect(anchor.ping == "/ping")
        #expect(anchor.rel == "noopener")
        #expect(anchor.hreflang == "en")
        #expect(anchor.type == "image/svg+xml")
        #expect(anchor.referrerpolicy == "origin")

        let box = W3C.SVG.`2`.Types.View.Box(minX: 1, minY: 2, width: 30, height: 40)
        let view = W3C.SVG.`2`.Linking.View(id: "detail", viewBox: box, preserveAspectRatio: .xMidYMidMeet)
        #expect(view.id == "detail")
        #expect(view.viewBox == box)
        #expect(view.preserveAspectRatio == .xMidYMidMeet)
    }

    @Test
    func `script, style, metadata and switch keep their content and attributes`() throws {
        let script = W3C.SVG.`2`.Scripting.Script(
            "run()",
            href: try Reference("run.js"),
            type: "module",
            crossorigin: "anonymous"
        )
        #expect(script.content == "run()")
        #expect(script.href?.value == "run.js")
        #expect(script.type == "module")
        #expect(script.crossorigin == "anonymous")

        let style = W3C.SVG.`2`.Styling.Style("a { fill: red }", type: "text/css", media: "print", title: "Print")
        #expect(style.content == "a { fill: red }")
        #expect(style.type == "text/css")
        #expect(style.media == "print")
        #expect(style.title == "Print")

        #expect(W3C.SVG.`2`.Document.Metadata(id: "about").id == "about")
        #expect(type(of: W3C.SVG.`2`.Scripting.Switch()).tagName == "switch")
    }

    @Test
    func `a text path keeps its reference, placement and content`() throws {
        let path = W3C.SVG.`2`.Text.Path(
            href: try Reference("#curve"),
            startOffset: .percentage(50),
            method: .stretch,
            spacing: .exact,
            side: .right,
            content: "along"
        )
        #expect(path.href?.value == "#curve")
        #expect(path.startOffset == .percentage(50))
        #expect(path.method == .stretch)
        #expect(path.spacing == .exact)
        #expect(path.side == .right)
        #expect(path.content == "along")
    }

    @Test
    func `number literals are the numbers of their attributes`() {
        let count: W3C.SVG.`2`.Animation.RepeatCount = 3
        #expect(count == .count(3))
        let length: W3C.SVG.`2`.Types.Length = 1.5
        #expect(length == .number(1.5))
        let size: W3C.SVG.`2`.Text.Font.Size = 12.5
        #expect(size == .length(.number(12.5)))
        let spacing: [W3C.SVG.`2`.Text.Spacing] = [2, 0.5]
        #expect(spacing == [.length(.number(2)), .length(.number(0.5))])
    }

    @Test
    func `a polyline from coordinates writes its points as pairs`() {
        let polyline = W3C.SVG.`2`.Shapes.Polyline(coordinates: [(0, 0), (50, 25.5), (100, 0)])
        #expect(polyline.points == "0,0 50,25.5 100,0")
    }
}
