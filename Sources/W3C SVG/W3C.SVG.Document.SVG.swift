import Product_Macro
public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct SVG: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let x: W3C.SVG.Types.Length?

        @Default(nil) public let y: W3C.SVG.Types.Length?

        @Default(nil) public let width: W3C.SVG.Types.Length?

        @Default(nil) public let height: W3C.SVG.Types.Length?

        @Default(nil) public let viewBox: W3C.SVG.Types.View.Box?

        @Default(nil) public let preserveAspectRatio: W3C.SVG.Types.Fit?
    }
}

extension W3C.SVG.Document.SVG {

    public static let tagName = "svg"
}

extension W3C.SVG.Document.SVG: Swift.Hashable {}
