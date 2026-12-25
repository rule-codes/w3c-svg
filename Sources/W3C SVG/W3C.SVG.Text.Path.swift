public import IETF_RFC_3987
import Product_Macro
public import W3C

extension W3C.SVG.Text {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Path: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let href: IETF.RFC.`3987`.IRI.Reference?

        @Default(nil) public let startOffset: W3C.SVG.Types.Length?

        @Default(nil) public let method: Method?

        @Default(nil) public let spacing: Spacing?

        @Default(nil) public let side: Side?

        @Default(nil) public let content: String?
    }
}

extension W3C.SVG.Text.Path {

    public static let tagName = "textPath"
}

extension W3C.SVG.Text.Path: Swift.Hashable {}
