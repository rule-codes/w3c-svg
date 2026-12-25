import Product_Macro
public import W3C

extension W3C.SVG.Animation {
    // UNFROZEN: a record of attributes; more attributes will join
    @Memberwise
    public struct Timing: Sendable, Equatable {

        @Default(nil) public let begin: String?

        @Default(nil) public let dur: Duration?

        @Default(nil) public let end: String?

        @Default(nil) public let min: Duration?

        @Default(nil) public let max: Duration?

        @Default(nil) public let restart: Restart?

        @Default(nil) public let repeatCount: RepeatCount?

        @Default(nil) public let repeatDur: Duration?

        @Default(nil) public let fill: Fill?
    }
}

extension W3C.SVG.Animation.Timing: Swift.Hashable {}
