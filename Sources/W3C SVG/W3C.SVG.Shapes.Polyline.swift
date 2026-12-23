import Formatter
public import W3C

extension W3C.SVG.Shapes {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Polyline: W3C.SVG.Element, Sendable, Equatable {

        public let points: String?

        public init(
            points: String? = nil
        ) {
            self.points = points
        }

        public init(coordinates: [(W3C.SVG.SVGGeometry.X, W3C.SVG.SVGGeometry.Y)]) {
            var value = ""
            for (index, coordinate) in coordinates.enumerated() {
                if index > 0 { value += " " }
                value += coordinate.0.formatted(Formatter.Number())
                value += "," + coordinate.1.formatted(Formatter.Number())
            }
            self.points = value
        }
    }
}

extension W3C.SVG.Shapes.Polyline {

    public static let tagName = "polyline"
}

extension W3C.SVG.Shapes.Polyline: Swift.Hashable {}
