public import W3C

extension W3C.SVG.`2`.Filters {

    /// Layers its `feMergeNode` children's inputs on top of each other, the first at the bottom (the `feMerge` primitive).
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

    public static let isSelfClosing = false
}
