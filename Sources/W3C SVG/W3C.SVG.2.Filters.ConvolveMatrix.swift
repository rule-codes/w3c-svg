public import Ordinal
public import W3C

extension W3C.SVG.`2`.Filters {

    /// Combines each pixel with its neighbours by a matrix, for effects such as sharpening and embossing (the `feConvolveMatrix` primitive).
    public struct ConvolveMatrix: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let order: NumberOptionalNumber?

        public let kernelMatrix: W3C.SVG.`2`.Types.NumberList?

        public let divisor: Double?

        public let bias: Double?

        public let targetX: Ordinal?

        public let targetY: Ordinal?

        public let edgeMode: EdgeMode?

        public let preserveAlpha: Bool?

        public let result: String?

        public init(
            `in`: Input? = nil,
            order: NumberOptionalNumber? = nil,
            kernelMatrix: W3C.SVG.`2`.Types.NumberList? = nil,
            divisor: Double? = nil,
            bias: Double? = nil,
            targetX: Ordinal? = nil,
            targetY: Ordinal? = nil,
            edgeMode: EdgeMode? = nil,
            preserveAlpha: Bool? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.order = order
            self.kernelMatrix = kernelMatrix
            self.divisor = divisor
            self.bias = bias
            self.targetX = targetX
            self.targetY = targetY
            self.edgeMode = edgeMode
            self.preserveAlpha = preserveAlpha
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.ConvolveMatrix {

    public static let tagName = "feConvolveMatrix"

    public static let isSelfClosing = false
}
