public import W3C

extension W3C.SVG.Painting.Line {

    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum Join: String, Sendable, Equatable, W3C.SVG.Keyword {

        case miter

        case round

        case bevel
    }
}
