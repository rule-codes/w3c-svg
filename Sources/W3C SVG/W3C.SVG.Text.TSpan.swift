public import W3C

extension W3C.SVG.Text {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct TSpan: W3C.SVG.Element, Sendable, Equatable {

        public let x: W3C.SVG.SVGGeometry.X?

        public let y: W3C.SVG.SVGGeometry.Y?

        public let dx: W3C.SVG.SVGGeometry.Dx?

        public let dy: W3C.SVG.SVGGeometry.Dy?

        public let rotate: W3C.SVG.Types.NumberList?

        public let textLength: W3C.SVG.Types.Length?

        public let lengthAdjust: W3C.SVG.Text.Text.LengthAdjust?

        public let content: String?

        public init(
            x: W3C.SVG.SVGGeometry.X? = nil,
            y: W3C.SVG.SVGGeometry.Y? = nil,
            dx: W3C.SVG.SVGGeometry.Dx? = nil,
            dy: W3C.SVG.SVGGeometry.Dy? = nil,
            rotate: W3C.SVG.Types.NumberList? = nil,
            textLength: W3C.SVG.Types.Length? = nil,
            lengthAdjust: W3C.SVG.Text.Text.LengthAdjust? = nil,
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

extension W3C.SVG.Text.TSpan {

    public static let tagName = "tspan"
}

extension W3C.SVG.Text.TSpan: Swift.Hashable {}
