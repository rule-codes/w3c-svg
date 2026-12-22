import Formatter
internal import Geometry
import Numeric
public import W3C

extension W3C.SVG.`2`.Paths.Path {

    // UNFROZEN: parser state; it changes with the implementation
    public struct Serializer {}
}

extension W3C.SVG.`2`.Paths.Path.Serializer {

    public static func serialize(_ path: W3C.SVG.`2`.SVGGeometry.Path) -> String {
        var value = ""

        for subpath in path.subpaths {

            if !value.isEmpty { value += " " }
            value += "M" + subpath.start.x.formatted(Formatter.Number())
            value += "," + subpath.start.y.formatted(Formatter.Number())

            for segment in subpath.segments {
                value += " " + serializeSegment(segment)
            }

            if subpath.isClosed {
                value += " Z"
            }
        }

        return value
    }

    private static func serializeSegment(
        _ segment: W3C.SVG.`2`.SVGGeometry.Path.Segment
    ) -> String {
        switch segment {
        case .line(let line):
            let x = line.end.x.formatted(Formatter.Number())
            let y = line.end.y.formatted(Formatter.Number())
            return "L\(x),\(y)"

        case .bezier(let bezier):
            return serializeBezier(bezier)

        case .arc(let arc):

            let beziers = [W3C.SVG.`2`.SVGGeometry.Bezier](arc: arc)
            var value = ""
            for (index, bezier) in beziers.enumerated() {
                if index > 0 { value += " " }
                value += serializeBezier(bezier)
            }
            return value

        case .ellipticalArc(let arc):

            return serializeEllipticalArc(arc)
        }
    }

    private static func serializeEllipticalArc(
        _ arc: W3C.SVG.`2`.SVGGeometry.Ellipse.Arc
    ) -> String {

        let endPoint = arc.point(at: 1)

        let rotationDegrees = arc.orientation.angle.underlying * 180 / .pi

        let sweepRaw = arc.sweep.underlying
        let largeArcFlag = abs(sweepRaw) > .pi
        let sweepFlag = sweepRaw > 0

        let rx = arc.semiaxes.major.value.formatted(Formatter.Number())
        let ry = arc.semiaxes.minor.value.formatted(Formatter.Number())
        let rot = rotationDegrees.formatted(Formatter.Number())
        let large = largeArcFlag ? "1" : "0"
        let sweep = sweepFlag ? "1" : "0"
        let x = endPoint.x.formatted(Formatter.Number())
        let y = endPoint.y.formatted(Formatter.Number())

        return "A\(rx),\(ry) \(rot) \(large) \(sweep) \(x),\(y)"
    }

    private static func serializeBezier(_ bezier: W3C.SVG.`2`.SVGGeometry.Bezier) -> String {
        let points = bezier.controlPoints

        switch points.count {
        case 2:

            let x = points[1].x.formatted(Formatter.Number())
            let y = points[1].y.formatted(Formatter.Number())
            return "L\(x),\(y)"

        case 3:

            let cx = points[1].x.formatted(Formatter.Number())
            let cy = points[1].y.formatted(Formatter.Number())
            let x = points[2].x.formatted(Formatter.Number())
            let y = points[2].y.formatted(Formatter.Number())
            return "Q\(cx),\(cy) \(x),\(y)"

        case 4:

            let c1x = points[1].x.formatted(Formatter.Number())
            let c1y = points[1].y.formatted(Formatter.Number())
            let c2x = points[2].x.formatted(Formatter.Number())
            let c2y = points[2].y.formatted(Formatter.Number())
            let x = points[3].x.formatted(Formatter.Number())
            let y = points[3].y.formatted(Formatter.Number())
            return "C\(c1x),\(c1y) \(c2x),\(c2y) \(x),\(y)"

        default:

            return ""
        }
    }
}

extension W3C.SVG.`2`.Paths.Path.Serializer: Swift.Sendable {}
extension W3C.SVG.`2`.Paths.Path.Serializer: Swift.Equatable {}
extension W3C.SVG.`2`.Paths.Path.Serializer: Swift.Hashable {}
