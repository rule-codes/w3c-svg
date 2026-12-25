import Product_Macro
public import W3C

extension W3C.SVG.Animation {
    // UNFROZEN: a record of attributes; more attributes will join
    @Memberwise
    public struct Values: Sendable, Equatable {

        @Default(nil) public let calcMode: CalcMode?

        @Default(nil) public let values: String?

        @Default(nil) public let keyTimes: Times?

        @Default(nil) public let keySplines: Splines?

        @Default(nil) public let from: String?

        @Default(nil) public let to: String?

        @Default(nil) public let by: String?

        @Default(nil) public let additive: Additive?

        @Default(nil) public let accumulate: Accumulate?
    }
}

extension W3C.SVG.Animation.Values: Swift.Hashable {}
