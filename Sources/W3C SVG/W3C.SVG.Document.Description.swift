public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Description: W3C.SVG.Element, Sendable, Equatable {

        public let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension W3C.SVG.Document.Description {

    public static let tagName = "desc"
}

extension W3C.SVG.Document.Description: Swift.Hashable {}
