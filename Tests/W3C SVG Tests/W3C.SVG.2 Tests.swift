import Testing
import W3C_SVG

@Suite
struct `W3C.SVG.2 Tests` {
    @Test
    func `a type at the earlier path is the same type`() {
        #expect(W3C.SVG.`2`.self == W3C.SVG.self)
        #expect(W3C.SVG.`2`.Types.Length.self == W3C.SVG.Types.Length.self)
        #expect(W3C.SVG.`2`.Document.SVG.self == W3C.SVG.Document.SVG.self)
    }
}
