public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Offset: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let dx: Double?

        public let dy: Double?

        public let result: String?

        public init(
            `in`: Input? = nil,
            dx: Double? = nil,
            dy: Double? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.dx = dx
            self.dy = dy
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Offset {

    public static let tagName = "feOffset"
}

extension W3C.SVG.`2`.Filters.Offset: Swift.Hashable {}
