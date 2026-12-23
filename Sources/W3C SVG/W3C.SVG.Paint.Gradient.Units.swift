import IETF_RFC_3987
public import W3C

extension W3C.SVG.Paint.Gradient {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.Keyword {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
