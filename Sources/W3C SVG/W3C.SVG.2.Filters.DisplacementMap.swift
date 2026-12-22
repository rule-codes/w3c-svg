public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct DisplacementMap: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let in2: Input?

        public let scale: Double?

        public let xChannelSelector: Channel?

        public let yChannelSelector: Channel?

        public let result: String?

        public init(
            `in`: Input? = nil,
            in2: Input? = nil,
            scale: Double? = nil,
            xChannelSelector: Channel? = nil,
            yChannelSelector: Channel? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.in2 = in2
            self.scale = scale
            self.xChannelSelector = xChannelSelector
            self.yChannelSelector = yChannelSelector
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.DisplacementMap {

    public static let tagName = "feDisplacementMap"
}

extension W3C.SVG.`2`.Filters.DisplacementMap: Swift.Hashable {}
