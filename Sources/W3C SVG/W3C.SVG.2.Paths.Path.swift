import Formatter
public import Geometry
public import W3C

extension W3C.SVG.`2`.Paths {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Path: W3C.SVG.Element, Sendable, Equatable {

        public var geometry: W3C.SVG.`2`.SVGGeometry.Path {
            didSet {
                _originalPathData = nil
            }
        }

        public var fillRule: W3C.SVG.`2`.Painting.FillRule?

        private var _originalPathData: String?

        public init(d: String? = nil, fillRule: W3C.SVG.`2`.Painting.FillRule? = nil) {
            if let d {
                self.geometry = Parser.parsePrefix(d)
                self._originalPathData = d
            } else {
                self.geometry = .init(subpaths: [])
                self._originalPathData = nil
            }
            self.fillRule = fillRule
        }

        public init(
            geometry: W3C.SVG.`2`.SVGGeometry.Path,
            fillRule: W3C.SVG.`2`.Painting.FillRule? = nil
        ) {
            self.geometry = geometry
            self._originalPathData = nil
            self.fillRule = fillRule
        }
    }
}

extension W3C.SVG.`2`.Paths.Path {

    public var d: String? {
        if let original = _originalPathData {
            return original
        }
        guard !geometry.isEmpty else { return nil }
        return Serializer.serialize(geometry)
    }

    public static let tagName = "path"
}

extension W3C.SVG.`2`.Paths.Path: Swift.Hashable {}
