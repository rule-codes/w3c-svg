public import W3C

extension W3C.SVG.`2`.Filters.Color {

    /// Changes colours by a matrix (the `feColorMatrix` primitive).
    public struct Matrix: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: W3C.SVG.`2`.Filters.Input?

        public let type: Kind?

        /// Twenty numbers for `matrix`, one for `saturate` and `hueRotate`, none for `luminanceToAlpha`.
        public let values: W3C.SVG.`2`.Types.NumberList?

        public let result: String?

        public init(
            `in`: W3C.SVG.`2`.Filters.Input? = nil,
            type: Kind? = nil,
            values: W3C.SVG.`2`.Types.NumberList? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.type = type
            self.values = values
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Color.Matrix {

    public static let tagName = "feColorMatrix"

    public static let isSelfClosing = false
}
