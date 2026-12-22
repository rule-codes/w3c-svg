import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    @frozen public struct Splines: Sendable, Equatable, CustomStringConvertible {

        public let splines: [Spline]

        public init(_ splines: [Spline]) {
            self.splines = splines
        }
    }
}

extension W3C.SVG.`2`.Animation.Splines {

    public var description: String {
        var value = ""
        for (index, spline) in splines.enumerated() {
            if index > 0 { value += ";" }
            value += spline.x1.formatted(Formatter.Number())
            value += " " + spline.y1.formatted(Formatter.Number())
            value += " " + spline.x2.formatted(Formatter.Number())
            value += " " + spline.y2.formatted(Formatter.Number())
        }
        return value
    }
}

extension W3C.SVG.`2`.Animation.Splines: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Spline...) {
        self.init(elements)
    }
}

extension W3C.SVG.`2`.Animation.Splines: Swift.Hashable {}
