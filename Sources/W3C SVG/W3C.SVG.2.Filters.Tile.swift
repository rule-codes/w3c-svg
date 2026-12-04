public import W3C

extension W3C.SVG.`2`.Filters {

    /// Repeats the image's region to fill the primitive's region (the `feTile` primitive).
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

    public static let isSelfClosing = false
}
