public import W3C

extension W3C.SVG.`2`.Text {

    public struct TSpan: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.`2`.SVGGeometry.X?

        public let y: W3C.SVG.`2`.SVGGeometry.Y?

        public let dx: W3C.SVG.`2`.SVGGeometry.Dx?

        public let dy: W3C.SVG.`2`.SVGGeometry.Dy?

        /// The rotation of each glyph in degrees, in turn; the last applies to the glyphs after it.
        public let rotate: W3C.SVG.`2`.Types.NumberList?

        /// The length the text is fitted to.
        public let textLength: W3C.SVG.`2`.Types.Length?

        /// How the text is fitted to `textLength`.
        public let lengthAdjust: W3C.SVG.`2`.Text.Text.LengthAdjust?

        public let content: String?

        public init(
            x: W3C.SVG.`2`.SVGGeometry.X? = nil,
            y: W3C.SVG.`2`.SVGGeometry.Y? = nil,
            dx: W3C.SVG.`2`.SVGGeometry.Dx? = nil,
            dy: W3C.SVG.`2`.SVGGeometry.Dy? = nil,
            rotate: W3C.SVG.`2`.Types.NumberList? = nil,
            textLength: W3C.SVG.`2`.Types.Length? = nil,
            lengthAdjust: W3C.SVG.`2`.Text.Text.LengthAdjust? = nil,
            content: String? = nil
        ) {
            self.x = x
            self.y = y
            self.dx = dx
            self.dy = dy
            self.rotate = rotate
            self.textLength = textLength
            self.lengthAdjust = lengthAdjust
            self.content = content
        }
    }
}

extension W3C.SVG.`2`.Text.TSpan {

    public static let tagName = "tspan"

    public static let isSelfClosing = false
}
