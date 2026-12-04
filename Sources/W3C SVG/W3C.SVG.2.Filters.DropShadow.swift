public import W3C

extension W3C.SVG.`2`.Filters {

    /// A blurred, offset shadow under the image (the `feDropShadow` primitive).
    public struct DropShadow: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let dx: Double?

        public let dy: Double?

        public let stdDeviation: NumberOptionalNumber?

        /// The colour of the shadow.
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

    public static let isSelfClosing = false
}
