public import W3C

extension W3C.SVG.`2`.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Title: W3C.SVG.Element, Sendable, Equatable {

        public let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension W3C.SVG.`2`.Document.Title {

    public static let tagName = "title"
}

extension W3C.SVG.`2`.Document.Title: Swift.Hashable {}
