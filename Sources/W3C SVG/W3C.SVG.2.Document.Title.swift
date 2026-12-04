public import W3C

extension W3C.SVG.`2`.Document {

    /// A short text that names its parent element (SVG 2, section 5.9, the `title` element).
    ///
    /// As the first child of the root `svg` element it names the whole drawing.
    public struct Title: W3C.SVG.Element, Sendable, Equatable {

        public let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension W3C.SVG.`2`.Document.Title {

    public static let tagName = "title"

    public static let isSelfClosing = false
}
