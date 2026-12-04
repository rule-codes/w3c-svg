public import W3C

extension W3C.SVG.`2`.Document {

    /// Metadata about the drawing, written in another XML vocabulary such as RDF
    /// (SVG 2, section 5.10, the `metadata` element). Its content comes from the renderer.
    public struct Metadata: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public init(
            id: String? = nil
        ) {
            self.id = id
        }
    }
}

extension W3C.SVG.`2`.Document.Metadata {

    public static let tagName = "metadata"

    public static let isSelfClosing = false
}
