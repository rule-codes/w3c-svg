import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2.Keyword Tests` {
    @Test
    func `a keyword's spelling is the text the attribute holds`() {
        #expect(W3C.SVG.`2`.Painting.Line.Cap.round.spelling == "round")
        #expect(W3C.SVG.`2`.Rendering.BlendMode.colorDodge.spelling == "color-dodge")
        #expect(W3C.SVG.`2`.Accessibility.Role.graphicsDocument.spelling == "graphics-document")
    }
}
