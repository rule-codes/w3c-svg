public import W3C

extension W3C.SVG.`2`.Filters {

    /// Combines two images by a Porter-Duff operation (the `feComposite` primitive).
    public struct Composite: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let in2: Input?

        public let `operator`: Operator?

        public let k1: Double?

        public let k2: Double?

        public let k3: Double?

        public let k4: Double?

        public let result: String?

        public init(
            `in`: Input? = nil,
            in2: Input? = nil,
            `operator`: Operator? = nil,
            k1: Double? = nil,
            k2: Double? = nil,
            k3: Double? = nil,
            k4: Double? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.in2 = in2
            self.operator = `operator`
            self.k1 = k1
            self.k2 = k2
            self.k3 = k3
            self.k4 = k4
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Composite {

    public static let tagName = "feComposite"

    public static let isSelfClosing = false
}
