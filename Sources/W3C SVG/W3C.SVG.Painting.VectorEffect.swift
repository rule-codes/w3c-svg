public import W3C

extension W3C.SVG.Painting {
    // UNFROZEN: a list of keywords; SVG and CSS add keywords
    public enum VectorEffect: String, Sendable, Equatable, W3C.SVG.Keyword {

        case none

        case nonScalingStroke = "non-scaling-stroke"

        case nonScalingSize = "non-scaling-size"

        case nonRotation = "non-rotation"

        case fixedPosition = "fixed-position"
    }
}
