public import W3C

extension W3C.SVG.Document {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct SVG: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.Types.Length?

        public let y: W3C.SVG.Types.Length?

        public let width: W3C.SVG.Types.Length?

        public let height: W3C.SVG.Types.Length?

        public let viewBox: W3C.SVG.Types.View.Box?

        public let preserveAspectRatio: W3C.SVG.Types.Fit?

        public init(
            x: W3C.SVG.Types.Length? = nil,
            y: W3C.SVG.Types.Length? = nil,
            width: W3C.SVG.Types.Length? = nil,
            height: W3C.SVG.Types.Length? = nil,
            viewBox: W3C.SVG.Types.View.Box? = nil,
            preserveAspectRatio: W3C.SVG.Types.Fit? = nil
        ) {
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.viewBox = viewBox
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.Document.SVG {

    public static let tagName = "svg"
}

extension W3C.SVG.Document.SVG: Swift.Hashable {}
