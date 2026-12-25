public import IETF_RFC_3987
import Product_Macro
public import W3C

extension W3C.SVG.Linking {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Anchor: W3C.SVG.Element, Sendable, Equatable {

        @Default(nil) public let href: IETF.RFC.`3987`.IRI.Reference?

        @Default(nil) public let target: String?

        @Default(nil) public let download: String?

        @Default(nil) public let ping: String?

        @Default(nil) public let rel: String?

        @Default(nil) public let hreflang: String?

        @Default(nil) public let type: String?

        @Default(nil) public let referrerpolicy: String?
    }
}

extension W3C.SVG.Linking.Anchor {

    public static let tagName = "a"
}

extension W3C.SVG.Linking.Anchor: Swift.Hashable {}
