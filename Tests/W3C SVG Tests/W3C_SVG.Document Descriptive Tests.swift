import Testing

@testable import W3C_SVG

@Suite
struct `W3C.SVG.Document Tests` {

    @Test
    func `title, desc and metadata carry the tag names SVG 2 gives them`() {
        #expect(W3C.SVG.Document.Title.tagName == "title")
        #expect(W3C.SVG.Document.Description.tagName == "desc")
        #expect(W3C.SVG.Document.Metadata.tagName == "metadata")
        #expect(W3C.SVG.Document.Title("Leaf").content == "Leaf")
        #expect(W3C.SVG.Document.Description("A green leaf").content == "A green leaf")
    }
}
