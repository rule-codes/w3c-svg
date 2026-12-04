public import W3C

extension W3C.SVG.`2`.Document {

    public struct Symbol: W3C.SVG.Element, Sendable, Equatable {

        public let id: String?

        public let x: W3C.SVG.`2`.X?

        public let y: W3C.SVG.`2`.Y?

        public let width: W3C.SVG.`2`.Width?

        public let height: W3C.SVG.`2`.Height?

        public let viewBox: W3C.SVG.`2`.Types.View.Box?

        public let refX: W3C.SVG.`2`.X?

        public let refY: W3C.SVG.`2`.Y?

        public let preserveAspectRatio: W3C.SVG.`2`.Types.Fit?

        public init(
            id: String? = nil,
            x: W3C.SVG.`2`.X? = nil,
            y: W3C.SVG.`2`.Y? = nil,
            width: W3C.SVG.`2`.Width? = nil,
            height: W3C.SVG.`2`.Height? = nil,
            viewBox: W3C.SVG.`2`.Types.View.Box? = nil,
            refX: W3C.SVG.`2`.X? = nil,
            refY: W3C.SVG.`2`.Y? = nil,
            preserveAspectRatio: W3C.SVG.`2`.Types.Fit? = nil
        ) {
            self.id = id
            self.x = x
            self.y = y
            self.width = width
            self.height = height
            self.viewBox = viewBox
            self.refX = refX
            self.refY = refY
            self.preserveAspectRatio = preserveAspectRatio
        }
    }
}

extension W3C.SVG.`2`.Document.Symbol {

    public static let tagName = "symbol"

    public static let isSelfClosing = false
}
