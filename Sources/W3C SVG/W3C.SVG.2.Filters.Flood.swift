public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Flood: W3C.SVG.Element, Sendable, Equatable {

        public let floodColor: W3C.SVG.`2`.Types.Color?

        public let floodOpacity: W3C.SVG.`2`.Types.Opacity?

        public let result: String?

        public init(
            floodColor: W3C.SVG.`2`.Types.Color? = nil,
            floodOpacity: W3C.SVG.`2`.Types.Opacity? = nil,
            result: String? = nil
        ) {
            self.floodColor = floodColor
            self.floodOpacity = floodOpacity
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Flood {

    public static let tagName = "feFlood"
}

extension W3C.SVG.`2`.Filters.Flood: Swift.Hashable {}
