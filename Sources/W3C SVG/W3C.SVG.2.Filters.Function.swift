public import W3C

extension W3C.SVG.`2`.Filters {

    /// The function that remaps one colour channel inside `feComponentTransfer`
    /// (the `feFuncR`, `feFuncG`, `feFuncB` and `feFuncA` elements).
    public struct Function<Channel: TransferChannel>: W3C.SVG.Element, Sendable, Equatable {

        public let type: Kind?

        /// The values of `table` and `discrete`.
        public let tableValues: W3C.SVG.`2`.Types.NumberList?

        public let slope: Double?

        public let intercept: Double?

        public let amplitude: Double?

        public let exponent: Double?

        public let offset: Double?

        public init(
            type: Kind? = nil,
            tableValues: W3C.SVG.`2`.Types.NumberList? = nil,
            slope: Double? = nil,
            intercept: Double? = nil,
            amplitude: Double? = nil,
            exponent: Double? = nil,
            offset: Double? = nil
        ) {
            self.type = type
            self.tableValues = tableValues
            self.slope = slope
            self.intercept = intercept
            self.amplitude = amplitude
            self.exponent = exponent
            self.offset = offset
        }
    }

    public typealias FuncR = Function<Red>

    public typealias FuncG = Function<Green>

    public typealias FuncB = Function<Blue>

    public typealias FuncA = Function<Alpha>
}

extension W3C.SVG.`2`.Filters.Function {

    public static var tagName: String { Channel.tagName }
}
