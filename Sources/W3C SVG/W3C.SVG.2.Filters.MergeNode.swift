public import W3C

extension W3C.SVG.`2`.Filters {

    /// One layer of an `feMerge` (the `feMergeNode` element).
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

    public static let isSelfClosing = false
}
