public import W3C

extension W3C.SVG.Filters {

    public enum Blue {}
}

extension W3C.SVG.Filters.Blue: W3C.SVG.Filters.TransferChannel {

    public static var tagName: String { "feFuncB" }
}
