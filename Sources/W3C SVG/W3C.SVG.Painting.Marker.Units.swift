public import W3C

extension W3C.SVG.Painting.Marker {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.Keyword {

        case strokeWidth

        case userSpaceOnUse
    }
}
