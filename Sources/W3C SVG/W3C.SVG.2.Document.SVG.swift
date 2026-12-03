public import W3C

extension W3C.SVG.`2`.Document {

    public struct SVG: SVGElementType, Sendable, Equatable {

        public let x: W3C.SVG.`2`.Types.Length?

        public let y: W3C.SVG.`2`.Types.Length?

        public let width: W3C.SVG.`2`.Types.Length?

        public let height: W3C.SVG.`2`.Types.Length?

        public let viewBox: W3C.SVG.`2`.Types.ViewBox?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.PreserveAspectRatio?

        public init(
            x: W3C.SVG.`2`.Types.Length? = nil,
            y: W3C.SVG.`2`.Types.Length? = nil,
            width: W3C.SVG.`2`.Types.Length? = nil,
            height: W3C.SVG.`2`.Types.Length? = nil,
            viewBox: W3C.SVG.`2`.Types.ViewBox? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.PreserveAspectRatio? = nil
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

extension W3C.SVG.`2`.Document.SVG {

    public static let tagName = "svg"

    public static let isSelfClosing = false
}
