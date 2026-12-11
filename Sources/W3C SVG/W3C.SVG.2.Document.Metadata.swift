public import W3C

extension W3C.SVG.`2`.Document {

    @frozen public struct Metadata: W3C.SVG.Element, Sendable, Equatable {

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
