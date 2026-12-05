public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Scripting {

    /// A script held inside the drawing or loaded from `href` (SVG 2, section 15.2, the `script` element).
    public struct Script: W3C.SVG.Element, Sendable, Equatable {

        /// The script text, used when there is no `href`.
        public let content: String?

        /// The script to load in place of `content`.
        public let href: IETF.RFC.`3987`.IRI.Reference?

        /// The script language; absent means JavaScript.
        public let type: String?

        /// The CORS setting for loading `href`: `anonymous` or `use-credentials`.
        public let crossorigin: String?

        public init(
            _ content: String? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            type: String? = nil,
            crossorigin: String? = nil
        ) {
            self.content = content
            self.href = href
            self.type = type
            self.crossorigin = crossorigin
        }
    }
}

extension W3C.SVG.`2`.Scripting.Script {

    public static let tagName = "script"

    public static let isSelfClosing = false
}
