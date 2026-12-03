public import W3C

extension W3C.SVG.`2`.Interactivity {
    /// Which parts of an element receive pointer events (SVG 2, section 15.6, the `pointer-events` property).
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
