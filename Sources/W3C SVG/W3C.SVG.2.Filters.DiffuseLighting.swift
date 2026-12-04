public import W3C

extension W3C.SVG.`2`.Filters {

    /// Lights the image's alpha channel as a surface, with one light source child (the `feDiffuseLighting` primitive).
    ///
    /// The light's colour is the `lighting-color` property.
    public struct DiffuseLighting: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let surfaceScale: Double?

        public let diffuseConstant: Double?

        public let result: String?

        public init(
            `in`: Input? = nil,
            surfaceScale: Double? = nil,
            diffuseConstant: Double? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.surfaceScale = surfaceScale
            self.diffuseConstant = diffuseConstant
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.DiffuseLighting {

    public static let tagName = "feDiffuseLighting"

    public static let isSelfClosing = false
}
