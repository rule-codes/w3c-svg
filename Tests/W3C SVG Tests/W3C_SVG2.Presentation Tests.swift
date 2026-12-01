import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.2 presentation value Tests` {
    typealias Dashes = W3C.SVG.`2`.Painting.Line.Dashes
    typealias Font = W3C.SVG.`2`.Text.Font

    func written<Value: CustomStringConvertible>(_ value: Value?) -> String? { value?.description }

    @Test
    func `dashes are none or lengths in turn`() {
        let dashes: Dashes? = [5, 3, .percentage(2)]
        #expect(written(dashes) == "5 3 2%")
        #expect(written(Dashes.none) == "none")
    }

    @Test
    func `a font family list quotes names that are not one identifier`() {
        let families: Font.Family.List? = ["Helvetica", "Open Sans", "serif", .sansSerif]
        #expect(written(families) == "Helvetica, 'Open Sans', 'serif', sans-serif")
        #expect(written(Font.Family.List([.named("O'Neil Mono")])) == "'O\\'Neil Mono'")
    }

    @Test
    func `a font size is a length or a keyword`() {
        let size: Font.Size? = 12
        #expect(written(size) == "12")
        #expect(written(Font.Size.length(.em(1.5))) == "1.5em")
        #expect(written(Font.Size.xxLarge) == "xx-large")
    }

    @Test
    func `a font weight is a keyword or a number from 1 through 1000`() {
        let weight: Font.Weight? = 600
        #expect(written(weight) == "600")
        #expect(written(Font.Weight.bold) == "bold")
        #expect(written(Font.Weight.number(2000)) == "1000")
    }

    @Test
    func `text keywords are written as SVG spells them`() {
        #expect(W3C.SVG.`2`.Text.Anchor.middle.rawValue == "middle")
        #expect(W3C.SVG.`2`.Text.Baseline.textBottom.rawValue == "text-bottom")
        #expect(Font.Style.italic.rawValue == "italic")
    }
}
