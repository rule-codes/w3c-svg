public import W3C

extension W3C.SVG.`2`.Filters {

    /// The green channel, remapped by `feFuncG`.
    public enum Green {}
}

extension W3C.SVG.`2`.Filters.Green: W3C.SVG.`2`.Filters.TransferChannel {

    public static var tagName: String { "feFuncG" }
}
