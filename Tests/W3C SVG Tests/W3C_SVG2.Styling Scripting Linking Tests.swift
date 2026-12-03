import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2 style, script, view and textPath Tests` {

    @Test
    func `the elements carry the tag names SVG 2 gives them`() {
        #expect(W3C.SVG.`2`.Styling.Style.tagName == "style")
        #expect(W3C.SVG.`2`.Scripting.Script.tagName == "script")
        #expect(W3C.SVG.`2`.Linking.View.tagName == "view")
        #expect(W3C.SVG.`2`.Text.TextPath.tagName == "textPath")
    }

    @Test
    func `the textPath keywords are the attribute values SVG 2 gives them`() {
        #expect(W3C.SVG.`2`.Text.TextPath.Method.stretch.rawValue == "stretch")
        #expect(W3C.SVG.`2`.Text.TextPath.Spacing.exact.rawValue == "exact")
        #expect(W3C.SVG.`2`.Text.TextPath.Side.right.rawValue == "right")
    }
}

extension `W3C.SVG.2 style, script, view and textPath Tests` {

    @Test
    func `vector-effect keywords are hyphenated as the property values`() {
        #expect(W3C.SVG.`2`.Painting.VectorEffect.nonScalingStroke.rawValue == "non-scaling-stroke")
        #expect(W3C.SVG.`2`.Painting.VectorEffect.fixedPosition.rawValue == "fixed-position")
    }
}
