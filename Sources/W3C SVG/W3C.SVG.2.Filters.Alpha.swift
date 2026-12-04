public import W3C

extension W3C.SVG.`2`.Filters {

    /// The alpha channel, remapped by `feFuncA`.
    public enum Alpha {}
}

extension W3C.SVG.`2`.Filters.Alpha: W3C.SVG.`2`.Filters.TransferChannel {

    public static var tagName: String { "feFuncA" }
}
