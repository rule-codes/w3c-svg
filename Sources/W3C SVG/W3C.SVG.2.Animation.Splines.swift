import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    /// One cubic Bézier easing per interval between key times, for `calcMode="spline"`
    /// (the `keySplines` attribute).
    public struct Splines: Sendable, Equatable, CustomStringConvertible {

        public let splines: [Spline]

        public init(_ splines: [Spline]) {
            self.splines = splines
        }
    }
}

extension W3C.SVG.`2`.Animation.Splines {

    public var description: String {
        splines.map { spline in
            [spline.x1, spline.y1, spline.x2, spline.y2]
                .map { $0.formatted(Formatter.Number()) }
                .joined(separator: " ")
        }
        .joined(separator: ";")
    }
}

extension W3C.SVG.`2`.Animation.Splines: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Spline...) {
        self.init(elements)
    }
}
