import Testing

@testable import W3C_SVG

extension `W3C.SVG Tests` {

    @Test
    func `the elements carry the tag names SVG 2 gives them`() {
        #expect(W3C.SVG.Styling.Style.tagName == "style")
        #expect(W3C.SVG.Scripting.Script.tagName == "script")
        #expect(W3C.SVG.Linking.View.tagName == "view")
        #expect(W3C.SVG.Text.Path.tagName == "textPath")
    }

    @Test
    func `the textPath keywords are the attribute values SVG 2 gives them`() {
        #expect(W3C.SVG.Text.Path.Method.stretch.rawValue == "stretch")
        #expect(W3C.SVG.Text.Path.Spacing.exact.rawValue == "exact")
        #expect(W3C.SVG.Text.Path.Side.right.rawValue == "right")
    }
}

extension `W3C.SVG Tests` {

    @Test
    func `vector-effect keywords are hyphenated as the property values`() {
        #expect(W3C.SVG.Painting.VectorEffect.nonScalingStroke.rawValue == "non-scaling-stroke")
        #expect(W3C.SVG.Painting.VectorEffect.fixedPosition.rawValue == "fixed-position")
    }
}
