public import W3C

extension W3C.SVG.`2`.Document {

    /// A longer text that describes its parent element (SVG 2, section 5.9, the `desc` element).
    public struct Description: W3C.SVG.Element, Sendable, Equatable {

        public let content: String

        public init(_ content: String) {
            self.content = content
        }
    }
}

extension W3C.SVG.`2`.Document.Description {

    public static let tagName = "desc"

    public static let isSelfClosing = false
}
