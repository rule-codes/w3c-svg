public import W3C

extension W3C.SVG.`2`.Interactivity {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum PointerEvents: String, Sendable, Equatable {

        case auto

        case boundingBox = "bounding-box"

        case visiblePainted

        case visibleFill

        case visibleStroke

        case visible

        case painted

        case fill

        case stroke

        case all

        case none
    }
}
