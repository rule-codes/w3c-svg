public import W3C

extension W3C.SVG.`2`.Filters {

    /// Lights the image's alpha channel as a shiny surface, with one light source child (the `feSpecularLighting` primitive).
    ///
    /// The light's colour is the `lighting-color` property.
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

    public static let isSelfClosing = false
}
