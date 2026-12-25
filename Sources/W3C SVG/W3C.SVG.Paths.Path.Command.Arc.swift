import Formatter
public import Geometry
import Product_Macro
public import W3C

extension W3C.SVG.Paths.Path.Command {
    @Memberwise
    @frozen public struct Arc: Sendable, Equatable {

        public var rx: Double

        public var ry: Double

        public var xAxisRotation: Angle.Degree.Value<Double>

        public var largeArcFlag: Bool

        public var sweepFlag: Bool

        public var end: W3C.SVG.SVGGeometry.Point<2>
    }
}

extension W3C.SVG.Paths.Path.Command.Arc: Swift.Hashable {}
