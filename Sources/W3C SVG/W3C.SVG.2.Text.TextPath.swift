public import RFC_3987
public import W3C

extension W3C.SVG.`2`.Text {

    /// Text laid out along a path (SVG 2, section 11.8, the `textPath` element).
    public struct TextPath: SVGElementType, Sendable, Equatable {

        /// The path the text follows, usually `#id` of a `path` element.
        public let href: IETF.RFC.`3987`.IRI.Reference?

        /// Where along the path the text starts: a length, or a percentage of the path's length.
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

extension W3C.SVG.`2`.Text.TextPath {

    public static let tagName = "textPath"

    public static let isSelfClosing = false
}
