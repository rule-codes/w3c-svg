public import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Animation {

    /// Sets one attribute or property of its parent element to a value for a time (the `set` element).
    public struct Set: W3C.SVG.Element, Sendable, Equatable {

        public let attributeName: String?

        /// The value set, written as the attribute writes it.
        public let to: String?

        public let href: IETF.RFC.`3987`.IRI.Reference?

        public let timing: Timing

        public init(
            attributeName: String? = nil,
            to: String? = nil,
            href: IETF.RFC.`3987`.IRI.Reference? = nil,
            begin: String? = nil,
            dur: Duration? = nil,
            end: String? = nil,
            min: Duration? = nil,
            max: Duration? = nil,
            restart: Restart? = nil,
            repeatCount: RepeatCount? = nil,
            repeatDur: Duration? = nil,
            fill: Fill? = nil
        ) {
            self.attributeName = attributeName
            self.to = to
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
        }
    }
}

extension W3C.SVG.`2`.Animation.Set {

    public static let tagName = "set"

    public static let isSelfClosing = false
}
