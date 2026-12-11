public import W3C

extension W3C.SVG.`2`.Filters {

    @frozen public enum Red {}
}

extension W3C.SVG.`2`.Filters.Red: W3C.SVG.`2`.Filters.TransferChannel {

    public static var tagName: String { "feFuncR" }
}
