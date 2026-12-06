public import W3C

extension W3C.SVG.`2`.Text.Font.Family {

    /// The value of `font-family`: families in order of preference.
    public struct List: Sendable, Hashable, CustomStringConvertible {

        public let families: [W3C.SVG.`2`.Text.Font.Family]

        public init(_ families: [W3C.SVG.`2`.Text.Font.Family]) {
            self.families = families
        }
    }
}

extension W3C.SVG.`2`.Text.Font.Family.List {

    public var description: String {
        var value = ""
        for (index, family) in families.enumerated() {
            if index > 0 { value += ", " }
            value += family.description
        }
        return value
    }
}

extension W3C.SVG.`2`.Text.Font.Family.List: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: W3C.SVG.`2`.Text.Font.Family...) {
        self.init(elements)
    }
}
