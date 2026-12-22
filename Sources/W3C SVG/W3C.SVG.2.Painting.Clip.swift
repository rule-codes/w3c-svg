public import W3C

extension W3C.SVG.`2`.Painting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Clip: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let clipPathUnits: Units?

        public init(
            id: String? = nil,
            clipPathUnits: Units? = nil
        ) {
            self.id = id
            self.clipPathUnits = clipPathUnits
        }
    }
}

extension W3C.SVG.`2`.Painting.Clip {

    public static let tagName = "clipPath"
}

extension W3C.SVG.`2`.Painting.Clip: Swift.Hashable {}
