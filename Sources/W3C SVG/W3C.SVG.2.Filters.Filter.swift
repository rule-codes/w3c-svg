public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Filter: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.`2`.Types.Length?

        public let y: W3C.SVG.`2`.Types.Length?

        public let width: W3C.SVG.`2`.Types.Length?

        public let height: W3C.SVG.`2`.Types.Length?

        public let filterUnits: Units?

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
}

extension W3C.SVG.`2`.Filters.Filter: Swift.Hashable {}
