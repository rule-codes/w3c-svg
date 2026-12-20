public import W3C

extension W3C.SVG.`2`.Painting.Line {

    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Join: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case miter

        case round

        case bevel
    }
}
