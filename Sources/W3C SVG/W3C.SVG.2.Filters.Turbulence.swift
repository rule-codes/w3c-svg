public import W3C

extension W3C.SVG.`2`.Filters {

    /// Perlin noise, for textures such as clouds and marble (the `feTurbulence` primitive).
    public struct Turbulence: SVGElementType, Sendable, Equatable {

        public let baseFrequency: NumberOptionalNumber?

        public let numOctaves: Int?

        public let seed: Double?

        public let stitchTiles: StitchTiles?

        public let type: Kind?

        public let result: String?

        public init(
            baseFrequency: NumberOptionalNumber? = nil,
            numOctaves: Int? = nil,
            seed: Double? = nil,
            stitchTiles: StitchTiles? = nil,
            type: Kind? = nil,
            result: String? = nil
        ) {
            self.baseFrequency = baseFrequency
            self.numOctaves = numOctaves
            self.seed = seed
            self.stitchTiles = stitchTiles
            self.type = type
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Turbulence {

    public static let tagName = "feTurbulence"

    public static let isSelfClosing = false
}
