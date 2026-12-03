import Formatter
public import W3C

extension W3C.SVG.`2`.Animation {
    /// One cubic Bézier easing per interval between key times, for `calcMode="spline"`
    /// (the `keySplines` attribute).
    public struct KeySplines: Sendable, Equatable, CustomStringConvertible {

        public let splines: [Spline]

        public init(_ splines: [Spline]) {
            self.splines = splines
        }
    }
}

extension W3C.SVG.`2`.Animation.KeySplines {

    /// The two control points of one easing curve from (0, 0) to (1, 1).
    public struct Spline: Sendable, Equatable {

        public let x1: Double

        public let y1: Double

        public let x2: Double

        public let y2: Double

        public init(_ x1: Double, _ y1: Double, _ x2: Double, _ y2: Double) {
            self.x1 = x1
            self.y1 = y1
            self.x2 = x2
            self.y2 = y2
        }
    }

    public var description: String {
        splines.map { spline in
            [spline.x1, spline.y1, spline.x2, spline.y2]
                .map { $0.formatted(Formatter.Number()) }
                .joined(separator: " ")
        }
        .joined(separator: ";")
    }
}

extension W3C.SVG.`2`.Animation.KeySplines: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: Spline...) {
        self.init(elements)
    }
}
