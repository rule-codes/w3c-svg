public import W3C

extension W3C.SVG.`2`.Filters {

    /// The function that remaps one colour channel inside `feComponentTransfer`
    /// (the `feFuncR`, `feFuncG`, `feFuncB` and `feFuncA` elements).
    public struct TransferFunction<Channel: TransferChannel>: SVGElementType, Sendable, Equatable {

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

    /// The channel a transfer function remaps, which names its element.
    public protocol TransferChannel: Sendable {

        static var tagName: String { get }
    }

    public enum Red: TransferChannel {
        public static var tagName: String { "feFuncR" }
    }

    public enum Green: TransferChannel {
        public static var tagName: String { "feFuncG" }
    }

    public enum Blue: TransferChannel {
        public static var tagName: String { "feFuncB" }
    }

    public enum Alpha: TransferChannel {
        public static var tagName: String { "feFuncA" }
    }

    public typealias FuncR = TransferFunction<Red>

    public typealias FuncG = TransferFunction<Green>

    public typealias FuncB = TransferFunction<Blue>

    public typealias FuncA = TransferFunction<Alpha>
}

extension W3C.SVG.`2`.Filters.TransferFunction {

    public static var tagName: String { Channel.tagName }
}
