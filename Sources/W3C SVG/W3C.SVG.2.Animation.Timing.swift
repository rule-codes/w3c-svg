public import W3C

extension W3C.SVG.`2`.Animation {
    /// When an animation plays and what is left when it ends (the timing attributes shared by every
    /// animation element).
    public struct Timing: Sendable, Equatable {

        /// When the animation starts: a clock value such as `2s`, an event such as `click`,
        /// or a list of these separated by semicolons.
        public let begin: String?

        public let dur: Duration?

        /// When the animation ends, written like `begin`.
        public let end: String?

        public let min: Duration?

        public let max: Duration?

        public let restart: Restart?

        public let repeatCount: RepeatCount?

        public let repeatDur: Duration?

        public let fill: Fill?

        public init(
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
            self.begin = begin
            self.dur = dur
            self.end = end
            self.min = min
            self.max = max
            self.restart = restart
            self.repeatCount = repeatCount
            self.repeatDur = repeatDur
            self.fill = fill
        }
    }
}
