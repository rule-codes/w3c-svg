public import W3C

extension W3C.SVG.`2`.Styling {

    /// A style sheet held inside the drawing (SVG 2, section 6.3, the `style` element).
    ///
    /// Its rules apply to the whole document, as a `style` element in HTML does.
    public struct Style: W3C.SVG.Element, Sendable, Equatable {

        /// The style sheet text, CSS unless `type` names another language.
        public let content: String

        /// The style sheet language; absent means `text/css`.
        public let type: String?

        /// The media query the style sheet applies to; absent means all media.
        public let media: String?

        /// The name of the style sheet, for choosing between alternate style sheets.
        public let title: String?

        public init(
            _ content: String,
            type: String? = nil,
            media: String? = nil,
            title: String? = nil
        ) {
            self.content = content
            self.type = type
            self.media = media
            self.title = title
        }
    }
}

extension W3C.SVG.`2`.Styling.Style {

    public static let tagName = "style"

    public static let isSelfClosing = false
}
