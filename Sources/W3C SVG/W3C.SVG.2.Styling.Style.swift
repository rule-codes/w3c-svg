public import W3C

extension W3C.SVG.`2`.Styling {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Style: W3C.SVG.Element, Sendable, Equatable {

        public let content: String

        public let type: String?

        public let media: String?

        public let title: String?

        public init(
            _ content: String,
            type: String? = nil,
            media: String? = nil,
            title: String? = nil
        ) {
            self.content = content
            self.type = type
            self.media = media
            self.title = title
        }
    }
}

extension W3C.SVG.`2`.Styling.Style {

    public static let tagName = "style"
}

extension W3C.SVG.`2`.Styling.Style: Swift.Hashable {}
