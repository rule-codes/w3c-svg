public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Linking {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Anchor: W3C.SVG.Element, Sendable, Equatable {

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let target: String?

        public let download: String?

        public let ping: String?

        public let rel: String?

        public let hreflang: String?

        public let type: String?

        public let referrerpolicy: String?

        public init(
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            target: String? = nil,
            download: String? = nil,
            ping: String? = nil,
            rel: String? = nil,
            hreflang: String? = nil,
            type: String? = nil,
            referrerpolicy: String? = nil
        ) {
            self.href = href
            self.target = target
            self.download = download
            self.ping = ping
            self.rel = rel
            self.hreflang = hreflang
            self.type = type
            self.referrerpolicy = referrerpolicy
        }
    }
}

extension W3C.SVG.`2`.Linking.Anchor {

    public static let tagName = "a"
}

extension W3C.SVG.`2`.Linking.Anchor: Swift.Hashable {}
