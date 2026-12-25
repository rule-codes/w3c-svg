import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Composite: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let `in`: Input?

        @Default(nil) public let in2: Input?

        @Default(nil) public let `operator`: Operator?

        @Default(nil) public let k1: Double?

        @Default(nil) public let k2: Double?

        @Default(nil) public let k3: Double?

        @Default(nil) public let k4: Double?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.Composite {

    public static let tagName = "feComposite"
}

extension W3C.SVG.Filters.Composite: Swift.Hashable {}
