import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.Filters Tests` {

    @Test
    func `the filter elements carry the tag names Filter Effects 1 gives them`() {
        #expect(W3C.SVG.Filters.Filter.tagName == "filter")
        #expect(W3C.SVG.Filters.GaussianBlur.tagName == "feGaussianBlur")
        #expect(W3C.SVG.Filters.DropShadow.tagName == "feDropShadow")
        #expect(W3C.SVG.Filters.FuncR.tagName == "feFuncR")
        #expect(W3C.SVG.Filters.FuncG.tagName == "feFuncG")
        #expect(W3C.SVG.Filters.FuncB.tagName == "feFuncB")
        #expect(W3C.SVG.Filters.FuncA.tagName == "feFuncA")
        #expect(W3C.SVG.Filters.MergeNode.tagName == "feMergeNode")
    }

    @Test
    func `a filter input is a standard name or an earlier result`() {
        #expect(W3C.SVG.Filters.Input.sourceAlpha.description == "SourceAlpha")
        let input: W3C.SVG.Filters.Input = "blur"
        #expect(input == .result("blur"))
    }

    @Test
    func `a number-optional-number writes one or two numbers`() {
        #expect(W3C.SVG.Filters.NumberOptionalNumber(3).description == "3")
        #expect(W3C.SVG.Filters.NumberOptionalNumber(2, 0.5).description == "2 0.5")
    }
}

@Suite
struct `W3C.SVG.Animation Tests` {

    @Test
    func `the animation elements carry the tag names SVG gives them`() {
        #expect(W3C.SVG.Animation.Animate.tagName == "animate")
        #expect(W3C.SVG.Animation.Set.tagName == "set")
        #expect(W3C.SVG.Animation.Motion.tagName == "animateMotion")
        #expect(W3C.SVG.Animation.Transform.tagName == "animateTransform")
        #expect(W3C.SVG.Animation.MPath.tagName == "mpath")
    }

    @Test
    func `animation values are written in their attribute syntax`() {
        #expect(W3C.SVG.Animation.Duration.seconds(1.5).description == "1.5s")
        #expect(W3C.SVG.Animation.RepeatCount.indefinite.description == "indefinite")
        let keyTimes: W3C.SVG.Animation.Times = [0, 0.5, 1]
        #expect(keyTimes.description == "0;0.5;1")
        let keySplines: W3C.SVG.Animation.Splines = [.init(0.42, 0, 0.58, 1)]
        #expect(keySplines.description == "0.42 0 0.58 1")
        #expect(W3C.SVG.Animation.Motion.Rotate.autoReverse.description == "auto-reverse")
    }

    @Test
    func `a motion path is path geometry and writes as path data`() throws {
        let geometry = try W3C.SVG.Paths.Path.Parser.parse("M 0 0 L 10 10")
        let motion = W3C.SVG.Animation.Motion(path: geometry, dur: .seconds(3))
        #expect(motion.path == geometry)
        #expect(motion.path.map(W3C.SVG.Paths.Path.Serializer.serialize) == "M0,0 L10,10")
    }

    @Test
    func `the flattened animate initialiser fills the timing and value groups`() {
        let animate = W3C.SVG.Animation.Animate(attributeName: "r", dur: .seconds(2), repeatCount: .indefinite, values: "4;8;4")
        #expect(animate.timing.dur == .seconds(2))
        #expect(animate.timing.repeatCount == .indefinite)
        #expect(animate.values.values == "4;8;4")
    }
}

extension `W3C.SVG Tests` {

    @Test
    func `preserveAspectRatio writes its alignment and then meet or slice`() {
        #expect(W3C.SVG.Types.Fit.stretch.description == "none")
        #expect(W3C.SVG.Types.Fit.xMidYMidSlice.description == "xMidYMid slice")
        #expect(W3C.SVG.Types.Fit(.xMinYMax).description == "xMinYMax")
    }

    @Test
    func `presentation values are written as the properties write them`() {
        #expect(W3C.SVG.Painting.Order.normal.description == "normal")
        #expect(W3C.SVG.Painting.Order(.stroke, .fill).description == "stroke fill")
        #expect(W3C.SVG.Text.Decoration(.underline, .lineThrough).description == "underline line-through")
        #expect(W3C.SVG.Text.Decoration.none.description == "none")
        #expect(W3C.SVG.Text.Spacing.length(.em(0.1)).description == "0.1em")
        #expect(W3C.SVG.Rendering.BlendMode.colorDodge.rawValue == "color-dodge")
        #expect(W3C.SVG.Interactivity.PointerEvents.visiblePainted.rawValue == "visiblePainted")
        #expect(W3C.SVG.Interactivity.Cursor.notAllowed.rawValue == "not-allowed")
        #expect(W3C.SVG.Text.Font.Variant.smallCaps.rawValue == "small-caps")
        #expect(W3C.SVG.Accessibility.Role.graphicsDocument.rawValue == "graphics-document")
        #expect(W3C.SVG.Types.NumberList([0, 90, -45.5]).description == "0 90 -45.5")
    }
}
