import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2.Painting.Paint Tests` {
    typealias Paint = W3C.SVG.`2`.Painting.Paint

    @Test
    func `a paint is written as none, a colour, a server reference or a context keyword`() {
        #expect(Paint.none.description == "none")
        #expect(Paint.currentColor.description == "currentColor")
        #expect(Paint.named("teal").description == "teal")
        #expect(Paint.hex("fff").description == "#fff")
        #expect(Paint.server(id: "leaf").description == "url(#leaf)")
        #expect(Paint.server(id: "leaf", fallback: .named("green")).description == "url(#leaf) green")
        #expect(Paint.contextStroke.description == "context-stroke")
    }
}
