public import RFC_3987
public import W3C

extension W3C.SVG.`2`.Animation {

    /// Moves its parent element along a path (the `animateMotion` element).
    ///
    /// The path is `path`, or an `mpath` child that refers to a `path` element.
    public struct AnimateMotion: SVGElementType, Sendable, Equatable {

        /// The path moved along, in the syntax of the `d` attribute.
        public let path: String?

        /// How far along the path, from 0 to 1, the element is at each of `keyTimes`.
        public let keyPoints: KeyTimes?

        public let rotate: Rotate?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let timing: Timing

        public let values: Values

        public init(
            path: String? = nil,
            keyPoints: KeyTimes? = nil,
            rotate: Rotate? = nil,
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
            self.path = path
            self.keyPoints = keyPoints
            self.rotate = rotate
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

extension W3C.SVG.`2`.Animation.AnimateMotion {

    public static let tagName = "animateMotion"

    public static let isSelfClosing = false
}
