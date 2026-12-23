public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Defs: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public init(
            id: String? = nil
        ) {
            self.id = id
        }
    }
}

extension W3C.SVG.Document.Defs {

    public static let tagName = "defs"
}

extension W3C.SVG.Document.Defs: Swift.Hashable {}
