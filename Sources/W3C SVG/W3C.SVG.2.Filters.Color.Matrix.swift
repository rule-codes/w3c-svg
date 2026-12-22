public import W3C

extension W3C.SVG.`2`.Filters.Color {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Matrix: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: W3C.SVG.`2`.Filters.Input?

        public let type: Kind?

        public let values: W3C.SVG.`2`.Types.NumberList?

        public let result: String?

        public init(
            `in`: W3C.SVG.`2`.Filters.Input? = nil,
            type: Kind? = nil,
            values: W3C.SVG.`2`.Types.NumberList? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.type = type
            self.values = values
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Color.Matrix {

    public static let tagName = "feColorMatrix"
}

extension W3C.SVG.`2`.Filters.Color.Matrix: Swift.Hashable {}
