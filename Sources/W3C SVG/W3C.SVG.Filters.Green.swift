public import W3C

extension W3C.SVG.Filters {

    public enum Green {}
}

extension W3C.SVG.Filters.Green: W3C.SVG.Filters.TransferChannel {

    public static var tagName: String { "feFuncG" }
}
