public import W3C

extension W3C.SVG.`2`.Types.Transform {

    /// The value of `transform`, `gradientTransform` and `patternTransform`
    /// (SVG 2, section 8.5, `<transform-list>`): transform functions applied in order.
    public struct List: Sendable, Equatable, CustomStringConvertible {

        public let functions: [W3C.SVG.`2`.Types.Transform]

        public init(_ functions: [W3C.SVG.`2`.Types.Transform]) {
            self.functions = functions
        }
    }
}

extension W3C.SVG.`2`.Types.Transform.List {

    public var description: String {
        functions.map(\.description).joined(separator: " ")
    }
}

extension W3C.SVG.`2`.Types.Transform.List: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: W3C.SVG.`2`.Types.Transform...) {
        self.init(elements)
    }
}
