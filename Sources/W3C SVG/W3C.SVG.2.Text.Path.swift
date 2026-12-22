public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Text {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Path: W3C.SVG.Element, Sendable, Equatable {

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let startOffset: W3C.SVG.`2`.Types.Length?

        public let method: Method?

        public let spacing: Spacing?

        public let side: Side?

        public let content: String?

        public init(
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            startOffset: W3C.SVG.`2`.Types.Length? = nil,
            method: Method? = nil,
            spacing: Spacing? = nil,
            side: Side? = nil,
            content: String? = nil
        ) {
            self.href = href
            self.startOffset = startOffset
            self.method = method
            self.spacing = spacing
            self.side = side
            self.content = content
        }
    }
}

extension W3C.SVG.`2`.Text.Path {

    public static let tagName = "textPath"
}

extension W3C.SVG.`2`.Text.Path: Swift.Hashable {}
