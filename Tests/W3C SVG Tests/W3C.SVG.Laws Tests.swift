import Testing
import W3C_SVG
import W3C_SVG_Test_Support

@Suite
struct `W3C.SVG.Laws Tests` {

    @Test
    func `an element's tag name is a name markup can carry`() {
        #expect(W3C.SVG.Laws.element(W3C.SVG.Filters.Function<W3C.SVG.Filters.Red>.self))
        #expect(W3C.SVG.Laws.element(W3C.SVG.Filters.Tile.self))
    }

    @Test
    func `each transfer channel names a component transfer function`() {
        #expect(W3C.SVG.Laws.channel(W3C.SVG.Filters.Red.self))
        #expect(W3C.SVG.Laws.channel(W3C.SVG.Filters.Green.self))
        #expect(W3C.SVG.Laws.channel(W3C.SVG.Filters.Blue.self))
        #expect(W3C.SVG.Laws.channel(W3C.SVG.Filters.Alpha.self))
    }

    @Test
    func `a keyword's spelling reads back as the keyword`() {
        #expect(W3C.SVG.Laws.keyword(W3C.SVG.Animation.CalcMode.linear))
    }
}
