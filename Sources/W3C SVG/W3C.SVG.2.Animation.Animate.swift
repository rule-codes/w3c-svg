public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Animation {

    /// Changes one attribute or property of its parent element over time (the `animate` element).
    public struct Animate: W3C.SVG.Element, Sendable, Equatable {

        /// The attribute or property animated.
        public let attributeName: String?

        /// The element animated, when it is not the parent.
        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let timing: Timing

        public let values: Values

        public init(
            attributeName: String? = nil,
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
            keyTimes: Times? = nil,
            keySplines: Splines? = nil,
            from: String? = nil,
            to: String? = nil,
            by: String? = nil,
            additive: Additive? = nil,
            accumulate: Accumulate? = nil
        ) {
            self.attributeName = attributeName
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

extension W3C.SVG.`2`.Animation.Animate {

    public static let tagName = "animate"

    public static let isSelfClosing = false
}
