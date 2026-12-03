public import RFC_3987
public import W3C

extension W3C.SVG.`2`.Animation {

    /// Changes a transform of its parent element over time (the `animateTransform` element).
    ///
    /// `values`, `from`, `to` and `by` hold the arguments of the transform function, such as `0 50 50` for `rotate`.
    public struct AnimateTransform: SVGElementType, Sendable, Equatable {

        /// The transform attribute animated, `transform` when not given.
        public let attributeName: String?

        public let type: Kind?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let timing: Timing

        public let values: Values

        public init(
            attributeName: String? = nil,
            type: Kind? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            begin: String? = nil,
            dur: Duration? = nil,
            end: String? = nil,
            min: Duration? = nil,
            max: Duration? = nil,
            restart: Restart? = nil,
            repeatCount: RepeatCount? = nil,
            repeatDur: Duration? = nil,
            fill: Fill? = nil,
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
            self.attributeName = attributeName
            self.type = type
            self.href = href
            self.timing = Timing(
                begin: begin,
                dur: dur,
                end: end,
                min: min,
                max: max,
                restart: restart,
                repeatCount: repeatCount,
                repeatDur: repeatDur,
                fill: fill
            )
            self.values = Values(
                calcMode: calcMode,
                values: values,
                keyTimes: keyTimes,
                keySplines: keySplines,
                from: from,
                to: to,
                by: by,
                additive: additive,
                accumulate: accumulate
            )
        }
    }
}

extension W3C.SVG.`2`.Animation.AnimateTransform {

    public static let tagName = "animateTransform"

    public static let isSelfClosing = false
}
