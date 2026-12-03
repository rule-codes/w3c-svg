public import W3C

extension W3C.SVG.`2`.Animation {
    /// How values between the key times are found (the `calcMode` attribute).
    public enum CalcMode: String, Sendable, Equatable {

        case discrete

        case linear

        case paced

        case spline
    }
}
