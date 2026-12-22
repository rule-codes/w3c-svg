public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct MergeNode: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public init(
            `in`: Input? = nil
        ) {
            self.in = `in`
        }
    }
}

extension W3C.SVG.`2`.Filters.MergeNode {

    public static let tagName = "feMergeNode"
}

extension W3C.SVG.`2`.Filters.MergeNode: Swift.Hashable {}
