public import W3C

extension W3C.SVG.Filters {

    public enum Red {}
}

extension W3C.SVG.Filters.Red: W3C.SVG.Filters.TransferChannel {

    public static var tagName: String { "feFuncR" }
}
