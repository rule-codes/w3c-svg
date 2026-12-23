import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.Keyword Tests` {
    @Test
    func `a keyword's spelling is the text the attribute holds`() {
        #expect(W3C.SVG.Painting.Line.Cap.round.spelling == "round")
        #expect(W3C.SVG.Rendering.BlendMode.colorDodge.spelling == "color-dodge")
        #expect(W3C.SVG.Accessibility.Role.graphicsDocument.spelling == "graphics-document")
    }
}
