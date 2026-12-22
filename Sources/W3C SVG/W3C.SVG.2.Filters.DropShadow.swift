public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct DropShadow: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let dx: Double?

        public let dy: Double?

        public let stdDeviation: NumberOptionalNumber?

        public let floodColor: W3C.SVG.`2`.Types.Color?

        public let floodOpacity: W3C.SVG.`2`.Types.Opacity?

        public let result: String?

        public init(
            `in`: Input? = nil,
            dx: Double? = nil,
            dy: Double? = nil,
            stdDeviation: NumberOptionalNumber? = nil,
            floodColor: W3C.SVG.`2`.Types.Color? = nil,
            floodOpacity: W3C.SVG.`2`.Types.Opacity? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.dx = dx
            self.dy = dy
            self.stdDeviation = stdDeviation
            self.floodColor = floodColor
            self.floodOpacity = floodOpacity
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.DropShadow {

    public static let tagName = "feDropShadow"
}

extension W3C.SVG.`2`.Filters.DropShadow: Swift.Hashable {}
