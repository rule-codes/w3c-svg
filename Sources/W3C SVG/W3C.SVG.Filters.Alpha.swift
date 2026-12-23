public import W3C

extension W3C.SVG.Filters {

    public enum Alpha {}
}

extension W3C.SVG.Filters.Alpha: W3C.SVG.Filters.TransferChannel {

    public static var tagName: String { "feFuncA" }
}
