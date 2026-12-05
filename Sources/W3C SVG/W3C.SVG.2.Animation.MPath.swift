public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Animation {

    /// The path an `animateMotion` follows, by reference to a `path` element (the `mpath` element).
    public struct MPath: W3C.SVG.Element, Sendable, Equatable {

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public init(href: IETF.RFC.`3987`.IRI.Reference? = nil) {
            self.href = href
        }
    }
}

extension W3C.SVG.`2`.Animation.MPath {

    public static let tagName = "mpath"

    public static let isSelfClosing = false
}
