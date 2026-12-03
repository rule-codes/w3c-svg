public import W3C

extension W3C.SVG.`2`.Filters.TransferFunction {
    /// The kind of transfer function (the `type` attribute of `feFuncR`, `feFuncG`, `feFuncB` and `feFuncA`).
    public enum Kind: String, Sendable, Equatable {

        case identity

        case table

        case discrete

        case linear

        case gamma
    }
}
