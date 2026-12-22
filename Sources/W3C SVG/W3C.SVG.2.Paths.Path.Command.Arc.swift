import Formatter
public import Geometry
public import W3C

extension W3C.SVG.`2`.Paths.Path.Command {
    @frozen public struct Arc: Sendable, Equatable {

        public var rx: Double

        public var ry: Double

        public var xAxisRotation: Angle.Degree.Value<Double>

        public var largeArcFlag: Bool

        public var sweepFlag: Bool

        public var end: W3C.SVG.`2`.SVGGeometry.Point<2>

        public init(
            rx: Double,
            ry: Double,
            xAxisRotation: Angle.Degree.Value<Double>,
            largeArcFlag: Bool,
            sweepFlag: Bool,
            end: W3C.SVG.`2`.SVGGeometry.Point<2>
        ) {
            self.rx = rx
            self.ry = ry
            self.xAxisRotation = xAxisRotation
            self.largeArcFlag = largeArcFlag
            self.sweepFlag = sweepFlag
            self.end = end
        }

    }
}

extension W3C.SVG.`2`.Paths.Path.Command.Arc: Swift.Hashable {}
