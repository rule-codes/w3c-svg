import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Filter: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let id: String?

        @Default(nil) public let x: W3C.SVG.Types.Length?

        @Default(nil) public let y: W3C.SVG.Types.Length?

        @Default(nil) public let width: W3C.SVG.Types.Length?

        @Default(nil) public let height: W3C.SVG.Types.Length?

        @Default(nil) public let filterUnits: Units?

        @Default(nil) public let primitiveUnits: Units?
    }
}

extension W3C.SVG.Filters.Filter {

    public static let tagName = "filter"
}

extension W3C.SVG.Filters.Filter: Swift.Hashable {}
