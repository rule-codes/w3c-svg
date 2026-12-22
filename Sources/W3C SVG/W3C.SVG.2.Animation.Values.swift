public import W3C

extension W3C.SVG.`2`.Animation {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct Values: Sendable, Equatable {

        public let calcMode: CalcMode?

        public let values: String?

        public let keyTimes: Times?

        public let keySplines: Splines?

        public let from: String?

        public let to: String?

        public let by: String?

        public let additive: Additive?

        public let accumulate: Accumulate?

        public init(
            calcMode: CalcMode? = nil,
            values: String? = nil,
            keyTimes: Times? = nil,
            keySplines: Splines? = nil,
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

extension W3C.SVG.`2`.Animation.Values: Swift.Hashable {}
