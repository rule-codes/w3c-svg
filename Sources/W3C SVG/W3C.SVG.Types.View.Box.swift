import Formatter
public import W3C

extension W3C.SVG.Types.View {

    @frozen public struct Box: Sendable, Equatable, CustomStringConvertible {

        public let minX: W3C.SVG.SVGGeometry.X

        public let minY: W3C.SVG.SVGGeometry.Y

        public let width: W3C.SVG.SVGGeometry.Width

        public let height: W3C.SVG.SVGGeometry.Height

        public init(
            minX: W3C.SVG.SVGGeometry.X = .zero,
            minY: W3C.SVG.SVGGeometry.Y = .zero,
            width: W3C.SVG.SVGGeometry.Width,
            height: W3C.SVG.SVGGeometry.Height
        ) {
            self.minX = minX
            self.minY = minY
            self.width = width
            self.height = height
        }
    }
}

extension W3C.SVG.Types.View.Box {

    public var description: String {
        "\(minX.formatted(Formatter.Number())) \(minY.formatted(Formatter.Number())) \(width.formatted(Formatter.Number())) \(height.formatted(Formatter.Number()))"
    }
}

extension W3C.SVG.Types.View.Box: Swift.Hashable {}
