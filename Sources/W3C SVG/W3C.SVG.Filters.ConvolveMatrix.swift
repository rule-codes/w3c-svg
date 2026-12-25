public import Ordinal
import Product_Macro
public import W3C

extension W3C.SVG.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct ConvolveMatrix: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let `in`: Input?

        @Default(nil) public let order: NumberOptionalNumber?

        @Default(nil) public let kernelMatrix: W3C.SVG.Types.NumberList?

        @Default(nil) public let divisor: Double?

        @Default(nil) public let bias: Double?

        @Default(nil) public let targetX: Ordinal?

        @Default(nil) public let targetY: Ordinal?

        @Default(nil) public let edgeMode: EdgeMode?

        @Default(nil) public let preserveAlpha: Bool?

        @Default(nil) public let result: String?
    }
}

extension W3C.SVG.Filters.ConvolveMatrix {

    public static let tagName = "feConvolveMatrix"
}

extension W3C.SVG.Filters.ConvolveMatrix: Swift.Hashable {}
