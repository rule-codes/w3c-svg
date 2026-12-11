public import W3C

extension W3C.SVG.`2`.Animation {
    @frozen public enum CalcMode: String, Sendable, Equatable {

        case discrete

        case linear

        case paced

        case spline
    }
}
