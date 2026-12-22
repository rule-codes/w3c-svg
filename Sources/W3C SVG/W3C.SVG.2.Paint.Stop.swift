public import W3C

extension W3C.SVG.`2`.Paint {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Stop: W3C.SVG.Element, Sendable, Equatable {

        public let offset: Offset?

        public let stopColor: W3C.SVG.`2`.Types.Color?

        public let stopOpacity: W3C.SVG.`2`.Types.Opacity?

        public init(
            offset: Offset? = nil,
            stopColor: W3C.SVG.`2`.Types.Color? = nil,
            stopOpacity: W3C.SVG.`2`.Types.Opacity? = nil
        ) {
            self.offset = offset
            self.stopColor = stopColor
            self.stopOpacity = stopOpacity
        }
    }
}

extension W3C.SVG.`2`.Paint.Stop {

    public static let tagName = "stop"
}

extension W3C.SVG.`2`.Paint.Stop: Swift.Hashable {}
