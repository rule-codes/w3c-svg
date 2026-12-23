public import W3C

extension W3C.SVG.Linking {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct View: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let viewBox: W3C.SVG.Types.View.Box?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            id: String? = nil,
            viewBox: W3C.SVG.Types.View.Box? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
        ) {
            self.id = id
            self.viewBox = viewBox
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.Linking.View {

    public static let tagName = "view"
}

extension W3C.SVG.Linking.View: Swift.Hashable {}
