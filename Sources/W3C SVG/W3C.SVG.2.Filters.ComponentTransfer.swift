public import W3C

extension W3C.SVG.`2`.Filters {

    /// Remaps each colour channel by its own function, given as `feFuncR`, `feFuncG`, `feFuncB` and `feFuncA` children (the `feComponentTransfer` primitive).
    public struct ComponentTransfer: SVGElementType, Sendable, Equatable {

        public let `in`: Input?

        public let result: String?

        public init(
            `in`: Input? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.ComponentTransfer {

    public static let tagName = "feComponentTransfer"

    public static let isSelfClosing = false
}
