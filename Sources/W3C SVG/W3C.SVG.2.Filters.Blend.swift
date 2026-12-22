public import W3C

extension W3C.SVG.`2`.Filters {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Blend: W3C.SVG.Element, Sendable, Equatable {

        public let `in`: Input?

        public let in2: Input?

        public let mode: W3C.SVG.`2`.Rendering.BlendMode?

        public let result: String?

        public init(
            `in`: Input? = nil,
            in2: Input? = nil,
            mode: W3C.SVG.`2`.Rendering.BlendMode? = nil,
            result: String? = nil
        ) {
            self.in = `in`
            self.in2 = in2
            self.mode = mode
            self.result = result
        }
    }
}

extension W3C.SVG.`2`.Filters.Blend {

    public static let tagName = "feBlend"
}

extension W3C.SVG.`2`.Filters.Blend: Swift.Hashable {}
