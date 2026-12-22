public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Tile: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let result: String?

        public init(
            `in`: Input? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Tile {

    public static let tagName = "feTile"
}

extension W3C.SVG.`2`.Filters.Tile: Swift.Hashable {}
