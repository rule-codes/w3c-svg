public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Filters {

    /// An image, from a file or an element of the drawing, as a filter input (the `feImage` primitive).
    public struct Image: W3C.SVG.Element, Sendable, Equatable {

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.Fit?

        public let result: String?

        public init(
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.Fit? = nil,
            result: String? = nil
        ) {
            self.href = href
            self.preserveAspectRatio = preserveAspectRatio
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Image {

    public static let tagName = "feImage"

    public static let isSelfClosing = false
}
