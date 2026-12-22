public import W3C

extension W3C.SVG.`2`.Animation {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct Timing: Sendable, Equatable {

        public let begin: String?

        public let dur: Duration?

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

extension W3C.SVG.`2`.Animation.Timing: Swift.Hashable {}
