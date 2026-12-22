public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Morphology: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let `operator`: Operator?

        public let radius: NumberOptionalNumber?

        public let result: String?

        public init(
            `in`: Input? = nil,
            `operator`: Operator? = nil,
            radius: NumberOptionalNumber? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.operator = `operator`
            self.radius = radius
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Morphology {

    public static let tagName = "feMorphology"
}

extension W3C.SVG.`2`.Filters.Morphology: Swift.Hashable {}
