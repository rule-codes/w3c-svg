public import W3C

extension W3C.SVG.`2`.Filters {

    /// The blue channel, remapped by `feFuncB`.
    public enum Blue {}
}

extension W3C.SVG.`2`.Filters.Blue: W3C.SVG.`2`.Filters.TransferChannel {

    public static var tagName: String { "feFuncB" }
}
