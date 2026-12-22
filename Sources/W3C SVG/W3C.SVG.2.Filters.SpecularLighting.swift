public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct SpecularLighting: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let surfaceScale: Double?

        public let specularConstant: Double?

        public let specularExponent: Double?

        public let result: String?

        public init(
            `in`: Input? = nil,
            surfaceScale: Double? = nil,
            specularConstant: Double? = nil,
            specularExponent: Double? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.surfaceScale = surfaceScale
            self.specularConstant = specularConstant
            self.specularExponent = specularExponent
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.SpecularLighting {

    public static let tagName = "feSpecularLighting"
}

extension W3C.SVG.`2`.Filters.SpecularLighting: Swift.Hashable {}
