public import W3C

extension W3C.SVG.`2`.Filters {

    /// Blurs the image (the `feGaussianBlur` primitive).
    public struct GaussianBlur: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        /// How far the blur reaches, for x and y together or each on its own.
        public let stdDeviation: NumberOptionalNumber?

        public let edgeMode: EdgeMode?

        public let result: String?

        public init(
            `in`: Input? = nil,
            stdDeviation: NumberOptionalNumber? = nil,
            edgeMode: EdgeMode? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.stdDeviation = stdDeviation
            self.edgeMode = edgeMode
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.GaussianBlur {

    public static let tagName = "feGaussianBlur"

    public static let isSelfClosing = false
}
