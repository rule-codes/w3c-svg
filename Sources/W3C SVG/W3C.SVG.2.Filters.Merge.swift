public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Merge: W3C.SVG.Element, Sendable, Equatable {

        public let result: String?

        public init(
            result: String? = nil
        ) {
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Merge {

    public static let tagName = "feMerge"
}

extension W3C.SVG.`2`.Filters.Merge: Swift.Hashable {}
