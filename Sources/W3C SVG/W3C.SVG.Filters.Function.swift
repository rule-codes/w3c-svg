import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Function<Channel: TransferChannel>: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let type: Kind?

        @Default(nil) public let tableValues: W3C.SVG.Types.NumberList?

        @Default(nil) public let slope: Double?

        @Default(nil) public let intercept: Double?

        @Default(nil) public let amplitude: Double?

        @Default(nil) public let exponent: Double?

        @Default(nil) public let offset: Double?
    }

    public typealias FuncR = Function<Red>

    public typealias FuncG = Function<Green>

    public typealias FuncB = Function<Blue>

    public typealias FuncA = Function<Alpha>
}

extension W3C.SVG.Filters.Function {

    public static var tagName: String { Channel.tagName }
}
