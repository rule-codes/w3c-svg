public import W3C

extension W3C.SVG.`2`.Filters {

    /// A filter: primitives applied in turn to the element that refers to it by `filter="url(#id)"` (Filter Effects 1, section 6, the `filter` element).
    public struct Filter: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.`2`.Types.Length?

        public let y: W3C.SVG.`2`.Types.Length?

        public let width: W3C.SVG.`2`.Types.Length?

        public let height: W3C.SVG.`2`.Types.Length?

        /// The coordinate system of `x`, `y`, `width` and `height`; `objectBoundingBox` when not given.
        public let filterUnits: Units?

        /// The coordinate system of lengths in the primitives; `userSpaceOnUse` when not given.
        public let primitiveUnits: Units?

        public init(
            id: String? = nil,
            x: W3C.SVG.`2`.Types.Length? = nil,
            y: W3C.SVG.`2`.Types.Length? = nil,
            width: W3C.SVG.`2`.Types.Length? = nil,
            height: W3C.SVG.`2`.Types.Length? = nil,
            filterUnits: Units? = nil,
            primitiveUnits: Units? = nil
        ) {
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.filterUnits = filterUnits
            self.primitiveUnits = primitiveUnits
        }
    }
}

extension W3C.SVG.`2`.Filters.Filter {

    public static let tagName = "filter"

    public static let isSelfClosing = false
}
