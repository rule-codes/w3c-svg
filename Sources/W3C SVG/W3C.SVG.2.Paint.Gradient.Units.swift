import IETF_RFC_3987
public import W3C

extension W3C.SVG.`2`.Paint.Gradient {
    @frozen public enum Units: String, Sendable, Equatable, W3C.SVG.`2`.Keyword {

        case userSpaceOnUse

        case objectBoundingBox
    }
}
