import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct DisplacementMap: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let `in`: Input?

        @Default(nil) public let in2: Input?

        @Default(nil) public let scale: Double?

        @Default(nil) public let xChannelSelector: Channel?

        @Default(nil) public let yChannelSelector: Channel?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.DisplacementMap {

    public static let tagName = "feDisplacementMap"
}

extension W3C.SVG.Filters.DisplacementMap: Swift.Hashable {}
