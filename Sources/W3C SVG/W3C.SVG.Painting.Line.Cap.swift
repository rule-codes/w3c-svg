public import W3C

extension W3C.SVG.Painting.Line {

    @frozen public enum Cap: String, Equatable, W3C.SVG.Keyword {

        case butt

        case round

        case square
    }
}
