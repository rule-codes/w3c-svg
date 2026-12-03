public import W3C

extension W3C.SVG.`2`.Linking {

    /// A named way to show the drawing (SVG 2, section 16.3, the `view` element).
    ///
    /// A link to `#id` shows the drawing through this view's `viewBox`.
    public struct View: SVGElementType, Sendable, Equatable {

        public let id: String?

        public let viewBox: W3C.SVG.`2`.Types.ViewBox?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.PreserveAspectRatio?

        public init(
            id: String? = nil,
            viewBox: W3C.SVG.`2`.Types.ViewBox? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.PreserveAspectRatio? = nil
        ) {
            self.id = id
            self.viewBox = viewBox
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.`2`.Linking.View {

    public static let tagName = "view"

    public static let isSelfClosing = false
}
