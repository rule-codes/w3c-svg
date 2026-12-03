public import W3C

extension W3C.SVG.`2`.Animation {
    /// The values an animation passes through and how it moves between them (the value and
    /// addition attributes shared by `animate`, `animateMotion` and `animateTransform`).
    ///
    /// `values`, `from`, `to` and `by` are written as the animated attribute writes its value.
    public struct Values: Sendable, Equatable {

        public let calcMode: CalcMode?

        /// The values in turn, separated by semicolons.
        public let values: String?

        public let keyTimes: KeyTimes?

        public let keySplines: KeySplines?

        public let from: String?

        public let to: String?

        public let by: String?

        public let additive: Additive?

        public let accumulate: Accumulate?

        public init(
            calcMode: CalcMode? = nil,
            values: String? = nil,
            keyTimes: KeyTimes? = nil,
            keySplines: KeySplines? = nil,
            from: String? = nil,
            to: String? = nil,
            by: String? = nil,
            additive: Additive? = nil,
            accumulate: Accumulate? = nil
        ) {
            self.calcMode = calcMode
            self.values = values
            self.keyTimes = keyTimes
            self.keySplines = keySplines
            self.from = from
            self.to = to
            self.by = by
            self.additive = additive
            self.accumulate = accumulate
        }
    }
}
