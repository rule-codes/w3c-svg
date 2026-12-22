public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Scripting {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Script: W3C.SVG.Element, Sendable, Equatable {

        public let content: String?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let type: String?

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
}

extension W3C.SVG.`2`.Scripting.Script: Swift.Hashable {}
