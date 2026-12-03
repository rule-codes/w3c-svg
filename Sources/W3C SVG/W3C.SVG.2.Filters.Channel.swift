public import W3C

extension W3C.SVG.`2`.Filters {
    /// A colour channel of an image (Filter Effects 1, the `xChannelSelector` and `yChannelSelector` attributes).
    public enum Channel: String, Sendable, Equatable {

        case r = "R"

        case g = "G"

        case b = "B"

        case a = "A"
    }
}
