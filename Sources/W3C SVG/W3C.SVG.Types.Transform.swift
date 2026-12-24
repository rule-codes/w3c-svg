import Formatter
public import W3C

extension W3C.SVG.Types {

    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Transform: Sendable, Equatable, CustomStringConvertible {

        case translate(x: W3C.SVG.SVGGeometry.Dx, y: W3C.SVG.SVGGeometry.Dy)

        case rotate(angle: W3C.SVG.Degrees, cx: W3C.SVG.SVGGeometry.X? = nil, cy: W3C.SVG.SVGGeometry.Y? = nil)

        case scale(x: Double, y: Double? = nil)

        case skewX(angle: W3C.SVG.Degrees)

        case skewY(angle: W3C.SVG.Degrees)

        case matrix(a: Double, b: Double, c: Double, d: Double, e: Double, f: Double)
    }
}

extension W3C.SVG.Types.Transform {

    public var description: String {
        var value = ""
        value.reserveCapacity(Self.capacity)
        write(into: &value)
        return value
    }

    static var capacity: Int { 64 }

    func write(into value: inout String) {
        switch self {
        case .translate(let x, let y):
            value += "translate("
            value += x.formatted(Formatter.Number())
            value += " "
            value += y.formatted(Formatter.Number())

        case .rotate(let angle, let cx, let cy):
            value += "rotate("
            value += angle.formatted(Formatter.Number())
            if let cx, let cy {
                value += " "
                value += cx.formatted(Formatter.Number())
                value += " "
                value += cy.formatted(Formatter.Number())
            }

        case .scale(let x, let y):
            value += "scale("
            value += x.formatted(Formatter.Number())
            if let y {
                value += " "
                value += y.formatted(Formatter.Number())
            }

        case .skewX(let angle):
            value += "skewX("
            value += angle.formatted(Formatter.Number())

        case .skewY(let angle):
            value += "skewY("
            value += angle.formatted(Formatter.Number())

        case .matrix(let a, let b, let c, let d, let e, let f):
            value += "matrix("
            value += a.formatted(Formatter.Number())
            value += " "
            value += b.formatted(Formatter.Number())
            value += " "
            value += c.formatted(Formatter.Number())
            value += " "
            value += d.formatted(Formatter.Number())
            value += " "
            value += e.formatted(Formatter.Number())
            value += " "
            value += f.formatted(Formatter.Number())
        }
        value += ")"
    }
}

extension W3C.SVG.Types.Transform: Swift.Hashable {}
