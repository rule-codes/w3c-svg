public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct GaussianBlur: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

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

extension W3C.SVG.Filters.GaussianBlur {

    public static let tagName = "feGaussianBlur"
}

extension W3C.SVG.Filters.GaussianBlur: Swift.Hashable {}
