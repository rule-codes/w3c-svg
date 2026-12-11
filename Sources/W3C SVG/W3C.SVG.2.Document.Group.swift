public import W3C

extension W3C.SVG.`2`.Document {

    @frozen public struct Group: W3C.SVG.Element, Sendable, Equatable {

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

    public static let isSelfClosing = false
}
