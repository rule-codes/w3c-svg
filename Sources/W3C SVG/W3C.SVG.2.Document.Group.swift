public import W3C

extension W3C.SVG.`2`.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Group: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public init(
            id: String? = nil
        ) {
            self.id = id
        }
    }
}

extension W3C.SVG.`2`.Document.Group {

    public static let tagName = "g"
}

extension W3C.SVG.`2`.Document.Group: Swift.Hashable {}
