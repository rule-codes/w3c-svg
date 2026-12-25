import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct DropShadow: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let `in`: Input?

        @Default(nil) public let dx: Double?

        @Default(nil) public let dy: Double?

        @Default(nil) public let stdDeviation: NumberOptionalNumber?

        @Default(nil) public let floodColor: W3C.SVG.Types.Color?

        @Default(nil) public let floodOpacity: W3C.SVG.Types.Opacity?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.DropShadow {

    public static let tagName = "feDropShadow"
}

extension W3C.SVG.Filters.DropShadow: Swift.Hashable {}
