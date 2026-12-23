public import W3C

extension W3C.SVG.Painting.Mask {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.Keyword {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
